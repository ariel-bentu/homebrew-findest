class Findest < Formula
  desc "Fast, keyboard-friendly file browser for macOS"
  homepage "https://github.com/ariel-bentu/findest"
  url "https://github.com/ariel-bentu/findest/releases/download/v0.15.1/findest-0.15.1-macos.tar.gz"
  sha256 "b512a98428cce9b12c6e22835446a2c4cef84a62d75bb751230e975ffffeddd1"
  license "MIT"

  bottle do
    root_url "https://github.com/ariel-bentu/findest/releases/download/v0.15.1"
    sha256 cellar: :any_skip_relocation, all: "0d49d166df515a476b21213e9ffefca76cde75232b136386651493a032d841b9"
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
