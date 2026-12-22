cask "deckloud-notes" do
  version "0.1.4"
  sha256 "850e5955f1ded4aa0ba1c8c8a76d484330127f1553bd10a672b921d4b5e96f57"

  url "https://github.com/hweihwang/deckloud-notes-releases/releases/download/v#{version}/macos-arm64-DeckloudNotes.dmg"
  name "Deckloud Notes"
  desc "Offline-first Markdown notes for Nextcloud Notes"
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
