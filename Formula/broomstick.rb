class Broomstick < Formula
  desc "Review Mac disk usage in the terminal or with Claude Code and Codex"
  homepage "https://github.com/TimMikeladze/broomstick"
  license "MIT"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.12/broomstick-v0.4.12-macos-arm64.tar.gz"
    sha256 "d8406e6ea41a04dee41324044cb2df4758e28d3f4845a4ba2876447e5a49b8b4"
  else
    url "https://github.com/TimMikeladze/broomstick/releases/download/v0.4.12/broomstick-v0.4.12-macos-x86_64.tar.gz"
    sha256 "78c15848eab58bd5284f12e4f9c1ae8780094fa962f990840bf47df5ef8a901c"
  end

  depends_on macos: :ventura

  def install
    bin.install "broomstick"
  end

  test do
    assert_match "Usage: broomstick", shell_output("#{bin}/broomstick --help")
    assert_match "name: broomstick", shell_output("#{bin}/broomstick skill")
  end
end
