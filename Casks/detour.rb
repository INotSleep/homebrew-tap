cask "detour" do
  version "0.7.3"
  sha256 "1ea7a9d900b76a104fd00f7f04691d0d0b75d9ce6fafed0569ee63eae41cbd73"

  url "https://github.com/INotSleep/Detour/releases/download/v#{version}/Detour_#{version}_universal.dmg"
  name "Detour"
  desc "SSH client with end-to-end encrypted sync and teams"
  homepage "https://detourssh.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Detour.app"
  binary "#{appdir}/Detour.app/Contents/MacOS/detour"

  # The vault (~/Library/Application Support/dev.detour.Detour) is left alone: it holds keys and passwords.
  zap trash: [
    "~/Library/Caches/dev.detour.app",
    "~/Library/Saved Application State/dev.detour.app.savedState",
    "~/Library/WebKit/dev.detour.app",
  ]
end
