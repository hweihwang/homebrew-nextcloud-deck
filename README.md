# Homebrew tap for Deckloud apps

Deckloud and Deckloud Notes work with Nextcloud; Deckloud Calendar works with Google Calendar, Nextcloud, and other CalDAV servers. Install all three on your Mac with Homebrew:

| App | What it is | Install command | Website |
| --- | --- | --- | --- |
| **Deckloud** | Nextcloud Deck kanban boards | `brew install --cask hweihwang/nextcloud-deck/deck-desktop` | [deckloud.com](https://deckloud.com) |
| **Deckloud Calendar** | Desktop app for Google Calendar, Nextcloud, and CalDAV | `brew install --cask hweihwang/nextcloud-deck/deckloud-calendar` | [deckloud.com/calendar/](https://deckloud.com/calendar/) |
| **Deckloud Notes** | Offline-first Nextcloud Notes (Markdown) | `brew install --cask hweihwang/nextcloud-deck/deckloud-notes` | [deckloud.com/notes/](https://deckloud.com/notes/) |

Or tap once and install any app by name:

```sh
brew tap hweihwang/nextcloud-deck
brew install --cask deck-desktop
brew install --cask deckloud-calendar
brew install --cask deckloud-notes
```

## Requirements and updates

- All three apps require **macOS 14 or later on Apple Silicon** (Intel Macs are not supported).
- Every app is signed and notarized by Apple and updates itself automatically, so you do not need to run `brew upgrade` for them.
- All three connect directly to your own Nextcloud server, and Deckloud Calendar connects directly to Google Calendar and other CalDAV servers, with no Deckloud relay in between.

## Uninstall

```sh
brew uninstall --cask deck-desktop
brew uninstall --cask deckloud-calendar
brew uninstall --cask deckloud-notes
```

Add `--zap` to also remove local app data on this Mac. Your boards, calendars, tasks, and notes stay on your server.

*Note: The older `nextcloud-deck` cask is deprecated and replaced by `deck-desktop`.*

## Other platforms and support

- **Deckloud (Deck):** [iPhone, iPad, Android, Windows, Linux & issues](https://github.com/hweihwang/nextcloud-deck-desktop-releases)
- **Deckloud Calendar:** [Windows, Linux (Flatpak & installers) & issues](https://github.com/hweihwang/deckloud-calendar-releases)
- **Deckloud Notes:** [Mac DMG & issues](https://github.com/hweihwang/deckloud-notes-releases)

Deckloud is an independent personal project by Hoang Pham and is not affiliated with Google or Nextcloud GmbH.
