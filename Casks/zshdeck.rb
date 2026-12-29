cask "zshdeck" do
  version "1.0.1"
  sha256 "ca60e30f5ff7f629a7587e484053916496718162f0d88462393a01f2c022a730"

  url "https://github.com/xudong7930/zshdeck/releases/download/v#{version}/ZshDeck-#{version}-arm64.dmg"
  name "ZshDeck"
  desc "GUI manager for oh-my-zsh (visual compiler for ~/.zshrc)"
  homepage "https://zsdongdong.top"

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
