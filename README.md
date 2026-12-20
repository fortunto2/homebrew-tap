# homebrew-tap

Personal Homebrew tap for [@fortunto2](https://github.com/fortunto2) tools.

## Usage

```sh
brew tap fortunto2/tap
brew trust fortunto2/tap   # Homebrew 7+ asks before loading formulae from a third-party tap
```

### Formulae

| package | description | install |
|---------|-------------|---------|
| [rust-synth](https://github.com/fortunto2/rust-synth) | Terminal modular ambient synth | `brew install rust-synth` |
| [screenshield](https://github.com/fortunto2/screenshield) | DLP for video: blur secrets on screens and streams, watch code, catch QR phishing | `brew install screenshield` |
| [solomail](https://github.com/fortunto2/solomail) | Local index of your Gmail boxes: offline search, inbox triage, DKIM/SPF/DMARC check of the domains you send from; CLI + MCP server | `brew install solomail` |

### Casks (prebuilt macOS apps)

| package | description | install |
|---------|-------------|---------|
| [superduper-dsp](https://github.com/fortunto2/superduper-dsp) | 37 audio plugins (CLAP, VST3, AU): mixing, mastering, vocal, synths | `brew install --cask superduper-dsp` |
| [life2film-studio](https://life2film.com/) | Video analyser and montage builder, runs entirely on your machine | `brew install --cask life2film-studio` |

Signed with a Developer ID and notarised by Apple, so it opens without Gatekeeper warnings.
Apple Silicon, macOS 13+. ffmpeg is linked statically — nothing to install first.

### Build from source (any arch, incl. Intel Macs / Linux)

```sh
brew install --head fortunto2/tap/rust-synth
```

This clones the main branch and builds locally with `cargo`.
