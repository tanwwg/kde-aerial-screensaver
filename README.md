# Aerial screensaver for KDE Plasma

Play Apple's Aerial videos fullscreen when your KDE Plasma session is idle. The
screensaver runs in userspace from a folder in your home directory, which makes
it suitable for immutable systems such as Bazzite. KDE Plasma handles screen
locking separately.

## 1. Install dependencies

### Ubuntu

```sh
sudo apt update
sudo apt install jq curl wget mpv
```

### Fedora

```sh
sudo dnf install jq curl wget mpv
```

### Bazzite (Homebrew)

```sh
brew install jq curl wget mpv
```

Run the Homebrew command in a host terminal. Make sure the KDE desktop
session's `PATH` includes Homebrew's bin directory so Plasma can find `mpv`
when it launches the script. See the [Bazzite Homebrew guide](https://docs.bazzite.gg/Installing_and_Managing_Software/Homebrew/).

## 2. Download the videos

From the repository directory, run:

```sh
./download.sh 1080-SDR
```

Choose one of `1080-SDR`, `1080-HDR`, `4K-SDR`, or `4K-HDR`. The script
saves the videos to `movs/` alongside the scripts. Run `./screensaver.sh` from
the same directory to preview fullscreen playback. Press a key or click to exit.

## 3. Start playback when Plasma is idle

1. Open **System Settings** and search for **Power Management** or **Energy Saving**.
2. Under **Run Script**, choose the option to run after a period of inactivity.
   Select the full path to `screensaver.sh` in your checkout and set the idle
   delay.
3. Apply the settings for each power state where you want the screensaver to
   run. Set the script's delay shorter than the screen lock, display-off, and
   suspend delays if you want playback to appear first.

See the [KDE Power Management handbook](https://docs.kde.org/stable_kf6/en/powerdevil/kcontrol/powerdevil/) for details.
