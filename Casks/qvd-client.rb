cask "qvd-client" do
  version "5.1.3"
  sha256 "d4ba527438e9186bd39bf9253db826ae9b2d2953915f63b466d257136af7e91f"

  url "https://github.com/theqvd/qvd-client-qt/releases/download/v#{version}/QVD_Client-#{version}-macos-arm64.dmg",
      verified: "github.com/theqvd/qvd-client-qt/"
  name "QVD Client"
  desc "Virtual desktop client with its own X server"
  homepage "https://theqvd.com/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "QVD_Client.app"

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
