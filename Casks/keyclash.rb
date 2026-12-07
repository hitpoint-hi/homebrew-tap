cask "keyclash" do
  version "0.1.6"
  sha256 "8ed2c9a4657b0bf763971b858b84951aa54c716f9470a679cc22f03b2ea12b88"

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
