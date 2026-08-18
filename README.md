# tablet-probe

Scripts for probing an Android tablet over ADB/fastboot: device info, logcat capture, and shell access, for a device you own or are authorized to test.

## Requirements

- [Android Platform Tools](https://developer.android.com/tools/releases/platform-tools) (`adb`, `fastboot`) on your `PATH`
- USB debugging enabled on the tablet (Settings → About tablet → tap "Build number" 7x → Developer options → USB debugging)
- USB cable connecting the tablet to this machine

## Usage

```sh
# Confirm the device is visible
adb devices

# Pull basic device info (model, Android version, build, battery, etc.)
./scripts/device_info.sh

# Stream logcat to a timestamped file
./scripts/capture_logcat.sh

# Drop into an adb shell on the device
./scripts/shell.sh
```

## Scripts

- `scripts/device_info.sh` — dumps model, manufacturer, Android/SDK version, build fingerprint, battery, and storage info via `adb shell getprop` and `dumpsys`.
- `scripts/capture_logcat.sh` — clears and streams `adb logcat` to `logs/<timestamp>.log`.
- `scripts/shell.sh` — opens an interactive `adb shell` session.

## Safety

Only use these scripts against devices you own or have explicit authorization to test.
