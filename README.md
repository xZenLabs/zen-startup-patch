# Zen Startup Patch

A KOReader userpatch that skips the first-run dialogs, so a fresh install opens straight into KOReader:

- the quickstart guide
- the color rendering popup (color-screen devices only)

Each setting is only filled in when it is missing, so choices you have already made are left alone.

## Install

1. Download [`2-zen-ui-suppress-startup-alerts.lua`](https://github.com/xZenLabs/zen-startup-patch/releases/latest/download/2-zen-ui-suppress-startup-alerts.lua) from the latest release.
2. Copy it to `koreader/patches/` on your device. Create the `patches` folder if it does not exist.
3. Restart KOReader.

Keep the filename as it is. The leading `2-` tells KOReader when to run the patch: after settings are loaded, but before the dialogs are shown.

## Uninstall

Delete the file from `koreader/patches/` and restart KOReader.

## License

[AGPL-3.0](LICENSE)
