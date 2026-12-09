cask "boxbox" do
  version "1.1.2"
  sha256 "c318738fa5ead734bd4608f6dc674763dd59e0096d1df64ef4bc88190090b134"

  url "https://github.com/Txtus/boxbox-releases/releases/download/v#{version}/Boxbox-#{version}.dmg",
      verified: "github.com/Txtus/boxbox-releases/"
  name "Boxbox"
  desc "Bar that shows every coding agent session and its status"
  homepage "https://txtus.github.io/boxbox-site/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Boxbox.app"

  uninstall quit: "de.titusnachtwey.Boxbox"

  zap trash: [
    "~/Library/Application Support/Boxbox",
    "~/Library/Caches/Boxbox",
    "~/Library/Caches/de.titusnachtwey.Boxbox",
    "~/Library/HTTPStorages/de.titusnachtwey.Boxbox",
    "~/Library/Preferences/de.titusnachtwey.Boxbox.plist",
  ]
end
