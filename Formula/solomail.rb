class Solomail < Formula
  desc "Offline index of Gmail and IMAP mail: search, inbox triage, MCP server"
  homepage "https://github.com/fortunto2/solomail"
  version "0.2.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fortunto2/solomail/releases/download/v0.2.12/solomail-macos-arm64"
      sha256 "d714c8670a4d6f906af62cfd29b69f1ed0c1f4d763e245b1bbc4acf6cc70b974"
    end
  end

  def install
    bin.install "solomail-macos-arm64" => "solomail"
  end

  test do
    assert_match "solomail #{version}", shell_output("#{bin}/solomail --version")
  end
end
