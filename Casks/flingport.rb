cask "flingport" do
  version "0.13.3"
  sha256 "81c91c844b97cfaebafddf3b0d189f82de83ebbf870da60f9923fb5d6352877b"

  url "https://github.com/orfixe/flingport/releases/download/v#{version}/Flingport-#{version}-mac.zip"
  name "Flingport"
  desc "TV remote and casting for Chromecast, Google TV, Android TV and smart TVs"
  homepage "https://github.com/orfixe/flingport"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  installer script: {
    executable: "/usr/bin/env",
    args:       [
      "FLING_PORT_TAG=v#{version}",
      "FLING_PORT_BUNDLED=#{staged_path}/Flingport Installer.app/Contents/Resources/Flingport.app.zip",
      "FLING_PORT_NO_BREW=1",
      "FLING_PORT_NO_LAUNCH=1",
      "/bin/bash",
      "#{staged_path}/Flingport Installer.app/Contents/Resources/install.sh",
    ],
  }

  uninstall quit:   "app.orfixe.flingport",
            delete: "~/Applications/Flingport.app"

  # the files macos/uninstall.sh removes (its Keychain items are left: uninstall.sh removes those);
  # screenshots in ~/Pictures/Fling and adb's own key stay
  zap trash: [
    "~/Applications/Fling Port.app",
    "~/Library/Application Support/Fling Port",
    "~/Library/Application Support/Fling",
    "~/Library/Caches/app.orfixe.flingport",
    "~/Library/Caches/Fling Port",
    "~/Library/HTTPStorages/app.orfixe.flingport",
    "~/Library/HTTPStorages/app.orfixe.flingport.binarycookies",
    "~/Library/Logs/Fling Port",
    "~/Library/Logs/Fling.log",
    "~/Library/Logs/Fling.log.1",
    "~/Library/Preferences/app.orfixe.flingport.plist",
    "~/Library/Saved Application State/app.orfixe.flingport.savedState",
    "~/Library/WebKit/app.orfixe.flingport",
  ]

  caveats <<~EOS
    Flingport is installed to ~/Applications/Flingport.app after its signature is checked
    against the release's signed SHA256SUMS.txt. It is signed ad hoc, not notarized by Apple.
  EOS
end
