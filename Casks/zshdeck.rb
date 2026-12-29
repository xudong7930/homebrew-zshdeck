cask "zshdeck" do
  version "1.0.0"
  sha256 "bd2474722563389643a9a739a3715b8291a02598de7d5b9085fa1e587a387385"

  url "https://github.com/xudong7930/zshdeck/releases/download/v#{version}/ZshDeck-#{version}-arm64.dmg"
  name "ZshDeck"
  desc "GUI manager for oh-my-zsh (visual compiler for ~/.zshrc)"
  homepage "https://zshdeck.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "ZshDeck.app"

  zap trash: [
    "~/Library/Application Support/ZshDeck",
    "~/Library/Preferences/com.xudong.zshdeck.plist",
    "~/Library/Caches/com.xudong.zshdeck",
    "~/.zshdeck",
  ]
end
