cask "pixlok" do
  version "1.4.0"
  sha256 "6181dea601a2421013599d7ceb18afbed12951a72d4a06ab967843b745b01003"

  url "https://github.com/SriharshaShesham/Pixlok/releases/download/v#{version}/Pixlok-#{version}.zip"
  name "Pixlok"
  desc "Fast image viewer that steps through every picture in a folder"
  homepage "https://github.com/SriharshaShesham/Pixlok"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Pixlok.app"

  # Pixlok is not notarized; clear the quarantine flag so it opens without the Gatekeeper prompt.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Pixlok.app"],
        writable_paths: ["{{appdir}}/Pixlok.app"]
  end

  zap trash: [
    "~/Library/Caches/io.github.sriharshashesham.picsl",
    "~/Library/Caches/io.github.sriharshashesham.pixlok",
    "~/Library/Preferences/io.github.sriharshashesham.picsl.plist",
    "~/Library/Preferences/io.github.sriharshashesham.pixlok.plist",
    "~/Library/Saved Application State/io.github.sriharshashesham.picsl.savedState",
    "~/Library/Saved Application State/io.github.sriharshashesham.pixlok.savedState",
  ]
end
