# dotfiles

> miv403's configuration files

## current usage

i don't use the all tools in this repo. the list describes which part that i am using currently.
i mostly use simple scripts with fuzzel.

![screenshot](.img/screenshot-00.png)

### desktop

- niri
- waybar
  - calendar at-a-glance
  - detailed temperature and fan info
  - weather with wttr.in
  - custom cava module
- mako
  - volume/brightness indicator (`volumeosd` && `brightnessosd`)
- fuzzel
  - org agenda quick note capture (as `fuzzel-capture`)
  - clipboard manager (uses `cliphist`)
- `niri-ocr`: uses tesseract for turkish&english image-to-text extraction
- [selectra](https://github.com/miv403/selectra): tureng dictionary lookup with notification
- [rofi-tdk.sh](https://github.com/metwse/rofi-tdk.sh): tdk türkçe sözlük for rofi
- [project manager](https://github.com/miv403/project-manager): project switcher/manager with fuzzel.
- wlsunset: blue light filter

#### quick launchers

- agenda: launches org-mode agenda view
- calendar: launches `ikhal`
- finder: search `$HOME` with fd, uses fuzzel to enumerate results
- library: *finder* but looks in `$LIBRARY_DIR`
- seeker: enumerates opened niri windows via fuzzel and seeks to selected one.
- ampul: control tuya smart bulb with fuzzel. includes simple substitution script for key and id
- power: power commands with fuzzel
- mirror screen: mirrors focused screen using wl-mirror.

### terminal

- alacritty
- tmux
  - scratchpad: constant tmux session to execute commands.
    constant on session but ephemeral on screen
- nvim
- `monitor-brightness()` in `.bashrc`: function to set external monitor brightness with ddcutil.

### calendar/agenda

- doom: org agenda
- khal: local calendar
- vdirsyncer: google calendar sync
  - wrapper: `envsubst` to take secrets using gnome-keyring

## etc

```bash
systemctl --user add-wants niri.service mako.service
```
