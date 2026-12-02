cask "keyclash" do
  version "0.1.4"
  sha256 "090f01f33957d72473a393f26ed53af4298abf4be947da5583e42b9ede33a262"

  url "https://github.com/hitpoint-hi/keyclash/releases/download/v#{version}/Keyclash-#{version}.zip",
      verified: "github.com/hitpoint-hi/keyclash/"
  name "Keyclash"
  desc "Keyboard shortcut map and conflict finder for macOS"
  homepage "https://keyclash.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Keyclash.app"

  zap trash: [
    "~/Library/Application Support/Keyclash",
  ]
end
