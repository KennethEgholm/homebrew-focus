cask "focus-menu-bar-timer" do
  version "1.4"
  sha256 "732551f8a385de61fd852056495911006227ee2f14293bd56668a30d70b2c58b"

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
