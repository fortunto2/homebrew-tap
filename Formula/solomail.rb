class Solomail < Formula
  desc "Offline index of Gmail and IMAP mail: search, inbox triage, MCP server"
  homepage "https://github.com/fortunto2/solomail"
  version "0.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fortunto2/solomail/releases/download/v0.2.6/solomail-macos-arm64"
      sha256 "bf01d5ca41ee72cb77d30e76ddf1a2d81feb7b5af85f737b91502c0d3f00fa56"
    end
  end

  def install
    bin.install "solomail-macos-arm64" => "solomail"
  end

  test do
    assert_match "solomail #{version}", shell_output("#{bin}/solomail --version")
  end
end
