cask "deckloud-calendar" do
  version "0.3.2"
  sha256 "b697c0afc10375ecb863ad4e49eb83dda82769d076a924ebe9c1aabae0132b63"

  url "https://github.com/hweihwang/deckloud-calendar-releases/releases/download/v#{version}/macos-arm64-DeckloudCalendar.dmg"
  name "Deckloud Calendar"
  desc "Nextcloud and CalDAV calendars, tasks, and dated Deck cards, works offline"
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
