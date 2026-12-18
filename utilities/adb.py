"""adb 명령 모음: 앱 데이터 초기화 · 권한 · 기기 파일 확인 등 (Appium으로 하기 번거로운 것)"""
import subprocess

import config.config as config


def adb(*args, check=False):
    cmd = ["adb", "-s", config.DEVICE_NAME, *args]
    r = subprocess.run(cmd, capture_output=True, text=True)
    if check and r.returncode != 0:
        raise RuntimeError(f"adb 실패: {' '.join(cmd)}\n{r.stderr}")
    return r.stdout.strip()


def shell(*args):
    return adb("shell", *args)


def is_installed(package=config.APP_PACKAGE):
    return f"package:{package}" in shell("pm", "list", "packages", package)


def install(apk=config.APK_PATH):
    return adb("install", "-r", apk, check=True)


def force_stop(package=config.APP_PACKAGE):
    shell("am", "force-stop", package)


def clear_app(package=config.APP_PACKAGE):
    """앱 데이터를 모두 지운다 (처음 설치한 상태)"""
    shell("am", "force-stop", package)
    shell("pm", "clear", package)


def grant_notification(package=config.APP_PACKAGE):
    shell("pm", "grant", package, "android.permission.POST_NOTIFICATIONS")


def revoke_notification(package=config.APP_PACKAGE):
    shell("pm", "revoke", package, "android.permission.POST_NOTIFICATIONS")


def current_package():
    """지금 앞에 떠 있는 앱 패키지. 에뮬레이터는 화면(디스플레이)마다 줄이 있어 런처가 아닌 쪽을 고른다"""
    out = shell("dumpsys", "window")
    pkgs = [line.split()[-1].split("/")[0] for line in out.splitlines()
            if "mCurrentFocus" in line and "/" in line]
    real = [p for p in pkgs if "launcher" not in p]
    return (real or pkgs or [""])[0]


def list_files(path):
    out = shell("ls", path)
    if "No such file" in out:
        return []
    return [f for f in out.splitlines() if f]


def remove_path(path):
    shell("rm", "-rf", path)


# 자동화가 기기에 남기는 파일: 앱 자동 백업(Download/경조사장부)
TEST_LEFTOVERS = ["/sdcard/Download/경조사장부"]


def cleanup_device():
    """실행이 끝난 뒤 기기에 쌓인 것을 정리한다.
    에뮬레이터 디스크 파일(qcow2)은 한 번 커지면 줄지 않으므로, 기기 안에 쌓이지 않게 하는 것이 중요하다"""
    for path in TEST_LEFTOVERS:
        remove_path(path)
    shell("pm", "trim-caches", "999G")   # 모든 앱의 캐시 비우기
    adb("logcat", "-c")                  # 로그 버퍼 비우기
