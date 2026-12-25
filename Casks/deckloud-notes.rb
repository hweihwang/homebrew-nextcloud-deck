cask "deckloud-notes" do
  version "0.2.1"
  sha256 "a0ac439e628300d1f084dfc1455ad95fabf16c5950feed463cd792d2ce94d948"

  url "https://github.com/hweihwang/deckloud-notes-releases/releases/download/v#{version}/macos-arm64-DeckloudNotes.dmg"
  name "Deckloud Notes"
  desc "Nextcloud Notes, works offline"
  homepage "https://deckloud.com/notes/"

  depends_on arch: :arm64
  depends_on :macos

  app "Deckloud Notes.app"

  uninstall quit: "com.deckloud.notes"

  zap trash: [
    "~/Library/Application Support/Deckloud Notes",
    "~/Library/Application Support/com.deckloud.notes",
    "~/Library/Caches/com.deckloud.notes",
    "~/Library/HTTPStorages/com.deckloud.notes",
    "~/Library/Preferences/com.deckloud.notes.plist",
    "~/Library/Saved Application State/com.deckloud.notes.savedState",
    "~/Library/WebKit/com.deckloud.notes",
  ]
end
