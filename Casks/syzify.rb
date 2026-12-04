cask "syzify" do
  arch arm: "aarch64", intel: "x64"

  version "0.15.0"
  sha256 arm:   "4ee07bc45f49103db9b49ad11ad1147dfdec6ff15dcf88073c62064c9ac80ab2",
         intel: "23989e8069b45198349b6dd0498e2fe3b0cdd5f9cf349f9059338f1d544cf386"

  url "https://github.com/Stasyanz/syzify/releases/download/v#{version}/Syzify_#{version}_#{arch}.dmg"
  name "Syzify"
  desc "Private training log that keeps your activities on your computer"
  homepage "https://syzify.siliconbasement.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Syzify.app"

  # Syzify is not notarized by Apple yet, so macOS would call a quarantined copy
  # "damaged". This is the same step the website asks for after a manual download.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Syzify.app"]
  end

  # The vault holds the user's own activities and is never removed. Neither is
  # Application Support, whose only file records where a moved vault is.
  zap trash: [
    "~/Library/Caches/com.syzify.app",
    "~/Library/Preferences/com.syzify.app.plist",
    "~/Library/WebKit/com.syzify.app",
  ]

  caveats <<~EOS
    Syzify is not notarized by Apple. This cask removes the quarantine flag from
    the app so that it opens; you are trusting this tap and its GitHub releases.

    Syzify updates itself from inside the app.
  EOS
end
