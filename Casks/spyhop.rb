cask "spyhop" do
  version "2.1.6"
  sha256 "3c1fa10cdb8bc5aeeb9735a685d2d7bfb60ac9c3840d3a49d7e2906123407602"

  url "https://github.com/leeleelee3264/spyhop/releases/download/v#{version}/Spyhop-#{version}.dmg"
  name "Spyhop"
  desc "Every AI coding session on one board, each with its own progress"
  homepage "https://github.com/leeleelee3264/spyhop"

  depends_on macos: ">= :ventura"

  app "Spyhop.app"

  # Not signed with an Apple Developer ID, so let it open without the Gatekeeper prompt
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Spyhop.app"]
  end

  uninstall quit: "io.github.leeleelee3264.spyhop"

  zap trash: [
    "~/.spyhop",
    "~/Library/LaunchAgents/com.spyhop.app.plist",
    "~/Library/LaunchAgents/com.spyhop.board.plist",
  ]

  caveats <<~EOS
    Spyhop needs the Xcode Command Line Tools (xcode-select --install) and a logged-in claude or codex CLI.
    Coming from the browser version? Open Spyhop once; it takes over the board and offers to clean up the old version.
  EOS
end
