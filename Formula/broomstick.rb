class Broomstick < Formula
  desc "Review Mac disk usage in the terminal or with Claude Code and Codex"
  homepage "https://github.com/TimMikeladze/broomstick"
  license "MIT"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.13/broomstick-v0.4.13-macos-arm64.tar.gz"
    sha256 "ed99a088763179041a7585bee00cee03313d39aeebcdb06f84f2eb811a5ed5f0"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.13/broomstick-v0.4.13-macos-x86_64.tar.gz"
    sha256 "b5907904cd333bcc401ae8dd109a5cf8b829746e5f00744fc54619e2d4c3506d"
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
