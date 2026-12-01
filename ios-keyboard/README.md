# Arabic iOS Keyboard

Native iOS custom keyboard extension with Arabic layout, a top number row, a French QWERTY layout toggle, and iOS-style rounded keys.

## Build
The GitHub Actions workflow generates an Xcode project with XcodeGen, builds an unsigned device app, and packages it as an IPA artifact. The IPA is unsigned and must be signed with a valid Apple provisioning profile/certificate before installation.

## Install and enable
1. Install the signed app on iPhone.
2. Open Settings → General → Keyboard → Keyboards → Add New Keyboard.
3. Select Arabic Keyboard.
4. Switch keyboards with the globe key.

The extension does not request Full Access and does not transmit typed text.
