class Solomail < Formula
  desc "Local index of your Gmail boxes: offline search, inbox triage, DKIM/SPF/DMARC check, MCP server"
  homepage "https://github.com/fortunto2/solomail"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fortunto2/solomail/releases/download/v0.2.5/solomail-macos-arm64"
      sha256 "0773fe957ed8280cc53882fd9d08d345463c1fe581d7d809414e7adcc1160f38"
    end
  end

  def install
    bin.install "solomail-macos-arm64" => "solomail"
  end

  test do
    assert_match "solomail #{version}", shell_output("#{bin}/solomail --version")
  end
end
