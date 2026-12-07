# Vintage Verb 1.5.0 (beta)

A vintage digital reverb. Formats: Audio Unit (AU) and VST3 on macOS; VST3 on Windows. A standalone app is included on macOS.

Read [TEST_REPORT.md](TEST_REPORT.md) before relying on a host. It lists what has been tested and what has not.

**Beta.** No DAW has been tested by hand yet. The plug-in processes 32-bit audio only. Hosts that ask for 64-bit (double-precision) processing may fall back to 32-bit. See the Known limitations section in RELEASE_NOTES.md.

## Contents of this folder

| File | What it is |
|---|---|
| `VintageVerb-1.5.0-macOS-Universal.pkg` | macOS installer (Apple silicon and Intel) |
| `uninstall-macos.sh` | macOS uninstaller |
| `windows/` | Windows build script and Windows installer script (not yet tested on Windows) |
| `RELEASE_NOTES.md` | What is in 1.5.0 |
| `TEST_REPORT.md` | Verified results and open items |
| `SIGNING.md` | Code signing and notarization status |

## macOS

### Requirements
- macOS 11 (Big Sur) or later
- Apple silicon or Intel Mac
- A host that loads AU or VST3 plug-ins

### Install
1. Double-click `VintageVerb-1.5.0-macOS-Universal.pkg`.
2. The package is not yet signed with an Apple Developer ID, so macOS may refuse to open it. Right-click the file, choose **Open**, then **Open** again. If macOS still blocks it, open **System Settings > Privacy & Security**, scroll down and choose **Open Anyway**.
3. Enter your administrator password. The plug-ins go into system-wide folders.
4. Open your DAW and rescan plug-ins (see below).

### Where it installs
| Item | Location |
|---|---|
| Audio Unit | `/Library/Audio/Plug-Ins/Components/Vintage Verb.component` |
| VST3 | `/Library/Audio/Plug-Ins/VST3/Vintage Verb.vst3` |
| Standalone app | `/Applications/Vintage Verb.app` |

### Find it in your DAW
The plug-in name is **Vintage Verb**. The manufacturer is **VintageVerbProject**. Search for "Vintage Verb" in the plug-in browser. It is a reverb effect (AU type `aufx`, VST3 category Fx / Reverb).

| DAW | How to find it | Status |
|---|---|---|
| Logic Pro | Rescan from the Plug-in Manager (Logic Pro settings) or restart Logic. Look for the AU under VintageVerbProject, or search in the plug-in menu. | Not tested. See TEST_REPORT.md. |
| Ableton Live | Preferences > Plug-Ins > turn on "Use VST3 Plug-In System Folders" (and AU, if listed), then rescan. | Not tested. |
| FL Studio | Options > Manage plugins > Find installed plugins. Use the Mac AU or VST3 entry. | Not tested. |
| REAPER | Options > Preferences > Plug-ins > VST, then Re-scan. VST3 is scanned from the system folder. | Not tested. |
| Cubase / Nuendo | Studio > Plug-in Information (or Plug-in Manager), then rescan. Choose the VST3 entry. | Not tested. |
| Studio One, Bitwig, others | Rescan and search for "Vintage Verb". Use VST3 or AU. | Not tested. |

Hosts that do not appear to list the plug-in: check the host's own plug-in folder setting and rescan. If it still does not appear, see Troubleshooting.

### Uninstall
Open Terminal in this folder and run:

```bash
sudo sh uninstall-macos.sh
```

This removes the three items above. Presets and settings stored in your user Library are kept.

## Windows (not yet tested)

The Windows build and installer are prepared but have not been built or run on a Windows machine. Do not treat them as verified. See `windows/README-WINDOWS.md`.

Intended install location: `C:\Program Files\Common Files\VST3\Vintage Verb.vst3`.

Intended uninstall: Settings > Apps > Vintage Verb > Uninstall.

## Troubleshooting

- **macOS will not open the installer.** Use right-click > Open, or System Settings > Privacy & Security > Open Anyway (see Install above).
- **The plug-in does not appear in the DAW.** Rescan plug-ins in the DAW. Check the install path above. Restart the DAW. If it still does not appear, check that you chose the 64-bit host for Windows, and that the host can scan the system VST3 folder.
- **A host shows "Vintage Verb" but it fails to load.** Note the host name, version, format (AU/VST3) and the operating system, then report it.
- **Presets are missing after an update.** User presets are stored in `~/Library/Application Support/Vintage Verb/Presets/`. The installer and the uninstaller do not remove that folder.

## Support and feedback

Report problems with the host name, version, format, operating system and the steps taken.
