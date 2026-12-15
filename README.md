# Recenter Spotlight

A one-key fix for the macOS 27 Spotlight window that keeps opening in random places.

Since macOS 27, Spotlight remembers where its window was last placed. If the position gets saved somewhere odd, Spotlight keeps showing up there. This shortcut clears the saved position, restarts Spotlight and tells you whether it worked, all from a keyboard shortcut.

![Spotlight centered again after running the shortcut](assets/spotlight-centered.jpg)

## Features

- Resets Spotlight to its default centered position
- Runs from a keyboard shortcut you choose
- Shows a notification when it's done, or the actual error if something went wrong
- Confirms the reset really happened before reporting success

## Requirements

- macOS 27 (tested on macOS 27.3, build 26C62)
- The Shortcuts app (built in)

## Install

### Option A: Shortcut file (easiest)

1. [Download `Recenter Spotlight.shortcut`](https://github.com/vdpenaranda/recenter-spotlight/raw/main/shortcut/Recenter%20Spotlight.shortcut).
2. Double-click it and choose **Add Shortcut**.
3. Follow the [one-time setup](#one-time-setup) below.

### Option B: Build it yourself

1. Open **Shortcuts** and click **+** to create a new shortcut.
2. Name it **Recenter Spotlight**.
3. Add a **Run Shell Script** action.
4. Paste in the contents of [`scripts/recenter-spotlight.sh`](scripts/recenter-spotlight.sh).
5. Follow the [one-time setup](#one-time-setup) below.

### Option C: Terminal only

```bash
curl -O https://raw.githubusercontent.com/vdpenaranda/recenter-spotlight/main/scripts/recenter-spotlight.sh
chmod +x recenter-spotlight.sh
./recenter-spotlight.sh
```

## One-time setup

1. **Allow scripts:** in Shortcuts, go to **Settings › Advanced** and turn on **Allow Running Scripts**.
2. **Add a keyboard shortcut:** open the shortcut, click the **ⓘ** (Shortcut Details) button and choose **Add Keyboard Shortcut**. Pick a combo that isn't already in use, such as ⌃⌥⌘S.
3. **Allow notifications:** the notifications come from Script Editor. Go to **System Settings › Notifications › Script Editor** and turn on **Allow notifications**. macOS may also ask the first time the shortcut runs.

## How it works

Spotlight in macOS 27 runs as an app called **Siri AI** (bundle ID `com.apple.campo`). It stores its window position in three preferences:

| Key | What it stores |
| --- | --- |
| `userHasMovedWindow` | Whether you've moved the window |
| `lastWindowPosition` | Where the window was last placed |
| `lastVisibleScreenRect` | The screen size at that time |

The script:

1. Deletes those three preferences
2. Quits the app and waits until it has fully closed
3. Deletes the preferences again, in case the app saved them while quitting
4. Checks that the saved position is really gone
5. Relaunches the app and shows a notification

## Troubleshooting

**No notification appears.** Check that notifications are allowed for Script Editor (see [one-time setup](#one-time-setup)).

**"Running scripts is not allowed."** Turn on **Allow Running Scripts** in Shortcuts › Settings › Advanced.

**It says success, but Spotlight is still off-center.** A macOS update may have renamed the app. Open Activity Monitor, find the process behind Spotlight and change the `APP=` line at the top of the script to match.

## Credits

The fix comes from [u/No-Rice-7478 on r/MacOS](https://www.reddit.com/r/MacOS/comments/1wyitj5/comment/19rrrdqbpuayr/). This project wraps their commands in a shortcut and adds safety checks and notifications.

## Disclaimer

This project is not affiliated with or endorsed by Apple Inc. macOS, Spotlight and Siri are trademarks of Apple Inc. The script only changes Spotlight's own window-position preferences. Use it at your own risk.

## License

[MIT](LICENSE) © 2026 Vincent Dave Peñaranda
