# MagShot

A lightweight wrapper around **KDE Spectacle** for Wayland.

MagShot solves a common issue where web applications (like Gemini, Slack, GitHub, or some CRMs) fail to handle raw image data pasted from the clipboard. Instead of raw data, MagShot saves the screenshot to `/tmp/magshot` and copies the **file URI** to the clipboard.

This makes the browser treat the paste action as a "file upload" with a proper filename (e.g., `Screenshot_2025-01-13_12-00-00.png`), ensuring compatibility and correct file naming.

## Features

* **Region Capture:** Select an area to screenshot immediately.
* **Smart Clipboard:** Copies the file path (`file:///tmp/magshot/...`), not just the pixels.
* **Timestamped Files:** Automatically names files to avoid conflicts.
* **Temp Storage:** Keeps your main folders clean by saving to `/tmp/magshot` (wiped on reboot).
* **Esc-safe:** Cancelling the selection leaves the clipboard untouched.

## Requirements

* Linux (Wayland)
* `spectacle` (KDE Screenshot tool)
* `wl-clipboard` (Command-line copy/paste utilities)

## Installation

### Option 1: Universal (Bash Script)

1.  Download `magshot.sh` from this repository.
2.  Make it executable and move it to your path:

    chmod +x magshot.sh
    sudo mv magshot.sh /usr/local/bin/magshot

### Option 2: Nix Flake

Add the input to your `flake.nix`:

    inputs.magshot = {
      url = "github:OleksandrCEO/MagShot";
      inputs.nixpkgs.follows = "nixpkgs";
    };

Then install the package:

    environment.systemPackages = [ magshot.packages.${system}.default ];

Or try it without installing:

    nix run github:OleksandrCEO/MagShot

## Usage

Run the command from your terminal or bind it to a hotkey (e.g., `PrintScreen`):

    magshot

**Workflow:**
1.  The cursor changes to a crosshair.
2.  Select the region you want to capture.
3.  The screenshot is saved to `/tmp/magshot`.
4.  Paste it anywhere (Ctrl+V) — it will be pasted as a correctly named file.

## License

MIT