class Solomail < Formula
  desc "Local index of your Gmail boxes: offline search, inbox triage, DKIM/SPF/DMARC check, MCP server"
  homepage "https://github.com/fortunto2/solomail"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fortunto2/solomail/releases/download/v0.2.3/solomail-macos-arm64"
      sha256 "52fa9ae02e9b61c44b92b79784901cc96e6acc1736a1e0cfef29dc92457cb6b1"
    end
  end

  def install
    bin.install "solomail-macos-arm64" => "solomail"
  end

  test do
    assert_match "solomail 0.2.3", shell_output("#{bin}/solomail --version")
  end
end
