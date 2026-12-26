cask "superduper-dsp" do
  version "0.22.0"
  sha256 "ff53a3a44ea3862d2abf7160cd852f6919368e3f2fdb7cdc707f9e71b44d878e"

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
