# Bkey

Vietnamese input method (Telex in, Unicode out) for Windows, written in Blood. UI text and README are Vietnamese; code comments, this file and commit messages are English.

Needs [Blood](https://github.com/anomalyco/blood) 0.0.29, Clang 16+ with `lld-link`, and Visual Studio Build Tools. Blood is pre-alpha: when changing its version, change `.github/workflows/build.yml` too.

```powershell
blood check                             # quick check
blood test --engine native --release    # tests
.\build.ps1                             # both, then exe, portable zip and installer in build\
```

```
package.blood      name, version, icon, every Win32 function called
assets/            exe icon; bkey-small.svg is for 48 px and below; after editing an SVG, export bkey.ico and installer/logo.png again
installer/         Inno Setup
src/
  main.blood       startup, shared state, foreground window changes
  input/
    telex.blood      word from the keys typed
    hotkey.blood     toggle and restore hotkeys
    engine.blood     pass a key, replace it with text, or toggle
    keyboard.blood   keyboard hook, sending text
  data/
    lists.blood      parses macros and exclusions
    settings.blood   options, reading and saving files
  sys/
    win32.blood      Win32 declarations
    registry.blood   registry reads, game list
    process.blood    exe of a window
    autostart.blood  running as admin, starting with Windows
  ui/
    panel.blood      settings window
    popup.blood      tray menu, message boxes
    paint.blood      colors, drawing
    tray.blood       tray icon, sounds
    icon.blood       draws the V and E letters
```

- Tests of `x.blood` are in `x_tests.blood` beside it. Every file shares `namespace bkey`.
- A new Win32 function goes in both `win32.blood` and `package.blood`.
- To keep keys from sticking in games, `input/engine.blood` must never block a key release, replace a held key, or hold back a real key to replay it. `input/engine_tests.blood` checks this.
- Bkey restarts itself as admin. Windows drops messages from normal apps unless `main.blood` allows them.
- Starting with Windows is a scheduled task, or the Run key without admin rights.

## User data

In `%APPDATA%\gotiengviet`, read again on every foreground change. Options are in `HKCU\Software\gotiengviet`.

- `macro.txt`: lines like `vn - Việt Nam`. Keys are letters only, `⏎` is a line break. Variables like `%dd/MM%` are not expanded.
- `exclude.txt`: one exe per line. Lines with `| title` are ignored.
- `typed_games.txt`: games where typing stays on. Other games Windows recognizes turn it off.
- The settings window hides `#` lines and unreadable macros, but keeps them when saving.

## Release

1. Change `version` in `package.blood` and `.github/release-notes.md` (Vietnamese).
2. Commit, push, wait for GitHub Actions.
3. `git tag -f latest`, then `git push -f origin latest`. There is one tag and one release, replaced each time. A `-` in `version` marks a prerelease.

The exe needs `vcruntime140.dll`, so the installer and the zip include it.
