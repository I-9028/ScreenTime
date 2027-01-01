# ScreenTime

A KDE Plasma 6 panel widget that tracks how long you spend in each application today and shows a per-app breakdown, with optional daily history files.

## Screenshots

![Screen Time in a vertical panel, showing 3h 21m of total time](docs/images/widget.png)

*Compact view: total active time for today, shown in the panel.*

![Expanded popup listing apps with percentages and usage bars](docs/images/expanded.png)

*Expanded view: per-app time with usage bars. Click a browser to see time per page title. Lists the top 10 pages per browser by default (configurable).*

![Settings page with display, history and browser options](docs/images/settings.png)

*Settings: right-click the widget → Configure Screen Time…*

## Features

- Total active time for the day shown in the panel
- Per-application breakdown with percentages and usage bars
- Browser windows can be expanded to show time per page title
- Steam games running under Proton, including non-Steam shortcuts, are
  recognised by name
- Pause and reset buttons
- Resets automatically at midnight
- (Optional) Readable JSON History file for each day, kept across days
- (Optional) Toggle between bold and normal panel text

## Requirements

- KDE Plasma 6 (Tested on Wayland)
- `kpackagetool6` (part of KDE Frameworks; some distributions package it separately)

## Installation
### From KDE Store
Right Click Taskbar -> **Add or Manage Widgets...** -> **Get New**, search for **ScreenTime** in the KDE Store and choose install.

OR

Download the plasmoid file from [ScreenTime](https://store.kde.org/p/2382258/) and install it as per the 'Release Package' method below

### From Release Package
Simply run
```sh
kpackagetool6 --type Plasma/Applet --install screentime.plasmoid
```

### Source Build
Clone the repository, `cd` into it, and from the project directory:

```sh
kpackagetool6 --type Plasma/Applet --install .
```

### Add the Widget
Right-click the panel, choose **Add Widgets**, and search for "Screen Time". If it doesn't appear, restart the shell:

```sh
systemctl --user restart plasma-plasmashell
```

To change settings, right-click the widget in your panel and choose **Configure Screen Time…**.

As a sanity check once the widget has loaded, run
```sh
kpackagetool6 --type Plasma/Applet --list
```

And check if `io.github.i-9028.screentime` is listed there. The listed name should be the same as the `Id` entry listed in [metadata.json](metadata.json). 

## Update
From a release package:

```sh
kpackagetool6 --type Plasma/Applet --upgrade screentime.plasmoid
```

From a checkout of this repository,
```sh
kpackagetool6 --type Plasma/Applet --upgrade .
```

Then restart the shell so the new code is loaded:

```sh
systemctl --user restart plasma-plasmashell
```


## Uninstallation
To uninstall, remove the widget from your panel and check the name the applet has (with the sanity check above) and run,
```sh
kpackagetool6 --type Plasma/Applet --remove io.github.i-9028.screentime
```

The name after `--remove` should match the `Id` entry listed in [metadata.json](metadata.json).

Uninstalling does not remove your saved data, including the daily history files. To remove it too, run
```sh
rm -r $HOME/.local/share/screentime
```

## Limitations

- Time keeps counting while the screen is locked or you're away, as long as a window stays active
- Steam game names come from the install folder, not the store title
- The widget only shows the current day and resets at midnight. Past days are kept in the history files but aren't shown in the widget.
- Only browsers in the browser list (set in the settings) get a per-page breakdown.
- Reset clears today's data from both `today.dat` and today's history file, with no confirmation and no undo. Past days aren't affected.
- Use a single instance of the widget; two instances would overwrite each other's saved data.
- Only each browser's top pages are saved to disk, so after a restart any page outside that list starts again from zero.

## Frequently Asked Questions (FAQ)

### How do I change the settings?
Right-click the widget and choose **Configure Screen Time…**. The **General** page has:

| Setting | Default | |
|---|---|---|
| Show time in bold | On | Bold text for the time in the panel |
| Write daily history files | On | Writes the JSON files described below |
| History file name | YYYY-MM-DD.json | MM-DD-YYYY and DD-MM-YYYY are also available |
| Pages shown per browser | 10 | Pages listed under each browser in the popup |
| Pages saved per browser | 100 | The top pages by time that get written to disk. Max 200, since the saved data has to fit in a single shell argument (128 KiB) |
| Save every | 30 seconds | Also the most you can lose if Plasma crashes |
| Browsers | Firefox, Chromium, … | Comma-separated, matched against app names |

Changes apply when you press **Apply**, no restart needed.

### Where is my data stored?
No data leaves your machine, it resides locally in `$HOME/.local/share/screentime/today.dat`. The file is base64-encoded text and contains app names and, for browsers, **page titles, including those from private windows.** You can change the location by editing `dataFile` and `dataDir` in [contents/ui/main.qml](contents/ui/main.qml).

There is also a readable copy for each day in `$HOME/.local/share/screentime/history/YYYY-MM-DD.json`. These don't get cleared at midnight, a new file is started each day instead. Times are in seconds:

```json
{
  "date": "2027-01-01",
  "total": 3120,
  "apps": {
    "Firefox ESR": 1680,
    "Discord": 420
  },
  "tabs": {
    "Firefox ESR": {
      "WhatsApp": 840
    }
  }
}
```

**These are never deleted automatically, so page titles (including from private windows) stay until you remove them.** Reset clears today's file too (see [Limitations](#limitations)). You can turn them off in the settings.

For example, to see a day's apps:
```sh
jq .apps ~/.local/share/screentime/history/2027-01-01.json
```

## Planned
- Break reminder after a set time in one app ([#2](https://github.com/I-9028/ScreenTime/issues/2))
- Vertical alignment of panel text ([#3](https://github.com/I-9028/ScreenTime/issues/3))
- Add a toggle for Visual-only Reset, which clears what the widget shows without touching `today.dat` or the history file ([#1](https://github.com/I-9028/ScreenTime/issues/1)).
- Ask for confirmation before Reset
- Option to use UTC or system or custom timezone for daily resets ([#1](https://github.com/I-9028/ScreenTime/issues/1))
- Per-document time breakdown for Calibre’s E-book Viewer and Okular, using the same expandable row as browsers

## License
This project is licensed under the [MIT License](LICENSE).
