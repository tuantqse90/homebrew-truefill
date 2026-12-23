cask "truefill" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "dc3236ff8654d5dce411c837ea48213afa7ec66238f42215ae0212e967a4ba5f",
         intel: "fcf78040aafbe04e61ffaef982f1d83148f584e4c0c948db8e89008f47c98e69"

  url "https://github.com/tuantqse90/truefill/releases/download/v#{version}/Truefill_#{version}_#{arch}.dmg"
  name "Truefill"
  desc "Strategy tester for trading bots written in Python"
  homepage "https://getchord.xyz/truefill"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Truefill.app"

  zap trash: [
    "~/Library/Application Support/xyz.truefill.app",
    "~/Library/Caches/xyz.truefill.app",
    "~/Library/Saved Application State/xyz.truefill.app.savedState",
    "~/Library/WebKit/xyz.truefill.app",
  ]

  caveats <<~EOS
    Truefill is not notarised by Apple yet, so macOS asks once the first time it opens:
      open Truefill, click Done, then System Settings, Privacy & Security, Open Anyway.
    Or, in Terminal:
      xattr -dr com.apple.quarantine /Applications/Truefill.app
  EOS
end
