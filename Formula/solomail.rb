class Solomail < Formula
  desc "Offline index of Gmail and IMAP mail: search, inbox triage, MCP server"
  homepage "https://github.com/fortunto2/solomail"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fortunto2/solomail/releases/download/v0.2.7/solomail-macos-arm64"
      sha256 "da4933aa36e0e6542809b22db0569ad1a925e7c7ad0601ea636af63f72820f5b"
    end
  end

  def install
    bin.install "solomail-macos-arm64" => "solomail"
  end

  test do
    assert_match "solomail #{version}", shell_output("#{bin}/solomail --version")
  end
end
