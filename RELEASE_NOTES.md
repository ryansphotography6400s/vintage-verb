# Vintage Verb 1.5.0 release notes (corrected beta candidate)

**Beta.** This is a corrected build of the 1.5.0 beta. It replaces the earlier 1.5.0 beta package. The automated checks are listed in TEST_REPORT.md. No DAW has been tested by hand yet.

## What is in 1.5.0

- Three character modes: 1970s, 1980s and NOW.
- Nine algorithms: Concert Hall, Bright Hall, Dark Hall, Plate, Room, Chamber, Random Space, Ambience and Cathedral.
- Twelve parameters, factory presets, a preset browser, undo and redo, and freeze.
- macOS: Audio Unit, VST3 and a standalone app, universal (Apple silicon and Intel).
- Windows: VST3 (x64). Not yet built or tested on Windows; see TEST_REPORT.md.

## Changes in this corrected build

- **Fix: invalid saved values.** Saved projects and preset files are now sanitised when loaded. A parameter value that is not a finite number falls back to its default. Algorithm and character indices are kept inside their valid range. Before this fix, an out-of-range value could read past an internal table and a non-finite value could enter the reverb feed-back path. Valid saved values load exactly as before.
- **Factory presets: 15 built-in presets only.** The 160 presets converted from ValhallaVintageVerb are not included in this public build. Their licence and redistribution rights are not yet verified. They are kept in the development source and will be considered for a later release once that check is done. The factory preset count shown in host programs is 15.

## Changes since the 1.4.0 test build

- Three visual themes that follow the character.
- The stereo meter is removed.
- The engine level capture is removed. Output is unchanged.
- Release packaging: a macOS installer and an uninstaller.

The DSP, the parameters, the parameter ranges and the preset format are the same as 1.4.0. This release does not change the sound.

## Known limitations

- Not signed with a Developer ID and not notarized. Windows is not code-signed.
- **32-bit processing only, no double-precision (64-bit) audio processing.** The Steinberg validator reports this as unsupported. Hosts that request 64-bit (double-precision) processing may fall back to 32-bit processing. Their behaviour is untested. Double-precision support is not in 1.5.0 and will be a separate, approved task.
- **15 factory presets in this build.** See "Factory presets" above.
- Pro Tools (AAX) is not included.
- CLAP is not included.
- The plug-in window does not show a version number.
- Host testing is incomplete: no DAW has been tested by hand yet. See TEST_REPORT.md.

## Version

1.5.0 (beta, corrected build), for macOS and Windows. The Windows build has not been produced from this corrected source.
