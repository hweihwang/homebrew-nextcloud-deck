cask "deckloud-notes" do
  version "0.1.2"
  sha256 "0116d45370581e57a3a9fbc2273a8941e930daca42121e074b0b07791e4c31b8"

  url "https://github.com/hweihwang/deckloud-notes-releases/releases/download/v#{version}/macos-arm64-DeckloudNotes.dmg"
  name "Deckloud Notes"
  desc "Offline-first Markdown notes for Nextcloud Notes"
  homepage "https://deckloud.com/notes/"

  auto_updates true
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
