# Homebrew tap

| App | What it is | Install |
| --- | --- | --- |
| [Pixlok](https://github.com/SriharshaShesham/Pixlok) | A fast, native image viewer for macOS | `brew install --cask SriharshaShesham/tap/pixlok` |
| [McAnLink](https://github.com/SriharshaShesham/McAnLink) | Links an Android phone to the Mac: notifications, messages, calls, photos, files and the phone screen | `brew install --cask SriharshaShesham/tap/mcanlink` |

Both apps are free and not notarized by Apple. Each cask removes the macOS quarantine flag
after installing, so the app opens without the "could not verify" prompt.

## McAnLink

```sh
brew install --cask SriharshaShesham/tap/mcanlink
```

The first McAnLink release is on its way; until it is published this cask has nothing to install.

McAnLink updates itself, so `brew upgrade` leaves it alone unless you add `--greedy`. The
phone side is an APK on the [release page](https://github.com/SriharshaShesham/McAnLink/releases/latest).
For the phone screen without prompts, apps and the camera, also install `scrcpy` and
`android-platform-tools`.

## Pixlok

```sh
brew install --cask SriharshaShesham/tap/pixlok
```

Or tap first, then install:

```sh
brew tap SriharshaShesham/tap
brew install --cask pixlok
```

Pixlok is free and not notarized by Apple. The cask removes the macOS quarantine flag after
installing, so the app opens without the "could not verify" prompt.

Pixlok was previously called Picsl. If you have `picsl` installed, switch over once with:

```sh
brew update
brew upgrade --cask SriharshaShesham/tap/pixlok
```

Homebrew only loads apps from third-party taps that you have named in full, so the plain
`brew upgrade` can't do this step on its own. After the switch, it works as usual.

## Update

```sh
brew upgrade --cask pixlok
```

## Uninstall

```sh
brew uninstall --cask pixlok
# also remove settings and caches:
brew uninstall --zap --cask pixlok
```

## Requirements

macOS 14 Sonoma or later, on Apple silicon or Intel.
