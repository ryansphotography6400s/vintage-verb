# Vintage Verb 1.5.0: test report

**Status: 1.5.0 beta, macOS only.** Automated checks pass (see below). No DAW has been tested by hand, and Windows has not been built or tested. Not a supported release.

Status key: **Verified** = run and passed on this machine. **Not tested** = not run. **Needs real hardware** = cannot be run on the build machine.

## macOS build (Release, universal)

| Check | Result |
|---|---|
| Release build, arm64 + x86_64 (`CMAKE_OSX_ARCHITECTURES="arm64;x86_64"`, deployment target 11.0) | **Verified.** Built clean. |
| Architectures in AU binary (`lipo -archs`) | **Verified:** `x86_64 arm64` |
| Architectures in VST3 binary | **Verified:** `x86_64 arm64` |
| Architectures in standalone app binary | **Verified:** `x86_64 arm64` |
| Architectures in the installed AU (`~/Library/Audio/Plug-Ins/Components`) | **Verified:** `x86_64 arm64` |
| Bundle identifier, version, AU identity (in the package payload) | **Verified:** `com.vintageverbproject.vintageverb`, 1.5.0 / 1.5.0. AU: manufacturer `Vvrb`, subtype `Vvrb`, type `aufx`, name `VintageVerbProject: Vintage Verb`. |
| Bundle signature (ad hoc, `codesign --verify --deep --strict`) | **Verified** for all three bundles, in the package payload. Ad hoc only, not Developer ID. |
| Headless controls check (every control, algorithm, character, preset, parameter range) | **Verified:** 260 passed, 0 failed |
| Headless plug-in check (processing, presets, state save/restore, legacy projects) | **Verified:** 1237 passed, 0 failed |
| Headless UI check (layout, overlaps, label fit, control wiring) | **Verified:** 470 passed, 0 failed |
| `auval -v aufx Vvrb Vvrb` on the **installed** AU (`~/Library/Audio/Plug-Ins/Components/Vintage Verb.component`, a 1.5.0 build made earlier from the same sources) | **Verified: AU VALIDATION SUCCEEDED** (all tests passed, including render at 22050 / 44100 / 48000 / 96000 / 192000 Hz, parameter scheduling, MIDI, 1 and 2 channel tests). |
| `auval -v aufx Vvrb Vvrb` on the **exact release AU**, installed to `~/Library/Audio/Plug-Ins/Components/Vintage Verb.component` (the release binary's MD5 matches the copy in the package payload) | **Verified: AU VALIDATION SUCCEEDED.** Component version 1.5.0 (0x10500). Manufacturer `VintageVerbProject` (`Vvrb`), type `aufx`, subtype `Vvrb`. Bundle `com.vintageverbproject.vintageverb`, 1.5.0 / 1.5.0. Binary: `x86_64 arm64`. The log has 40 PASS lines, 0 FAIL and 0 WARN. (The one line containing "fail" is a test name, "Render should fail".) Log: `release_build_1.5.0/auval_release_installed.log`. Headless only. This is not a Logic test. |
| The release AU's binary versus the earlier 1.5.0 build | The two binaries differ. The differing strings I checked are only the build time and compile date. `src/dsp/ReverbEngine.cpp` matches the release-prep backup byte for byte. I did not diff the full binaries. |
| VST3 validation with pluginval 1.0.4 (Tracktion, strictness 5) on the exact release VST3 (`reverb/release_build_1.5.0/VintageVerb_artefacts/Release/VST3/Vintage Verb.vst3`) | **Verified: SUCCESS, exit 0.** 19 test groups run and completed, 0 failures, 0 warnings. Plugin reported as `VintageVerbProject: Vintage Verb v1.5.0`. Tests: scan, cold and warm open, plugin info and programs, editor (including open during processing), audio processing, state, automation, editor automation, parameter listing, auval, bus layouts. Log: `release_build_1.5.0/pluginval_vst3_release_1.5.0.log`; console: `release_build_1.5.0/pluginval_vst3_release_1.5.0.stdout.txt`. pluginval was downloaded from the official `Tracktion/pluginval` release v1.0.4 (macOS zip, Developer ID signed by Tracktion Software Corp, notarized). |
| Steinberg VST3 validator (VST 3.8.1, built from the official `steinbergmedia/vst3sdk` source, universal arm64 + x86_64) on the exact release VST3 | **Verified: 47 tests passed, 0 failed, exit 0.** One warning: the bundle has a `moduleinfo.json` and the factory also exports `IPluginCompatibility`; the validator says `moduleinfo.json` is preferred. Not a failure. The log also lists 15 notes saying 64-bit (double) audio processing is not supported; the plug-in processes 32-bit only, which is a limitation, not a failure. Log: `release_build_1.5.0/steinberg_validator_release_1.5.0.log`. Build log: `reverb/vst3sdk_validator_work/build_validator.log`. Extensive tests (`-e`) were not run. |
| Package payload and destinations | **Verified by inspection, not by installing.** `pkgutil --expand-full` and `lsbom`: 77 payload files, owners root:wheel, install-location `/`, relocatable false. Destinations: `/Applications/Vintage Verb.app`, `/Library/Audio/Plug-Ins/Components/Vintage Verb.component`, `/Library/Audio/Plug-Ins/VST3/Vintage Verb.vst3`. None of these paths exists on this Mac, so the package would not overwrite a copy. |
| Installing the package and checking the installed files | **Not tested.** The package has not been installed. Installing requires an administrator password. |
| Standalone app launch from the release build | **Not tested** |
| Snapshot tool (visual check) | **Not built or run** in this release |
| Intel Mac hardware | **Not tested.** The Intel code is in the binaries (see above), but no Intel machine was used. |

## Logic Pro, Ableton Live, FL Studio, REAPER, Cubase and others

| Host | Status |
|---|---|
| Logic Pro | **Not tested.** Logic Pro is installed on this machine, but it was not opened to avoid interrupting your sessions. `auval` passing is a headless check and is not the same as loading the plug-in in Logic. |
| Ableton Live | **Not tested** |
| FL Studio | **Not tested** |
| REAPER | **Not tested** |
| Cubase | **Not tested** |
| Studio One, Bitwig, Pro Tools | **Not tested.** Pro Tools (AAX) is not in this release. |

Nothing in this report confirms that any DAW loads, displays or automates Vintage Verb. Those steps need a real test.

## Windows

| Check | Status |
|---|---|
| Windows x64 VST3 build | **Needs real Windows machine.** Not built. No Windows toolchain on this Mac. |
| Installer compile (Inno Setup) | **Needs real Windows machine.** Not compiled. |
| Plug-in load in a Windows host | **Needs real Windows machine** |
| Uninstall | **Needs real Windows machine** |

See `windows/README-WINDOWS.md` for the exact steps.

## Formats not in this release

| Format | Status |
|---|---|
| AAX (Pro Tools) | **Not built.** The Avid AAX SDK is not on this machine and needs an Avid developer agreement. |
| CLAP | **Not built.** JUCE 8.0.4 does not include CLAP. A third-party wrapper would be needed. Not evaluated for this release. |

## Known issues

- **Limitation: 32-bit processing only.** The plug-in does not support 64-bit (double-precision) audio processing. The Steinberg validator reports this as unsupported (15 notes in its log). Hosts may fall back to 32-bit processing. What a given host does, and whether audio sounds the same, is untested. This is documented for 1.5.0 and is not changed: no DSP changes, and the approved sound is kept. Adding double-precision support would be a separate, explicitly approved task with its own tests and listening comparisons.
- The VST3 bundle has both `moduleinfo.json` and `IPluginCompatibility` (validator warning). Harmless, not changed for 1.5.0.
- Installers and plug-ins are not signed with a Developer ID, so the macOS installer needs the Open workaround (see README).
- The plug-in window does not show a version number. Version 1.5.0 appears in the bundle metadata, the AU component version and the package, not in the window.
- The package payload lists AppleDouble `._` entries for each bundle when inspected with `pkgutil --payload-files`. These are standard extended-attribute storage and are not a sign of a broken package, but they were not checked by an install.
- **Duplicate copies on the development Mac.** The development machine has user-level copies in `~/Library/Audio/Plug-Ins/`. Installing the package adds system-level copies in `/Library/Audio/Plug-Ins/`. Hosts may list Vintage Verb twice. Remove the user-level copies first if you install the package on that Mac. Backups of the earlier copies are in `reverb/backup_before_release_candidate_1.5.0/` and `reverb/backup_before_1.5.0_install/`. This does not affect friends who only install the package.
- **User presets** are saved in `~/Library/Application Support/Vintage Verb/Presets/` (`*.vvpreset`). The package and the uninstall script do not touch this folder (checked in `src/Presets.cpp` and `uninstall-macos.sh`). Not tested by an install.
