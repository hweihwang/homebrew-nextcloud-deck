cask "deckloud-calendar" do
  version "0.5.3"
  sha256 "5fcedc3e1435f22548a4b40617a8f2d6c7cb830836efe38c57d578a64c9cbd63"

  url "https://github.com/hweihwang/deckloud-calendar-releases/releases/download/v#{version}/macos-arm64-DeckloudCalendar.dmg"
  name "Deckloud Calendar"
  desc "Desktop app for Google Calendar, Nextcloud, and CalDAV that works offline"
  homepage "https://deckloud.com/calendar/"

  depends_on arch: :arm64
  depends_on :macos

  app "Deckloud Calendar.app"

  uninstall quit: "com.deckloud.calendar"

  zap trash: [
    "~/Library/Application Support/Deckloud Calendar",
    "~/Library/Application Support/com.deckloud.calendar",
    "~/Library/Caches/com.deckloud.calendar",
    "~/Library/HTTPStorages/com.deckloud.calendar",
    "~/Library/Preferences/com.deckloud.calendar.notifications.plist",
    "~/Library/Preferences/com.deckloud.calendar.plist",
    "~/Library/Saved Application State/com.deckloud.calendar.savedState",
    "~/Library/WebKit/com.deckloud.calendar",
  ]
end
