<div align="center">

<img src="assets/realui-icon.svg" alt="RealUI icon" width="128" height="128">

# RealUI
### Your Realme. Your rules.

**A device-aware, systemless customization framework for Realme phones, powered by KernelSU.**

[![Build](https://github.com/zynoveros-web/RealUI/actions/workflows/build.yml/badge.svg)](https://github.com/zynoveros-web/RealUI/actions/workflows/build.yml)
[![Latest Release](https://img.shields.io/github/v/release/zynoveros-web/RealUI?display_name=tag&style=flat-square&color=silver)](https://github.com/zynoveros-web/RealUI/releases)
![Version](https://img.shields.io/badge/version-0.2.0-silver?style=flat-square)
[![KernelSU](https://img.shields.io/badge/root-KernelSU-black?style=flat-square)](https://kernelsu.org/)

[**Releases**](https://github.com/zynoveros-web/RealUI/releases) · [**Actions**](https://github.com/zynoveros-web/RealUI/actions) · [**Report a bug**](https://github.com/zynoveros-web/RealUI/issues)

</div>

---

## The idea

RealUI is being built to bring a unified customization experience to the Realme ecosystem. It detects device information, checks available system interfaces, and provides a foundation for carefully selected features instead of blindly applying the same tweaks to every phone.

**Powerful customization. Clear status. Reversible configuration.**

> RealUI is in early development. Version 0.2.0 adds the intelligence and recovery foundation; it is not a complete custom ROM, and most feature modules are still planned.

## What's new in 0.2.0 — Intelligence Update

- **Capability detection:** read-only checks for device identity, Android version, kernel, KernelSU indicators and common sysfs interface presence.
- **Feature engine:** reports feature configuration states without executing unfinished feature handlers.
- **Configuration recovery:** back up, restore or reset RealUI's own `config/defaults.conf`.
- **Expanded diagnostics:** boot and manual reports now include capability and feature-state information.
- **WebUI refresh:** an Intelligence Center with device scan, capability status, feature roadmap and recovery commands.

## Platform modules

| Module | State in 0.2.0 |
|---|---|
| RealUI Core — device and environment detection | Foundation implemented |
| RealUI Feature Engine — safe feature-state reporting | Foundation implemented |
| RealUI Recovery — RealUI config backup/restore/reset | Implemented for module config only |
| RealUI Boot & Visuals | Planned |
| RealUI Boost | Planned; no performance tuning handler |
| RealUI Battery | Planned; no power tuning handler |
| RealUI Network | Planned |
| RealUI Security | Diagnostic foundation only |
| RealUI System | Planned |

## Installation

1. Confirm that your phone is rooted with a compatible **KernelSU** setup.
2. Open the [Releases page](https://github.com/zynoveros-web/RealUI/releases).
3. Download the RealUI ZIP attached to a release.
4. In KernelSU Manager, install the module ZIP and follow the manager's prompts.
5. Reboot only when the installer or feature instructions request it.

**Do not flash this ZIP in a custom recovery.** RealUI is a KernelSU module package.

If no release asset is available yet, do not install a source-code ZIP as the module package. You can download a successful build artifact from the [Actions page](https://github.com/zynoveros-web/RealUI/actions).

## Configuration recovery

The recovery script manages only RealUI's own feature configuration. It does not back up or restore Android system files.

Run these commands from a root shell, one at a time:

```sh
# Save the current RealUI feature configuration
sh /data/adb/modules/realui/core/recovery.sh backup

# Restore the saved RealUI configuration
sh /data/adb/modules/realui/core/recovery.sh restore

# Save a backup, then reset RealUI settings to safe defaults
sh /data/adb/modules/realui/core/recovery.sh reset
```

## Safety

- All system-modifying feature flags are off by default.
- Detection of a sysfs path does not mean it is safe to write to it.
- No blanket CPU/GPU overclocking, voltage manipulation or thermal-limit removal.
- The current feature engine reports states; it does not run unfinished tweak handlers.
- The recovery script changes only RealUI's configuration file.
- Compatibility must be validated on real devices; a successful build does not prove device compatibility.

## Build from source

GitHub Actions validates shell syntax and essential module files, then packages a module ZIP as an artifact. The release workflow publishes a ZIP when a valid version tag is pushed or when manually dispatched.

## Project status

RealUI targets the Realme device family, but **universal compatibility is not claimed**. Hardware, Android version, firmware, KernelSU version and available kernel interfaces vary between devices. Device-specific profiles and modifying features will require explicit compatibility checks and real-device testing.

## Contributing

Bug reports and carefully tested improvements are welcome. Include phone model, Android version, build number, KernelSU version and relevant RealUI diagnostic output. Remove personal identifiers before posting logs.

## Credits & disclaimer

Created by **OverStudio**. RealUI is an independent community project and is not an official Realme or OPPO product. KernelSU is a separate project; all trademarks belong to their respective owners.

<div align="center">**REALUI · BUILT FOR CONTROL. DESIGNED WITH CARE.**</div>
