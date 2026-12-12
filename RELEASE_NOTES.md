# Vintage Verb 1.5.0 release notes (beta)

**Beta.** The automated checks are listed in TEST_REPORT.md. No DAW has been tested by hand yet.

## What is in 1.5.0

- Three character modes: 1970s, 1980s and NOW.
- Nine algorithms: Concert Hall, Bright Hall, Dark Hall, Plate, Room, Chamber, Random Space, Ambience and Cathedral.
- Twelve parameters, 195 factory presets, a preset browser, undo and redo, and freeze.
- macOS: Audio Unit, VST3 and a standalone app, universal (Apple silicon and Intel).
- Windows: VST3 (x64). Not yet built or tested on Windows; see TEST_REPORT.md.

## Changes in this build

- **195 factory presets.** 35 built-in presets and 160 new presets written for Vintage Verb. None is converted from, or derived from, a third-party preset.
- **Output 0 dB** for every factory preset.
- **Knob double-click** returns the control to the value it had in the loaded preset. With no preset loaded, it returns to the default.
- **Fix: invalid saved values.** Saved projects and preset files are now sanitised when loaded. A parameter value that is not a finite number falls back to its default. Algorithm and character indices are kept inside their valid range. Before this fix, an out-of-range value could read past an internal table and a non-finite value could enter the reverb feed-back path. Valid saved values load exactly as before.

## Changes since the 1.4.0 test build

- Three visual themes that follow the character.
- The stereo meter is removed.
- The engine level capture is removed. Output is unchanged.
- Release packaging: a macOS installer and an uninstaller.

The DSP, the parameters, the parameter ranges and the preset format are the same as 1.4.0. This release does not change the sound.

## Known limitations

- Not signed with a Developer ID and not notarized. Windows is not code-signed.
- **32-bit processing only, no double-precision (64-bit) audio processing.** The Steinberg validator reports this as unsupported. Hosts that request 64-bit (double-precision) processing may fall back to 32-bit processing. Their behaviour is untested. Double-precision support is not in 1.5.0 and will be a separate, approved task.
- Pro Tools (AAX) is not included.
- CLAP is not included.
- The plug-in window does not show a version number.
- Host testing is incomplete: no DAW has been tested by hand yet. See TEST_REPORT.md.

## Version

1.5.0 (beta), for macOS and Windows. The Windows build has not been produced from this source.
