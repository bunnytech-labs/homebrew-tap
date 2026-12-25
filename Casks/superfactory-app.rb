# Homebrew cask for the Superfactory desktop app: `brew install --cask bunnytech-labs/tap/superfactory-app`.
# Copied into the tap repository (bunnytech-labs/homebrew-tap, Casks/superfactory-app.rb) after each
# `bun run release:desktop --publish-public <dir>`, which writes its version and sha256 for the .dmg it put on
# the tap's release v<version>.
cask "superfactory-app" do
  version "0.4.56"
  sha256 "ba66440103ca914ed4a0a265f56d67942d60722f646b9699e438b0b28941e706"

  url "https://github.com/bunnytech-labs/homebrew-tap/releases/download/v#{version}/Superfactory_#{version}_aarch64.dmg"
  name "Superfactory"
  desc "Desktop app for Superfactory: your projects' Claude Code agents from anywhere"
  homepage "https://github.com/bunnytech-labs/homebrew-tap"

  # It updates itself from the server it's paired with (apps/desktop/README.md › Releases and updates).
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Superfactory.app"

  zap trash: [
    "~/Library/Application Support/io.bringes.superfactory.desktop",
    "~/Library/Caches/io.bringes.superfactory.desktop",
    "~/Library/WebKit/io.bringes.superfactory.desktop",
  ]
end
