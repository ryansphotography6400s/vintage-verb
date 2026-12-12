# Vintage Verb 1.5.0: test report (beta)

**Status: 1.5.0 beta, macOS only.** Headless checks pass on the current source (see below). No DAW has been tested by hand, and Windows has not been built or tested from this source. Not a supported release.

Status key: **Verified** = run and passed on this machine. **Verified (earlier build)** = run and passed on an earlier 1.5.0 candidate, not re-run on the current source. **Not tested** = not run. **Needs real hardware** = cannot be run on the build machine.

## What changed in this build

1. Factory presets: 195 in total. 35 built-in presets and 160 new presets written for Vintage Verb from its own controls. None of the 160 is converted from, or derived from, a third-party preset, and none of their names match the Valhalla preset list.
2. Every factory preset has Output at 0 dB.
3. Double-clicking a knob returns it to the value it had in the loaded preset. With no preset loaded, it returns to the parameter default.
4. Earlier beta fix in `PluginProcessor.cpp` (`readParams()`): saved values that are not finite fall back to their defaults, and algorithm and character indices are clamped before use. Valid saved values load as before.

The DSP source (`src/dsp/ReverbEngine.cpp`) is unchanged. Its MD5 matches the release-prep backup.

## Current source: headless checks (195-preset build)

| Check | Result |
|---|---|
| Headless controls check, public build | **Verified:** 475 passed, 0 failed. Includes the output-0 dB check for every preset. |
| Headless plug-in check, public build | **Verified:** 1378 passed, 0 failed. Includes the hostile-state test. |
| Headless UI check, public build | **Verified:** 501 passed, 0 failed. Includes the preset-list and knob-reset checks. |
| Same three checks, internal build | **Verified:** controls 475 / 0, plug-in 1378 / 0, UI 501 / 0 |
| Standalone app | **Verified:** built from this source and launched from the build folder. Not installed. |

These headless checks do not open a host, and they do not check keyboard focus or mouse behaviour on screen.

## Earlier 1.5.0 candidate (15 factory presets): not re-run on the current source

These results come from the earlier candidate, which had 15 factory presets. They must be run again on the current build before a release package is made.

| Check | Result on the earlier candidate |
|---|---|
| Release build, arm64 + x86_64, deployment target 11.0 | **Verified (earlier build).** Folder: `release_build_1.5.0_candidate/`. |
| Architectures in AU, VST3 and standalone binaries (`lipo -archs`) | **Verified (earlier build):** `x86_64 arm64` for all three |
| Bundle identifier, version, AU identity | **Verified (earlier build):** `com.vintageverbproject.vintageverb`, 1.5.0. AU manufacturer `Vvrb`, subtype `Vvrb`, type `aufx`. |
| Bundle signature (ad hoc, `codesign --verify --deep --strict`) | **Verified (earlier build).** Ad hoc only, not Developer ID. |
| DSP unit tests (`tests/run_tests.sh`) | **Verified (earlier build):** 50 passed, 0 failed. Click regression PASS. |
| `auval -v aufx Vvrb Vvrb` on the installed public-build AU | **Verified (earlier build): AU VALIDATION SUCCEEDED.** 40 PASS, 0 FAIL. Headless only. This is not a Logic test. |
| pluginval 1.0.4 (strictness 5) on the public-build VST3 | **Verified (earlier build): SUCCESS, exit 0.** |
| Steinberg VST3 validator (VST 3.8.1) on the public-build VST3 | **Verified (earlier build): 47 tests passed, 0 failed.** The log lists 64-bit (double) audio processing as not supported; this is the 32-bit limitation below. Extensive tests (`-e`) were not run. |
| Package payload | **Verified (earlier package) by inspection:** 77 entries, owned root:wheel, install location `/`. No AppleDouble files in the payload. The BOM lists `._` companions for the code-signature folders; the installer behaviour for these is **not tested**. |

## Not tested

| Check | Status |
|---|---|
| Installing the package and checking the installed files | **Not tested.** Installing needs an administrator password. |
| Intel Mac hardware | **Not tested.** The Intel code is in the binaries, but no Intel machine was used. |

## Logic Pro, Ableton Live, FL Studio, REAPER, Cubase and others

| Host | Status |
|---|---|
| Logic Pro | **Not tested.** Logic Pro is installed on this machine, but was not opened to avoid interrupting your sessions. |
| Ableton Live, FL Studio, REAPER, Cubase | **Not tested** |
| Studio One, Bitwig, Pro Tools | **Not tested.** Pro Tools (AAX) is not in this release. |

Nothing in this report confirms that any DAW loads, displays or automates Vintage Verb.

## Windows

| Check | Status |
|---|---|
| Windows x64 VST3 build from the corrected source | **Needs real Windows machine.** Not built. |
| Installer compile (Inno Setup) | **Needs real Windows machine.** Not compiled. |
| Plug-in load in a Windows host | **Needs real Windows machine** |
| Uninstall | **Needs real Windows machine** |

## Known issues

- **Limitation: 32-bit processing only.** The plug-in does not support 64-bit (double-precision) audio processing. Hosts may fall back to 32-bit processing. Not changed in 1.5.0.
- **Packaged installer not rebuilt for the 195-preset build.** The package described above is from the earlier candidate. A new package must pass the checks in this report before release.
- **AU resource-usage keys.** JUCE adds `network.client` and a broad file-access key to the AU `Info.plist`. They have no effect on the ad hoc signed bundle. They are unchanged in this build, pending compatibility testing in a sandboxed host.
- Installers and plug-ins are not signed with a Developer ID, so the macOS installer needs the Open workaround (see README).
- The plug-in window does not show a version number. Version 1.5.0 appears in the bundle metadata and the package.
- **Duplicate copies on the development Mac.** The development machine has user-level copies in `~/Library/Audio/Plug-Ins/`. Installing the package adds system-level copies. Hosts may list Vintage Verb twice.
- **User presets** are saved in `~/Library/Application Support/Vintage Verb/Presets/` (`*.vvpreset`). The package and the uninstall script do not touch this folder.
