cask "life2film-studio" do
  version "0.5.3"
  sha256 "2aa8bb0fd08b7f118ba057b7ff44363a67eb5e0e5b6d7fcf26ce63c8c4e1a558"

  url "https://github.com/fortunto2/life2film-landing/releases/download/desktop-v#{version}/Life2FilmStudio.dmg"
  name "Life2Film Studio"
  desc "Timeline editor that plays a film from its original files, with an agent door"
  homepage "https://life2film.com/studio/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Life2Film Studio.app"

  zap trash: [
    "~/Library/Application Support/Life2Film Studio",
    "~/Library/Caches/com.life2film.studio",
    "~/Library/Caches/Life2Film Studio",
    "~/Library/Preferences/com.life2film.studio.plist",
    "~/Library/Saved Application State/com.life2film.studio.savedState",
  ]
end
