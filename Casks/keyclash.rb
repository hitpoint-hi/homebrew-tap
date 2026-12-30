cask "keyclash" do
  version "0.1.9"
  sha256 "4c77f7f15601a019957179d76d1fcb7b314d118823a449bccce4e1a85f3152e0"

  url "https://github.com/hitpoint-hi/keyclash/releases/download/v#{version}/Keyclash-#{version}.zip"
  name "Keyclash"
  desc "Keyboard shortcut map and conflict finder"
  homepage "https://keyclash.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Keyclash.app"

  zap trash: "~/Library/Application Support/Keyclash"
end
