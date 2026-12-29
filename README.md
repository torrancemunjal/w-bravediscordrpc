My discord id is torrancebhaiiii you can contact me if you want to provide feedback or are facing any issue, I am open to feedback. This project is completely vibecoded and i made it for fun.

# Brave Discord Presence

Show your current browsing activity in Discord using Rich Presence, complete with website names, icons and customizable activity cards.

Built for Brave Browser with a lightweight Node.js companion.

## Features

- Live browsing activity tracking.
- Automatically follows your active tab.
- Customizable Browsing, Website and AFK cards.
- Live activity previews and image customization.
- Session and per-website elapsed timers.
- Privacy controls, including blocklists and allowlists.
- Automatic AFK and idle detection.
- Light, Dark and Auto themes.
- Google profile picture integration.
- Undo and Redo for settings changes.
- Automatic Discord reconnection.
- Runs quietly in the background.

## Requirements

- Windows
- Brave Browser
- Discord Desktop
- Internet connection for initial installation

The installer automatically downloads portable Node.js if Node.js 20 or newer isn't installed.

## Installation

1. Extract the ZIP into a permanent folder.
2. Run `install.bat`.
3. Open `brave://extensions`.
4. Enable **Developer mode**.
5. Select **Load unpacked** and choose the `extension` folder.

The companion will be installed and configured automatically.

## Controls

| Action | Shortcut |
|---|---|
| Pause / Resume | `Alt + Shift + P` |
| Pause for 1 hour | `Alt + Shift + H` |
| Undo settings | `Ctrl + Z` |
| Redo settings | `Ctrl + Y` |

You can also start or stop the companion using:

- `companion/start.portable.bat`
- `companion/stop.portable.bat`

## Updating

1. Replace the old files with the new version.
2. Keep your existing `companion/config.json`.
3. Run `install.bat` again.
4. Reload the extension from `brave://extensions`.

## Troubleshooting

- **Companion offline:** Start the companion and check `companion/companion.log`.
- **Discord not connecting:** Open Discord Desktop and enable activity sharing.
- **Pairing issues:** Reset pairing using the provided reset script.
- **Port conflicts:** Check that the companion and extension use the same port.

## Privacy

The companion communicates locally through `127.0.0.1` and accepts updates from the paired extension.

Your browsing activity is shared through your Discord status, so anyone who can view your activity may see the information you choose to share.

## License

See [LICENSE](LICENSE).

---

**Brave Discord Presence | Shirance Team**
