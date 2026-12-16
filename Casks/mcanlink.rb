cask "mcanlink" do
  version "1.0.3"
  sha256 "fcc0c09ef388f9d2512d939fdd027c170c843b2ac45c47cd3412ebc59fc6f6ef"

  url "https://github.com/SriharshaShesham/McAnLink/releases/download/v#{version}/McAnLink-#{version}-macOS.zip"
  name "McAnLink"
  desc "Android phone companion for notifications, messages, calls, photos and files"
  homepage "https://github.com/SriharshaShesham/McAnLink"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "McAnLink.app"

  # McAnLink is not notarized; clear the quarantine flag so it opens without the Gatekeeper prompt.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/McAnLink.app"],
        writable_paths: ["{{appdir}}/McAnLink.app"]
  end

  uninstall quit: "dev.mcanlink.mac"

  zap trash: [
    "~/Library/Application Support/McAnLink",
    "~/Library/Caches/dev.mcanlink.mac",
    "~/Library/Preferences/dev.mcanlink.mac.plist",
    "~/Library/Saved Application State/dev.mcanlink.mac.savedState",
  ]

  caveats <<~EOS
    The phone app is an APK on the release page:
      https://github.com/SriharshaShesham/McAnLink/releases/latest
    For the phone screen without prompts, apps and the camera, also install:
      brew install scrcpy
      brew install --cask android-platform-tools
  EOS
end
