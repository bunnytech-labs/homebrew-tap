# Homebrew cask for the Superfactory desktop app: `brew install --cask bunnytech-labs/tap/superfactory-app`.
# Copied into the tap repository (bunnytech-labs/homebrew-tap, Casks/superfactory-app.rb) after each
# `bun run release:desktop --publish-public <dir>`, which writes its version and sha256 for the .dmg it put on
# the tap's release v<version>.
cask "superfactory-app" do
  version "0.4.70"
  sha256 "bfd70ecd69cf0eaefcf2bf897cd09e21b4fd7935dae03d5be9323ef96afa9cfc"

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
