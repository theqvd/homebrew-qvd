# Homebrew tap for QVD

QVD Client for macOS: Apple silicon, macOS 13 (Ventura) or later.

```
brew install --cask theqvd/qvd/qvd-client
```

The app has its own X server inside: XQuartz is not needed. It is signed with Developer ID and notarized by Apple.

Uninstall with `brew uninstall --cask qvd-client`, or `brew uninstall --zap --cask qvd-client` to also remove its settings. The saved password stays in the keychain (service `com.theqvd.client`): remove it from Keychain Access.

Source code: https://github.com/theqvd/qvd-client-qt

More information: https://theqvd.com/
