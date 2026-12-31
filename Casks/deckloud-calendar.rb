cask "deckloud-calendar" do
  version "0.5.2"
  sha256 "205c5dc4146ecff3bd3b84483fdc58aee6d1d0878be748d9b8eb3f5e97dbe9ee"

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
