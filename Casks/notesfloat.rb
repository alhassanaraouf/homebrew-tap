cask "notesfloat" do
  version "0.6.0"
  sha256 "cfc451cd3a11cad2e709b5bfe80b22c8119e242ad8104c5bb67d0bac69bcb8b2"

  url "https://github.com/alhassanaraouf/NotesFloat/releases/download/v#{version}/NotesFloat-#{version}.dmg"
  name "NotesFloat"
  desc "Floating, Raycast Notes-style window for Apple Notes"
  homepage "https://github.com/alhassanaraouf/NotesFloat"

  livecheck do
    url "https://github.com/alhassanaraouf/NotesFloat/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "NotesFloat.app"

  zap trash: [
    "~/Library/Caches/me.raoufs.alhassan.NotesFloat",
    "~/Library/Preferences/app.notesfloat.NotesFloat.plist",
    "~/Library/Preferences/local.notesfloat.plist",
    "~/Library/Preferences/me.raoufs.alhassan.NotesFloat.plist",
  ]

  caveats <<~EOS
    NotesFloat isn't notarized yet, so macOS may block the first launch.
    Allow it once with:
      xattr -dr com.apple.quarantine /Applications/NotesFloat.app
  EOS
end
