class Findest < Formula
  desc "Fast, keyboard-friendly file browser for macOS"
  homepage "https://github.com/ariel-bentu/findest"
  url "https://github.com/ariel-bentu/findest/releases/download/v0.13.0/findest-0.13.0-macos.tar.gz"
  sha256 "98474571fc6494f5e333413bbbfd7eb3827f35947fea8ae66f2eaadec03d0fef"
  license "MIT"

  bottle do
    root_url "https://github.com/ariel-bentu/findest/releases/download/v0.13.0"
    sha256 cellar: :any_skip_relocation, all: "57ec092a6f0b206bbe430f733f2c82dc0ef934756cc5d0f9b6147c28539f643e"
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
