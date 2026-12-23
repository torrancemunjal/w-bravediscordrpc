My discord id is torrancebhaiiii you can contact me if you want to provide feedback or are facing any issue, I am open to feedback. This project is completely vibecoded and i made it for fun.

# Brave Discord Presence

Show what you're browsing in Brave as Discord Rich Presence, with the site's name and icon.
A Manifest V3 extension talks to a small Node.js companion on your own PC.

## Features

- Follows only the tab you're viewing, never a background tab playing audio
- Instant updates on tab switches, within Discord's limit of about 5 per 20 seconds
- Editable Browsing, Website and AFK cards, with live preview and image options
- Elapsed timer for the whole session or per site
- Privacy controls: blocklist, allowlist, private windows and title visibility
- Light, Dark and Auto themes, plus the Legacy settings layout
- Runs hidden in the background and reconnects when Discord restarts

## Requirements

- Windows, Brave and the Discord **desktop** app
- Internet access for the first install

The installer downloads a portable Node.js if you don't have version 20 or newer.

## Install

1. Extract the zip to a folder you'll keep.
2. Double-click `install.bat`. It installs dependencies, adds the companion to startup and starts it.
3. Open `brave://extensions` and turn on **Developer mode**.
4. Click **Load unpacked** and choose the `extension` folder (the installer copies its path).

## Update

1. Copy the new files over the old ones, keeping `companion\config.json`.
2. Run `install.bat` again.
3. Click the reload icon on the extension in `brave://extensions`.

## Using it

| Action | How |
| --- | --- |
| Pause or resume sharing | `Alt+Shift+P` |
| Pause for one hour | `Alt+Shift+H` |
| Start the companion | `companion\start.portable.bat` |
| Stop the companion | `companion\stop.portable.bat` |

The toolbar badge shows **OFF** when sharing is off and **1H** during a one-hour pause.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| Companion offline | Run `start.portable.bat`, then check `companion\companion.log`. |
| Waiting for Discord | Open the Discord desktop app and allow activity sharing in its settings. |
| Pairing mismatch | Remove the `token` line (and the comma before it) from `companion\config.json`, then restart. |
| Port already in use | Set the same new port in `config.json` and in Settings, then restart. |

## Uninstall

1. Run `companion\stop.portable.bat`.
2. Press `Win+R`, enter `shell:startup` and delete **Brave Discord Presence**.
3. Remove the extension in Brave, then delete the folder.

## Privacy

The companion listens only on `127.0.0.1` (port `45721` by default) and accepts updates from the paired extension.
Anyone who can see your Discord status can see what you share. Image links are fetched from the internet.

## Licence

See [LICENSE](LICENSE).
