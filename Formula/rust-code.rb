class RustCode < Formula
  desc "AI-powered terminal coding agent written in Rust"
  homepage "https://github.com/fortunto2/rust-code"
  version "0.6.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fortunto2/rust-code/releases/download/v0.6.7/rust-code-macos-aarch64.tar.gz"
      sha256 "1363c5a06b2cfc625583696a7d3adc074c423a2548370679c4026bbd90fd8ba9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fortunto2/rust-code/releases/download/v0.6.7/rust-code-linux-x86_64.tar.gz"
      sha256 "acc3709d1f2b9ad0f719d38ec9da58d35017efe2f20a0c8c818c53cd9e95aa6f"
    end
  end

  depends_on "tmux"
  depends_on "ripgrep"

  def install
    bin.install "rust-code"
  end

  test do
    assert_match "rust-code", shell_output("#{bin}/rust-code --version")
  end
end
