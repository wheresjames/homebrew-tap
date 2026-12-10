# wheresjames/tap

Homebrew formulae by wheresjames.

## wjtest

[wjtest](https://github.com/wheresjames/wjtest) runs your software on fresh Linux, Windows and
macOS containers and VMs. On a Mac with Apple silicon:

```sh
brew install wheresjames/tap/wjtest
wjtest doctor
```

The formula brings QEMU, swtpm, xorriso and Homebrew's rsync. The rest is optional:

```sh
wjtest service install          # wjtestd at login
wjtest doctor install docker    # containers: Colima and Docker
xcode-select --install          # macOS VMs: the Command Line Tools
wjtest tray install --qt        # the menu-bar tray, with PySide6
```

### Upgrading

```sh
brew upgrade wjtest
wjtest service install          # restarts wjtestd on the new version
```

The launchd agents wjtest writes point to `$(brew --prefix)/opt/wjtest`, so they keep working
after an upgrade. PySide6, when `wjtest tray install --qt` put it there, is installed again.

### Uninstalling

```sh
wjtest service uninstall
wjtest tray uninstall             # then quit the tray: its menu, Quit tray
brew uninstall wjtest
```

wjtest's data (`~/.local/share/wjtest`) and settings (`~/.config/wjtest`) stay, and so does
`$(brew --prefix)/var/wjtest` (whether to put PySide6 back on a reinstall); remove them
yourself if you want them gone.

## License

MIT, as wjtest.
