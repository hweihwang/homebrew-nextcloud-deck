cask "deckloud-notes" do
  version "0.0.2"
  sha256 "408564bf36ac351a57a10059e324179d6a816070bd5df07ca5c5e4c5e3e3909f"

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
