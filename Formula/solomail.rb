class Solomail < Formula
  desc "Offline index of Gmail and IMAP mail: search, inbox triage, MCP server"
  homepage "https://github.com/fortunto2/solomail"
  version "0.2.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fortunto2/solomail/releases/download/v0.2.10/solomail-macos-arm64"
      sha256 "fc12c837f9deaa5b8df9d8cddcfc26a8a27a955a2e6f7fee5db2b8791eee9791"
    end
  end

  def install
    bin.install "solomail-macos-arm64" => "solomail"
  end

  test do
    assert_match "solomail #{version}", shell_output("#{bin}/solomail --version")
  end
end
