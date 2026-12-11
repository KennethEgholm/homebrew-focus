cask "focus-menu-bar-timer" do
  version "1.3"
  sha256 "de171ae731a58ed58c926ab4b3178406c2ed0c8215efb633e8e06b0288b76aa8"

  url "https://github.com/KennethEgholm/focus-app/releases/download/v#{version}/Focus-#{version}.zip"
  name "Focus – Menu Bar Timer"
  desc "Calm menu bar focus timer with Do Not Disturb and calendar integration"
  homepage "https://kennethegholm.github.io/focus-app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :golden_gate

  app "Focus.app"

  zap trash: "~/Library/Containers/com.dkkenegh.Focus"
end
