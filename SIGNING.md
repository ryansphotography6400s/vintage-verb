# Signing and notarization: what is needed

Nothing here has been bought, created or submitted. Each item below needs your decision.

## macOS

| Step | What it needs | Cost and account | Status |
|---|---|---|---|
| Developer ID Application certificate | Apple Developer Program membership | About US$99 a year, with your Apple ID and legal details | Not started. Needs your approval. |
| Sign the AU, VST3 and app with that certificate | The certificate above. Hardened runtime. | None beyond the membership | Not started. Build scripts currently use ad hoc signing (`codesign --sign -`). |
| Notarization (`notarytool`) of the package | The membership, an app-specific password or API key | None beyond the membership | Not started |
| Staple the notarization ticket | Successful notarization | None | Not started |
| Developer ID Installer certificate for the `.pkg` | Same membership | None beyond the membership | Not started |

Without notarization, friends will see the "cannot be verified" warning on the installer. The README explains the workaround.

## Windows

| Step | What it needs | Cost and account | Status |
|---|---|---|---|
| Authenticode code signing of the VST3 DLL and the installer | A code-signing certificate from a certificate authority. Standard certificates are typically paid per year. EV certificates cost more and need a hardware token. | Paid, annual. Requires your legal identity. | Not started. Needs your approval. |
| Timestamping the signature | A timestamp server (usually free through the certificate authority) | None | Not started |
| SmartScreen reputation | Time, and downloads from many users. A new signed certificate does not clear the warning immediately. | None | Expect a warning at first. |

Without a certificate, Windows will show a SmartScreen or unknown-publisher warning when the installer runs.

## Decisions needed from you

1. Whether to buy an Apple Developer Program membership (about US$99 a year).
2. Whether to buy a Windows code-signing certificate, and which type.
3. Which name and legal details to use for the publisher or developer account. I will not use personal details without your explicit approval.
4. Whether to ship the first release unsigned and say so, which is the current plan.

## What is ready now

- macOS: a clean universal package, built from the Release configuration, with bundles that pass `codesign --verify`.
- Windows: a build script and an Inno Setup script. The installer is not yet compiled. Signing hooks are not in the script.
