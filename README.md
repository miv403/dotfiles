# dotfiles

> miv403's configuration files

## current usage

![screenshot](.img/screenshot-00.png)

### desktop

- niri
- waybar
  - calendar at-a-glance
  - clipboard
  - detailed temperature and fan info
  - weather with wttr.in
- mako
  - volume/brightness indicator (`volumeosd` && `brightnessosd`)
- fuzzel
- org agenda quick note capture (as `fuzzel-capture`)
- clipboard manager (uses `cliphist`)
- `niri-ocr`: uses tesseract for turkish&english image-to-text extraction
- [selectra](https://github.com/miv403/selectra): tureng dictionary lookup with notification
- [rofi-tdk.sh](https://github.com/metwse/rofi-tdk.sh): tdk sözlük for rofi
- [project manager](https://github.com/miv403/project-manager): project switcher/manager with fuzzel.
- wlsunset: blue light filter

#### quick launchers

- agenda: launches org-mode agenda view
- calendar: launches `ikhal`
- finder: search `$HOME` with fd, uses fuzzel to enumerate results
- library: *finder* but looks in `$LIBRARY_DIR`
- seeker: enumerates opened niri windows via fuzzel and seeks to selected one.

### terminal

- alacritty
- tmux
  - scratchpad
- nvim
- `monitor-brightness()` in `.bashrc`: function to set external monitor brightness with ddcutil.

### calendar/agenda

- doom: org agenda
- khal: calendar
- vdirsyncer: google calendar sync

## etc

```bash
systemctl --user add-wants niri.service mako.service
```
