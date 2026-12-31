# RealUI

**Redefine your Realme.** A systemless KernelSU customization project by OverStudio.

**Status: Early development.** This repository is a safe foundation, not a claim that every feature works on every Realme device.

## Current foundation
- KernelSU module scaffold and metadata
- Device and Android-version detection
- Compatibility report and diagnostic logging
- KernelSU WebUI dashboard
- Conservative configuration defaults
- GitHub Actions ZIP packaging

## Roadmap
| Feature area | Planned scope |
|---|---|
| RealUI Boot | Boot animation and startup experience |
| RealUI Visuals | Supported fonts, sounds and visual resources |
| RealUI Boost | Device-specific performance profiles |
| RealUI Battery | Power profiles and diagnostics |
| RealUI Network | DNS and connectivity tools |
| RealUI Security | Privacy and security diagnostics |
| RealUI System | Supported system settings and service diagnostics |

Roadmap items are not yet implemented unless explicitly identified as current features.

## Safety
- No universal overclocking or voltage changes.
- Thermal protections are never disabled.
- No critical system files are replaced by this initial release.
- System overlays require a compatible KernelSU metamodule.
- Device-specific changes must be checked and tested before activation.
- Back up important data and keep a recovery route before installing root modules.

## Build and install
GitHub Actions validates shell syntax and packages the module into a ZIP. Download the artifact from a successful workflow run. Install through KernelSU Manager.

RealUI is an independent community project by OverStudio. It is not an official Realme product and is not affiliated with Realme or OPPO.
