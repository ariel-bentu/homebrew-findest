class Findest < Formula
  desc "Fast, keyboard-friendly file browser for macOS"
  homepage "https://github.com/ariel-bentu/findest"
  url "https://github.com/ariel-bentu/findest/releases/download/v0.12.0/findest-0.12.0-macos.tar.gz"
  sha256 "db0a36bad3b134bb42fff9da4f563f750c8b13bbdfd1257646be1e507bfe5e06"
  license "MIT"

  bottle do
    root_url "https://github.com/ariel-bentu/findest/releases/download/v0.12.0"
    sha256 cellar: :any_skip_relocation, all: "a2de9ea8c58179bf2da7db04b05cbaec0760b9dcf1be6d3d4fc0920a78e042e3"
  end

  depends_on :macos

  def install
    bin.install "findest"
  end

  def caveats
    <<~EOS
      Run `findest` once to install Findest.app (into /Applications, or
      ~/Applications if that isn't writable) and open it. After
      `brew upgrade findest`, run `findest` again to update the app.

      `findest <folder>` opens a folder. Cloud drives and the Trash need
      Full Disk Access: System Settings > Privacy & Security.

      `findest search <query>` searches file names from the terminal.
      To let AI agents (Claude Code) use it:
        findest skill install
    EOS
  end

  test do
    assert_predicate bin/"findest", :executable?
    assert_match "findest search", shell_output("#{bin}/findest help")
  end
end
