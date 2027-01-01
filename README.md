<div align="center">

<img src="assets/realui-icon.svg" alt="RealUI icon" width="128" height="128">

# RealUI
### Your Realme. Your rules.

**A systemless Realme customization module for KernelSU, starting with a reversible monochrome boot animation and device diagnostics.**

[![Build](https://github.com/zynoveros-web/RealUI/actions/workflows/build.yml/badge.svg)](https://github.com/zynoveros-web/RealUI/actions/workflows/build.yml)
[![Latest Release](https://img.shields.io/github/v/release/zynoveros-web/RealUI?display_name=tag&style=flat-square&color=silver)](https://github.com/zynoveros-web/RealUI/releases)
![Version](https://img.shields.io/badge/version-0.3.0-silver?style=flat-square)
[![KernelSU](https://img.shields.io/badge/root-KernelSU-black?style=flat-square)](https://kernelsu.org/)

[**Releases**](https://github.com/zynoveros-web/RealUI/releases) · [**Actions**](https://github.com/zynoveros-web/RealUI/actions) · [**Report a bug**](https://github.com/zynoveros-web/RealUI/issues)

</div>

---

## RealUI 0.3.0 — Boot Experience Update

This release corrects the previous foundation's biggest gap: boot animation support was listed in the interface but no animation was included. Version 0.3.0 builds a real Android bootanimation.zip during CI and packages it as a KernelSU systemless overlay at system/media/bootanimation.zip.

### Included and implemented
- **RealUI boot animation:** 480×960 monochrome R / REALUI animation, generated during the GitHub Actions build.
- **Systemless installation:** the module provides system/media/bootanimation.zip; KernelSU mounts it over the system path. The original file is not overwritten on the system partition.
- **Removal rollback:** disabling or uninstalling the module removes its overlay and reveals the original system boot animation.
- **Device diagnostics:** reads device properties, Android version, kernel, architecture and common interface presence.
- **Recovery controls:** WebUI buttons back up, restore and reset RealUI's own configuration.
- **KernelSU WebUI:** device scan uses the KernelSU synchronous ksu.exec bridge and discovers the module directory through ksu.moduleInfo() when available.

### Important compatibility note
Android vendors may load boot animations from different locations or apply vendor-specific behavior. RealUI targets /system/media/bootanimation.zip; a successful build does not prove that a specific Realme firmware uses that path. If the phone continues showing its stock animation, collect the RealUI diagnostic report and device build fingerprint before changing any other boot path.

## Roadmap

| Version | Goal |
|---|---|
| 0.3.0 | Boot foundation |
| 0.4.0 | Device Intelligence |
| 0.5.0 | Live Monitor |
| 0.6.0 | Visual customization |
| 0.7.0 | Gaming tools |
| 1.0.0 | Stable release |
| 1.1.0 | Reliability update: bug fixes, compatibility and verified working features |

The 1.1.0 reliability milestone will only be marked complete after real-device testing. A successful CI build alone is not proof of boot-animation compatibility.

## Feature status

| Feature | Status |
|---|---|
| Boot animation overlay | Implemented in package; device playback needs real-device verification |
| Device and capability diagnostics | Implemented |
| RealUI config backup / restore / reset | Implemented |
| Visual customization | Not implemented |
| Performance tuning | Not implemented |
| Battery tuning | Not implemented |
| Network tuning | Not implemented |
| Security | Diagnostics only |
| System utilities | Not implemented |

## Installation

1. Confirm the phone is rooted with KernelSU and that your manager supports module WebUI.
2. Download the **RealUI-v0.3.0.zip** asset from [Releases](https://github.com/zynoveros-web/RealUI/releases), or use a successful build artifact from [Actions](https://github.com/zynoveros-web/RealUI/actions).
3. In KernelSU Manager, install the module ZIP.
4. Reboot to check the boot animation.
5. If the stock animation remains, disable RealUI in KernelSU Manager; do not manually replace system files.

Do not flash this ZIP in a custom recovery. Do not install GitHub's automatically generated “Source code” archives as module packages.

## Recovery

The WebUI includes buttons to back up, restore or reset config/defaults.conf. These operations affect only RealUI's configuration, not Android system files.

## Safety and rollback

- The boot animation is supplied as a KernelSU systemless overlay; it does not overwrite the original system partition file.
- Removing or disabling the module is the rollback path.
- No CPU/GPU overclocking, voltage changes, thermal-limit removal or hidden performance tweaks are included.
- A successful CI build is not the same as physical-device testing.
- Compatibility varies by Realme model, firmware and Android version.

## Build from source

GitHub Actions installs ImageMagick, generates the animation frames, builds and validates system/media/bootanimation.zip, checks shell syntax, then packages the module ZIP.

## Contributing

Include your phone model, Android version, full build fingerprint, KernelSU version and RealUI diagnostic output when reporting an issue. Remove personal identifiers before sharing logs.

## Credits

Created by **OverStudio**. RealUI is an independent community project and is not affiliated with Realme or OPPO. KernelSU is a separate project; all trademarks belong to their respective owners.
