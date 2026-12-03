cask "qvd-client" do
  version "5.2.1"
  sha256 "b20874ff3f1cdfa6069fae1805e0ac94ec7288d47b1ec8992e19322645c56161"

  url "https://github.com/theqvd/qvd-client-qt/releases/download/v#{version}/QVD_Client-#{version}-macos-arm64.dmg"
  name "QVD Client"
  desc "Virtual desktop client with its own X server"
  homepage "https://theqvd.com/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "QVD_Client.app"

  # USB (since 5.2.0): the system service com.theqvd.client.usb lives inside the app and the client registers it
  # with SMAppService. Unregister it before the app is removed, or launchd keeps an orphan entry that cannot start.
  # It does nothing when no service is registered and never blocks the uninstall.
  uninstall_preflight_steps do
    run "QVD_Client.app/Contents/MacOS/QVD_Client", base:         :appdir,
                                                    args:         ["--unregister-usb-service"],
                                                    must_succeed: false,
                                                    print_stderr: false
  end

  # The saved password lives in the keychain (service com.theqvd.client) and zap cannot remove it.
  zap trash: [
    "~/.nx",
    "~/Library/Application Support/QVDProject",
    "~/Library/Preferences/com.qindel.qvd.X11.plist",
    "~/Library/Preferences/com.qvdproject.QVD_Client.plist",
    "~/Library/Preferences/com.theqvd.client.plist",
    "~/Library/Saved Application State/com.theqvd.client.savedState",
  ]
end
