class Broomstick < Formula
  desc "Review Mac disk usage in the terminal or with Claude Code and Codex"
  homepage "https://github.com/TimMikeladze/broomstick"
  license "MIT"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.14/broomstick-v0.4.14-macos-arm64.tar.gz"
    sha256 "5af97e31e46e16d52d77bac9c85dad8a10cb9f3aaa31075b2b77d07339a231ae"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.14/broomstick-v0.4.14-macos-x86_64.tar.gz"
    sha256 "b73dc0e523bc466414c608637cccf0ff52b7533d8398ed572e098f5347f55021"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
    assert_match "name: broomstick", shell_output("#{bin}/broomstick skill")
    assert_match "broomstick v#{version}", shell_output("BROOMSTICK_NO_UPDATE_CHECK=1 #{bin}/broomstick version")
  end
end
