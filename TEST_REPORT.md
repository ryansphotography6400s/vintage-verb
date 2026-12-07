# Vintage Verb 1.5.0: test report (corrected beta candidate)

**Status: 1.5.0 beta, macOS only, corrected candidate.** Automated checks pass on this build (see below). No DAW has been tested by hand, and Windows has not been built or tested from this source. Not a supported release.

Status key: **Verified** = run and passed on this machine. **Not tested** = not run. **Needs real hardware** = cannot be run on the build machine.

## What changed from the earlier 1.5.0 beta

1. Fix in `PluginProcessor.cpp` (`readParams()`): saved values that are not finite fall back to their defaults, and algorithm and character indices are clamped before use. Valid saved values load as before.
2. Public build option `VV_EXCLUDE_VALHALLA_PRESETS` (set ON for this candidate): the 160 ValhallaVintageVerb-derived factory presets are left out until their licence is verified. The build has 15 factory presets. None of the Valhalla preset names appear in the binaries (checked with `strings`).
3. Tests updated for the new preset count, and a hostile-state test added (`tests/plugin_check.cpp`).

The DSP source (`src/dsp/ReverbEngine.cpp`) is unchanged. Its MD5 matches the release-prep backup.

## macOS build (Release, universal, public build)

| Check | Result |
|---|---|
| Release build, arm64 + x86_64, deployment target 11.0 | **Verified.** Built clean. Folder: `release_build_1.5.0_candidate/`. |
| Architectures in AU, VST3 and standalone binaries (`lipo -archs`) | **Verified:** `x86_64 arm64` for all three |
| Valhalla preset names in the binaries (`strings`) | **Verified:** 0 hits in all three |
| Bundle identifier, version, AU identity | **Verified:** `com.vintageverbproject.vintageverb`, 1.5.0. AU manufacturer `Vvrb`, subtype `Vvrb`, type `aufx`. |
| Bundle signature (ad hoc, `codesign --verify --deep --strict`) | **Verified** for all three bundles, in the package staging folder. Ad hoc only, not Developer ID. |
| DSP unit tests (`tests/run_tests.sh`) | **Verified:** 50 passed, 0 failed. Click regression PASS. |
| Headless controls check (public build) | **Verified:** 100 passed, 0 failed. (The earlier 1.5.0 build ran 260 checks, including one per Valhalla preset.) |
| Headless plug-in check (public build) | **Verified:** 118 passed, 0 failed. Includes the hostile-state test. (The earlier build ran 1237 checks, including seven per Valhalla preset.) |
| Headless UI check (public build) | **Verified:** 470 passed, 0 failed |
| Same checks on the internal build (all 175 presets, not shipped) | **Verified:** controls 260 / 0, plug-in 1238 / 0, UI 470 / 0 |
| `auval -v aufx Vvrb Vvrb` on the **installed** public-build AU | **Verified: AU VALIDATION SUCCEEDED.** 40 PASS lines, 0 FAIL. Log: `release_build_1.5.0_candidate/auval_candidate.log`. Headless only. This is not a Logic test. |
| pluginval 1.0.4 (Tracktion, strictness 5) on the public-build VST3 | **Verified: SUCCESS, exit 0.** Log: `release_build_1.5.0_candidate/pluginval_vst3_candidate.log`. |
| Steinberg VST3 validator (VST 3.8.1, universal) on the public-build VST3 | **Verified: 47 tests passed, 0 failed.** The bundle has a `moduleinfo.json` and also exports `IPluginCompatibility`; the validator prefers `moduleinfo.json`. Not a failure. The log lists 64-bit (double) audio processing as not supported; this is the 32-bit limitation below. Log: `release_build_1.5.0_candidate/steinberg_validator_candidate.log`. Extensive tests (`-e`) were not run. |
| Package payload | **Verified by inspection.** `pkgutil --expand-full`: 77 entries, all owned root:wheel in the BOM, install location `/`. Same entry count as the earlier package. No AppleDouble files in the payload. The BOM lists `._` companions for the code-signature folders; the installer behaviour for these is **not tested** (see below). |
| Installing the package and checking the installed files | **Not tested.** The package has not been installed. Installing needs an administrator password. |
| Standalone app launch from this build | **Not tested** |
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
- **15 factory presets.** The ValhallaVintageVerb-derived presets are not in this build pending licence verification.
- **AU resource-usage keys.** JUCE adds `network.client` and a broad file-access key to the AU `Info.plist`. They have no effect on the ad hoc signed bundle. They are unchanged in this build, pending compatibility testing in a sandboxed host.
- Installers and plug-ins are not signed with a Developer ID, so the macOS installer needs the Open workaround (see README).
- The plug-in window does not show a version number. Version 1.5.0 appears in the bundle metadata and the package.
- **Duplicate copies on the development Mac.** The development machine has user-level copies in `~/Library/Audio/Plug-Ins/`. Installing the package adds system-level copies. Hosts may list Vintage Verb twice. The candidate AU was installed to the user folder for the auval run; the earlier copy is backed up in `backup_before_1.5.0_fix_20261207/installed/`.
- **User presets** are saved in `~/Library/Application Support/Vintage Verb/Presets/` (`*.vvpreset`). The package and the uninstall script do not touch this folder.
