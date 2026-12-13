# Classic ADB TCP

**Bring back the classic ADB over TCP experience. No wireless pairing required.**

Classic ADB TCP is a lightweight [KernelSU](https://kernelsu.org/) module that automatically enables the traditional ADB TCP mode on Android devices.

Simply connect to your device using its IP address:

```bash
adb connect 192.168.1.100
```

No `adb pair`, no pairing codes and no manually specified port.

## Features

- **No wireless pairing:** No `adb pair` required.
- **Classic ADB:** Uses the traditional TCP port 5555.
- **Automatic startup:** Enables ADB TCP automatically during boot.
- **Lightweight:** Only a small shell script.
- **Easy installation:** Install directly through KernelSU Manager.
- **Easy removal:** Disable or uninstall the module at any time.

## Requirements

- Android device with root access.
- [KernelSU](https://kernelsu.org/) installed.
- ADB installed on your computer.
- Device and computer reachable over the same network (or another network with routing to the device).

## Installation

1. Download the latest release from the [Releases](../../releases) page.
2. Open KernelSU Manager.
3. Navigate to **Modules**.
4. Select **Install from storage**.
5. Choose the downloaded ZIP file.
6. Reboot your device.

That's it!

## Usage

Find your Android device's IP address and connect from your computer:

```bash
adb connect DEVICE_IP
```

Example:

```bash
adb connect 192.168.1.100
```

Check the connection:

```bash
adb devices
```

ADB will use port `5555` automatically when no port is specified.

## How it works

The module uses KernelSU's `service.sh` boot script to enable classic ADB TCP mode.

The script executes:

```bash
setprop service.adb.tcp.port 5555
stop adbd
start adbd
```

This configures the ADB daemon to listen on TCP port 5555.

## Security Warning

ADB over TCP provides powerful access to your Android device.

- Only use this module on trusted networks.
- Never expose port 5555 directly to the public internet.
- Disable the module when you don't need wireless ADB.
- Keep in mind that ADB host authorization is still required. This module removes the wireless pairing requirement, not Android's RSA authorization.

**Use at your own risk.**

## Compatibility

This module is intended for rooted Android devices using KernelSU.

Compatibility may vary depending on:
- Android version.
- ROM implementation.
- ADB daemon configuration.
- KernelSU version.

It has not been tested on every Android device or ROM.

## Disclaimer

This project is provided **"AS IS"**, without warranty of any kind, express or implied.

The author is not responsible for:
- Device malfunctions.
- Bootloops or boot failures.
- Security issues.
- Data loss.
- Any damage resulting from using this module.

You are responsible for understanding the risks before installing it.

## License

This project is licensed under the [MIT License](LICENSE).

---

**Made with ❤️ by kor3992**
