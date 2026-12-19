# Homebrew formula for the superfactory npm package: `brew install bunnytech-labs/tap/superfactory`.
# Copied into the tap repository (bunnytech-labs/homebrew-tap, Formula/superfactory.rb) after each npm
# publish; apps/cli/scripts/publish-npm.ts writes its url and sha256 for the tarball it published.
class Superfactory < Formula
  desc "Run Claude Code agents for your projects from anywhere"
  homepage "https://github.com/bunnytech-labs/homebrew-tap"
  url "https://registry.npmjs.org/superfactory/-/superfactory-0.4.39.tgz"
  sha256 "e8e17d3ae69fca89661f38a25a33990e95ce9207d018e8dd25d70fa2dd211238"

  depends_on "node"

  def install
    # The package has no install script; npm adds this platform's Bun and Postgres (optional dependencies).
    system "npm", "install", *std_npm_args
    # Every command of the package: superfactory and superfactory-claude.
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "superfactory #{version}", shell_output("#{bin}/superfactory --version")
    assert_match "superfactory [path]", shell_output("#{bin}/superfactory --help")
    assert_match "superfactory-claude [task", shell_output("#{bin}/superfactory-claude --help")
  end
end
