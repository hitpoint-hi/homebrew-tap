cask "keyclash" do
  version "0.1.7"
  sha256 "88c57e8bc671bb7d033df7cb9392728623c51100a8f700ff1cab0bb993812548"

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
