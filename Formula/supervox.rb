class Supervox < Formula
  desc "Voice-powered productivity TUI — live call assistant + post-call analysis + agent chat"
  homepage "https://github.com/fortunto2/supervox"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fortunto2/supervox/releases/download/v0.8.0/supervox-aarch64-apple-darwin.tar.gz"
      sha256 "a7bfc58fea4f7f66e952b0e20c5c62014bf6ffdf81207a251e949a8d4f089e69"
    end
  end

  def install
    bin.install "supervox"
  end

  test do
    assert_match "supervox 0.8.0", shell_output("#{bin}/supervox --version")
  end
end
