cask "valkey" do
  version "1.6"
  sha256 "a47f2d570c3683319bff8f07414cabe780c5cae158341d4f2dbb71374aed7582"

  url "https://github.com/alhassanaraouf/Valkey.app/releases/download/app-v#{version}/Valkey.dmg"
  name "Valkey.app"
  desc "Run local Valkey servers from the menu bar"
  homepage "https://valkey.app/"

  livecheck do
    url "https://valkey.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Valkey.app"

  zap trash: [
    "~/Library/Application Support/Valkey",
    "~/Library/Caches/app.valkey.Valkey",
    "~/Library/Preferences/app.valkey.Valkey.plist",
  ]

  caveats <<~EOS
    Valkey.app isn't notarized yet, so macOS may say it is damaged on first launch.
    Allow it once with:
      xattr -dr com.apple.quarantine /Applications/Valkey.app
  EOS
end
