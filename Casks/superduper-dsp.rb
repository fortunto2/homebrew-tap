cask "superduper-dsp" do
  version "0.21.3"
  sha256 "4d714cda67c0b9fdab77a82ba483cb681faffcd467e5017075c315033ac7377f"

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

  # Homebrew shows no installer window, so there is no box to untick: send no install count.
  pkg "SuperDuperDSP-#{version}-macos-arm64.pkg",
      choices: [
        {
          "choiceIdentifier" => "stats",
          "choiceAttribute"  => "selected",
          "attributeSetting" => 0,
        },
      ]

  uninstall pkgutil: [
              "co.superduperai.pkg.agent",
              "co.superduperai.pkg.au",
              "co.superduperai.pkg.clap", "co.superduperai.pkg.piano",
              "co.superduperai.pkg.vst3"
            ],
            delete:  "/Library/Application Support/SuperDuperDSP"

  zap trash: "~/.superduper-dsp"
end
