cask "superduper-dsp" do
  version "0.21.1"
  sha256 "fbc43b2146e9b8129c4098d40446a088f6680aee9afa46cd13448ea53e13872a"

  url "https://github.com/fortunto2/superduper-dsp/releases/download/v#{version}/SuperDuperDSP-#{version}-macos-arm64.pkg"
  name "SuperDuper DSP"
  desc "37 audio plugins (CLAP, VST3, AU): mixing, mastering, vocal, synths"
  homepage "https://github.com/fortunto2/superduper-dsp"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  pkg "SuperDuperDSP-#{version}-macos-arm64.pkg"

  uninstall pkgutil: [
              "co.superduperai.pkg.agent",
              "co.superduperai.pkg.au",
              "co.superduperai.pkg.clap", "co.superduperai.pkg.piano",
              "co.superduperai.pkg.vst3"
            ],
            delete:  "/Library/Application Support/SuperDuperDSP"

  zap trash: "~/.superduper-dsp"
end
