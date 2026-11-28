cask "kinbar" do
  version "0.1.0"
  sha256 "1a262a50106796b0d62e6fb9e8acbb8ee865c1a1d3b92fbe8a185bb3542a28c3"

  url "https://github.com/ALU-syntax/kinbar/releases/download/v#{version}/Kinbar-#{version}.zip"
  name "Kinbar"
  desc "Pixel pets that keep an eye on your Claude Code sessions"
  homepage "https://github.com/ALU-syntax/kinbar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Kinbar.app"

  uninstall quit: "io.github.alu-syntax.kinbar"

  zap trash: [
    "~/.claude/kinbar",
    "~/Library/Preferences/io.github.alu-syntax.kinbar.plist",
  ]

  caveats <<~EOS
    Kinbar reads session state written by its Claude Code plugin. Open Kinbar and choose
    "Set Up the Claude Code Plugin…" in its menu, or run in Claude Code:
      /plugin marketplace add ALU-syntax/kinbar
      /plugin install kinbar@kinbar
  EOS
end
