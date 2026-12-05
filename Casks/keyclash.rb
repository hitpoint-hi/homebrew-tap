cask "keyclash" do
  version "0.1.5"
  sha256 "bbe137bffebb7bd772e2e50397399eee841e0f389907f3d0aa217b704628adcc"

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
