# Arabic iOS Keyboard

Native iOS custom keyboard with Arabic letters, a top number row, a French AZERTY layout, larger keys, a symbol layer, and a bundled app icon.

## Build
GitHub Actions renders the app icon, generates the Xcode project with XcodeGen, builds an unsigned iOS app, and packages it as an IPA artifact. The IPA is unsigned and must be signed with a valid Apple certificate/provisioning profile or a trusted sideloading service before installation.

## Install and enable
1. Sign the IPA for your iPhone and install it.
2. Open Settings → General → Keyboard → Keyboards → Add New Keyboard.
3. Select Arabic Keyboard.
4. Switch keyboards with the globe key.

The extension does not request Full Access and does not transmit typed text. Key presses are inserted directly through iOS's text document proxy.
