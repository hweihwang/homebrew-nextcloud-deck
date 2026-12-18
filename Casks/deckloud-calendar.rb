cask "deckloud-calendar" do
  version "0.2.0"
  sha256 "e255b2f2e3c961f40b6efc1658ce13f4f64141d86231049ce1c4852c258e0372"

  url "https://github.com/hweihwang/deckloud-calendar-releases/releases/download/v#{version}/macos-arm64-DeckloudCalendar.dmg"
  name "Deckloud Calendar"
  desc "Calendar and tasks for Nextcloud and CalDAV"
  homepage "https://deckloud.com/calendar/"

  auto_updates true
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
