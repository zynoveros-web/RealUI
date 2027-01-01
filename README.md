<div align="center">

<img src="assets/realui-icon.svg" alt="RealUI icon" width="128" height="128">

# RealUI
### Your Realme. Your rules.

**A systemless Realme customization module for KernelSU, with a reversible boot overlay, device intelligence and read-only live diagnostics.**

[![Build](https://github.com/zynoveros-web/RealUI/actions/workflows/build.yml/badge.svg)](https://github.com/zynoveros-web/RealUI/actions/workflows/build.yml)
[![Latest Release](https://img.shields.io/github/v/release/zynoveros-web/RealUI?display_name=tag&style=flat-square&color=silver)](https://github.com/zynoveros-web/RealUI/releases)
![Version](https://img.shields.io/badge/version-1.1.0-silver?style=flat-square)
[![KernelSU](https://img.shields.io/badge/root-KernelSU-black?style=flat-square)](https://kernelsu.org/)

[**Releases**](https://github.com/zynoveros-web/RealUI/releases) · [**Actions**](https://github.com/zynoveros-web/RealUI/actions) · [**Report a bug**](https://github.com/zynoveros-web/RealUI/issues)

</div>

---

## RealUI 1.1.0 — Reliability and diagnostics

RealUI is a KernelSU module, not a replacement Android ROM. It installs a systemless boot animation overlay and provides a KernelSU WebUI for device information, live read-only readings and configuration recovery.

### Implemented
- **Boot animation package:** generated monochrome 480×960, 30 fps animation with 24 ordered PNG frames.
- **Systemless overlay:** packages the animation at `/system/media/bootanimation.zip`; removing or disabling the module is the rollback path.
- **Device intelligence:** reports manufacturer, model, device code, Android release/SDK, build fingerprint, kernel and architecture.
- **Live monitor:** reads battery percentage/status, CPU0 frequency, memory availability, uptime and thermal-zone count when exposed by the firmware.
- **Security diagnostics:** reports selected boot/root environment indicators. This is not a malware scanner or a security guarantee.
- **Configuration recovery:** backup, restore and safe reset of RealUI's own configuration.
- **CI validation:** shell syntax, module metadata, boot ZIP integrity, exact frame sequence and descriptor checks.

### Compatibility warning — Realme C55
The package is built and structurally validated in GitHub Actions. It has **not** been confirmed on a physical Realme C55. Realme/OPPO firmware can use different boot animation lookup paths or vendor-specific behavior. The current overlay targets `/system/media/bootanimation.zip`. Do not claim boot playback works until it is checked on the phone.

If the stock animation remains, disable RealUI in KernelSU Manager and collect:
- Realme C55 model and device code
- Android/realme UI version and full build fingerprint
- KernelSU version
- RealUI diagnostic report
- Read-only listing of bootanimation paths under `/system`, `/product`, `/system_ext` and `/vendor`

### Feature status

| Feature | Status |
|---|---|
| Boot animation overlay | Packaged; physical playback unverified |
| Device intelligence | Implemented |
| Live monitor | Implemented; read-only, sensor availability varies |
| Security diagnostics | Implemented; informational only |
| Config backup / restore / reset | Implemented |
| Visual customization beyond boot animation | Not implemented |
| Performance tuning | Not implemented |
| Battery profiles/tuning | Not implemented |
| Network tuning | Not implemented |
| System utilities | Not implemented |

RealUI deliberately does not overclock, alter voltage, disable thermal protections, or write to undocumented tuning nodes. Features that are not implemented remain disabled and are not advertised as working.

## Installation

1. Confirm your phone is rooted with KernelSU and the manager supports module WebUI.
2. Download the `RealUI-v1.1.0.zip` asset from [Releases](https://github.com/zynoveros-web/RealUI/releases).
3. Install the ZIP through KernelSU Manager.
4. Reboot and check the boot animation.
5. If anything behaves unexpectedly, disable the module in KernelSU Manager.

Do not flash this ZIP in a custom recovery. Do not install GitHub's automatically generated “Source code” archives as module packages.

## Recovery and removal

The WebUI recovery buttons back up, restore or reset only RealUI's own configuration. To roll back the boot overlay, disable or uninstall RealUI through KernelSU Manager. No original system partition file is manually overwritten.

## Build from source

GitHub Actions installs ImageMagick, generates the animation, validates the archive and shell scripts, then packages the module ZIP. The release workflow publishes a ZIP only when the tag matches `module.prop`.

## Contributing

Include your phone model, Android version, full build fingerprint, KernelSU version and RealUI diagnostic output when reporting an issue. Remove personal identifiers before sharing logs.

## Credits

Created by **OverStudio**. RealUI is an independent community project and is not affiliated with Realme or OPPO. KernelSU is a separate project; all trademarks belong to their respective owners.
