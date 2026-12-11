cask "detour" do
  version "0.7.2"
  sha256 "8522973a0b913fd1ba6952c8b91165efbd018ff4add75a4fac051037c703eac9"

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
