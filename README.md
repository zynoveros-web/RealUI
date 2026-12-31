<div align="center">

<img src="assets/realui-icon.svg" alt="RealUI icon" width="128" height="128">

# RealUI

### Your Realme. Your rules.

**A device-aware, systemless customization framework for Realme phones, powered by KernelSU.**

[![Build](https://github.com/zynoveros-web/RealUI/actions/workflows/build.yml/badge.svg)](https://github.com/zynoveros-web/RealUI/actions/workflows/build.yml)
[![Latest Release](https://img.shields.io/github/v/release/zynoveros-web/RealUI?display_name=tag&style=flat-square&color=silver)](https://github.com/zynoveros-web/RealUI/releases)
[![License](https://img.shields.io/badge/license-see%20repository-lightgrey?style=flat-square)](LICENSE)
[![KernelSU](https://img.shields.io/badge/root-KernelSU-black?style=flat-square)](https://kernelsu.org/)

[**Get RealUI**](https://github.com/zynoveros-web/RealUI/releases) · [**Documentation**](#installation) · [**Report a bug**](https://github.com/zynoveros-web/RealUI/issues)

</div>

---

## The idea

RealUI is being built to bring a unified customization experience to the Realme ecosystem. It detects device information, checks the environment, and provides a foundation for carefully selected features instead of blindly applying the same tweaks to every phone.

The goal is simple: **make customization powerful, understandable, and reversible.**

> RealUI is in early development. The current build is a foundation release—not a complete custom ROM, and not every planned feature is available.

## What exists today

| Component | Current state |
|---|---|
| KernelSU module structure | Implemented |
| Device information detection | Implemented |
| Basic Realme family identification | Implemented |
| Diagnostic logging and reports | Implemented |
| KernelSU WebUI dashboard | Foundation implemented |
| Conservative feature configuration | Implemented |
| Automated module ZIP build | Workflow configured |
| Device-specific feature profiles | Planned |
| Boot animation and visual customization | Planned |

## The RealUI platform

<details>
<summary><strong>01 · RealUI Core</strong> — detection, compatibility and diagnostics</summary>

The foundation layer collects Android build properties, device identifiers, kernel information and KernelSU environment details. It is designed to make feature decisions based on what a device actually reports.
</details>

<details>
<summary><strong>02 · RealUI Boot & Visuals</strong> — startup identity and appearance</summary>

Planned work includes a RealUI boot experience, supported visual resources, and reversible appearance options.
</details>

<details>
<summary><strong>03 · RealUI Boost</strong> — performance profiles</summary>

Planned device-aware profiles and diagnostics. No universal overclocking, voltage manipulation, or thermal-limit removal.
</details>

<details>
<summary><strong>04 · RealUI Battery</strong> — power awareness</summary>

Planned battery diagnostics and conservative power profiles, subject to device support.
</details>

<details>
<summary><strong>05 · RealUI Network</strong> — connectivity tools</summary>

Planned network diagnostics and user-controlled connectivity options.
</details>

<details>
<summary><strong>06 · RealUI Security</strong> — transparency and checks</summary>

Foundation diagnostics are present. Future checks will report what they can verify without pretending that a scan guarantees device security.
</details>

<details>
<summary><strong>07 · RealUI System</strong> — advanced controls</summary>

Planned system utilities where a safe, supported implementation exists for the detected device.
</details>

## Installation

1. Confirm that your phone is rooted with a compatible **KernelSU** setup.
2. Open the [Releases page](https://github.com/zynoveros-web/RealUI/releases).
3. Download the RealUI ZIP attached to a release.
4. In KernelSU Manager, install the module ZIP and follow the manager's prompts.
5. Reboot only when the installer or feature instructions request it.

**Important:** Do not flash this ZIP in a custom recovery. RealUI is a KernelSU module package.

If no release asset is available yet, do not install a source-code ZIP as though it were the module package. You can download a successful build artifact from the [Actions page](https://github.com/zynoveros-web/RealUI/actions).

## Safety comes first

- Features stay disabled unless explicitly enabled and supported.
- No blanket CPU/GPU overclocking or voltage changes.
- Thermal protections must never be disabled.
- The foundation release does not replace critical system files.
- System file overlays may require a compatible KernelSU metamodule.
- Back up important data and keep a recovery path before installing root modules.
- Compatibility must be validated on real devices; a successful build does not prove device compatibility.

## Build from source

The repository includes a GitHub Actions workflow that checks shell syntax, validates essential module files, and packages the module as a ZIP.

- Push to `main` or run the workflow manually to create a build artifact.
- Push a version tag such as `v0.1.0`, or manually run the release workflow, to publish a GitHub Release with the module ZIP attached.

## Project status

RealUI currently targets the Realme device family, but **universal compatibility is not claimed**. Hardware, Android version, firmware, KernelSU version and available kernel interfaces vary between devices. Features will be enabled only when their requirements can be checked.

## Contributing

Bug reports, device compatibility reports and carefully tested improvements are welcome. When reporting a device issue, include the phone model, Android version, build number, KernelSU version, and the relevant RealUI diagnostic output. Remove personal identifiers before posting logs.

## Credits & disclaimer

Created by **OverStudio**.

RealUI is an independent community project. It is not an official Realme or OPPO product and is not affiliated with either company. KernelSU is a separate project; all trademarks belong to their respective owners.

<div align="center">

**REALUI · BUILT FOR CONTROL. DESIGNED WITH CARE.**

</div>
