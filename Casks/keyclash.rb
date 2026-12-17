cask "keyclash" do
  version "0.1.8"
  sha256 "fe0c6c7bc9fb98f03a719c8dbed7a709efc4bae648ec22ea8c58e590424ca3e2"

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
