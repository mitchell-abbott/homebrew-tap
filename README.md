# homebrew-tap

Homebrew formulae for Mitchell Abbott's CLI tools, including [Maldrek](https://github.com/mitchell-abbott/maldrek) (formerly `stewardkit`).

## Install

Install directly:

```bash
brew install mitchell-abbott/tap/maldrek
```

Or tap first, then install:

```bash
brew tap mitchell-abbott/tap
brew install maldrek
```

## Upgrade

```bash
brew upgrade maldrek
```

Existing `stewardkit` Homebrew installs automatically migrate to `maldrek` on `brew upgrade` via `formula_renames.json`, and a temporary `stewardkit -> maldrek` symlink preserves existing scripts and hook commands during the transition.

## Uninstall

```bash
brew uninstall maldrek
```

## Documentation

See the [Maldrek repository](https://github.com/mitchell-abbott/maldrek) for usage, configuration, and release notes.
