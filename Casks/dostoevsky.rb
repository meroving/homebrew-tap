cask "dostoevsky" do
  version "1.3.1"
  sha256 "2ca3667d1cd6e64c4665a9205e6e25d039ef1d8e7719f1c1d2b914b3f438ad3a"

  url "https://github.com/meroving/dostoevsky/releases/download/v#{version}/Dostoevsky-#{version}.dmg"
  name "Dostoevsky"
  desc "Writing app that keeps alternatives of any phrase in place"
  homepage "https://dostoevsky.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself (TECH-NOTES §14), so `brew upgrade` leaves it alone.
  auto_updates true
  depends_on macos: :ventura

  app "Dostoevsky.app"

  # Only the .dmg build's own data. A sandboxed build's container isn't Homebrew's to remove.
  zap trash: [
    "~/Library/Application Support/Dostoevsky",
    "~/Library/Caches/app.dostoevsky.Dostoevsky",
    "~/Library/Saved Application State/app.dostoevsky.Dostoevsky.savedState",
  ]
end
