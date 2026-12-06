cask "zeroshot" do
  arch arm: "-arm64", intel: ""

  version "2.3.21"
  sha256 arm:   "46798c2e59964272eb8b75e216e9c9ae7e7f90710223a97f9784e2cecb3390e1",
         intel: "c4170c19e2de1abf7affebfa6806b864e86fea2c7a7f365652b9e892e2591961"

  url "https://pub-41dbdb6445344348bd3f3ab1cd8d37e7.r2.dev/Zero%20Shot-#{version}#{arch}.dmg",
      verified: "pub-41dbdb6445344348bd3f3ab1cd8d37e7.r2.dev/"
  name "Zero Shot"
  desc "System-wide instant AI text rewriting across 996 specialized lenses"
  homepage "https://zeroshot.now"

  livecheck do
    url "https://pub-41dbdb6445344348bd3f3ab1cd8d37e7.r2.dev/latest-mac.yml"
    regex(/^version:\s*v?(\d+(?:\.\d+)+)/i)
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "Zero Shot.app"

  zap trash: [
    "~/Library/Application Support/Zero Shot",
    "~/Library/Application Support/zeroshot-desktop",
    "~/Library/Caches/com.zeroshot.now.desktop",
    "~/Library/Preferences/com.zeroshot.now.desktop.plist",
    "~/Library/Saved Application State/com.zeroshot.now.desktop.savedState",
  ]
end
