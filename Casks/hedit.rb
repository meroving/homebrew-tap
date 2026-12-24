cask "hedit" do
  version "0.3.0"
  sha256 "8f46ff72cd23cbdf3c280034ff8cba92d2f86acc0d969416b66b8c6891e1bfa4"

  url "https://github.com/meroving/hedit/releases/download/v#{version}/hedit-#{version}.dmg"
  name "hedit"
  desc "Fix AI-generated HTML documents in place, saving minimal patches"
  homepage "https://github.com/meroving/hedit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "hedit.app"

  zap trash: [
    "~/Library/Caches/app.hedit.hedit",
    "~/Library/WebKit/app.hedit.hedit",
  ]
end
