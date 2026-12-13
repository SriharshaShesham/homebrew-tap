cask "macandroid" do
  version "0.2.4"
  sha256 "c09d1867f6edfef3a3f70197bc004b13a174628eee05f9ec89fffb96637e7b36"

  url "https://github.com/SriharshaShesham/Macandroid/releases/download/v#{version}/Macandroid-#{version}-macOS.zip"
  name "Macandroid"
  desc "Android phone companion for notifications, messages, calls, photos and files"
  homepage "https://github.com/SriharshaShesham/Macandroid"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Macandroid.app"

  # Macandroid is not notarized; clear the quarantine flag so it opens without the Gatekeeper prompt.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Macandroid.app"],
        writable_paths: ["{{appdir}}/Macandroid.app"]
  end

  uninstall quit: "dev.macandroid.mac"

  zap trash: [
    "~/Library/Application Support/Macandroid",
    "~/Library/Caches/dev.macandroid.mac",
    "~/Library/Preferences/dev.macandroid.mac.plist",
    "~/Library/Saved Application State/dev.macandroid.mac.savedState",
  ]

  caveats <<~EOS
    The phone app is an APK on the release page:
      https://github.com/SriharshaShesham/Macandroid/releases/latest
    For the phone screen without prompts, apps and the camera, also install:
      brew install scrcpy
      brew install --cask android-platform-tools
  EOS
end
