# Vintage Verb 1.5.0 release notes

**Beta.** macOS VST3 and AU pass the automated checks listed in TEST_REPORT.md. No DAW has been tested by hand yet.

## What is in 1.5.0

- Three character modes: 1970s, 1980s and NOW.
- Nine algorithms: Concert Hall, Bright Hall, Dark Hall, Plate, Room, Chamber, Random Space, Ambience and Cathedral.
- Twelve parameters, factory presets, a preset browser, undo and redo, and freeze.
- macOS: Audio Unit, VST3 and a standalone app, universal (Apple silicon and Intel).
- Windows: VST3 (x64). Not yet tested on Windows; see TEST_REPORT.md.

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
- The standalone app and plug-in bundles take their icon from the new mark (`brand/png/VintageVerb-mark-1024.png`). The icon was not checked visually in a Finder window.
- Host testing is incomplete: no DAW has been tested by hand yet. See TEST_REPORT.md.

## Version

1.5.0, for macOS and Windows.
