# CLAUDE.md

Personal macOS bootstrap, served by GitHub Pages at **https://stasian.github.io/brew**.
`curl -fsSL https://stasian.github.io/brew | sh` must always work — treat that as the contract.

## Files

- **`brew.sh`** — the installer. Bash (not POSIX sh): sectioned package lists in the
  `SEC_*` parallel arrays, taps in `TAPS`, App Store apps in `MAS_APPS` (`id:Name`).
  Shows an interactive section menu read from `/dev/tty` (works when piped);
  `BREW_SECTIONS` / `BREW_NO_UPDATE` env vars override. Idempotent — skips
  anything already installed.
- **`index.html`** — HTML/shell **polyglot**. Lines 1–4 are a shell bootstrap inside
  an HTML comment (`<!-- … -->`) that `exec`s `brew.sh`; everything after is the
  catalog page (sections, package cards with links, install guide, dark/light
  theme toggle — dark is default). **Never remove or reorder those first 4 lines.**

## Updating the package lists

1. Get the real state of the machine:
   ```bash
   brew tap                          # taps
   brew list --installed-on-request  # formulae (explicit installs only)
   brew list --cask                  # casks
   mas list                          # App Store apps
   ```
2. Edit the matching section in **both** `brew.sh` (`SEC_FORMULAE` / `SEC_CASKS` /
   `MAS_APPS`) and `index.html` (the `.pkg` card in the same section, with a
   description from `brew desc <formula>` / `brew desc --cask <cask>`).
3. Keep the numbers in sync in `index.html`: the hero `.stats` chips and each
   section's `<span class="cnt">N pkgs</span>`.
4. Package links: core formulae → `https://formulae.brew.sh/formula/<name>`,
   casks → `https://formulae.brew.sh/cask/<name>`, tap packages → the tap's
   GitHub repo, App Store apps → `https://apps.apple.com/app/id<ID>`.

## Verifying before publish

```bash
bash -n brew.sh && shellcheck -S warning brew.sh
# polyglot: must print the bootstrap lines then POLYGLOT-OK, never HTML errors
sed 's|^exec /bin/bash.*|exec /bin/echo POLYGLOT-OK|' index.html | sh
# safe end-to-end run (everything already installed → skips only)
BREW_SECTIONS=6 BREW_NO_UPDATE=1 bash brew.sh
```

## Publishing

Push to `master` — GitHub Pages deploys it (takes ~1 min):

```bash
git push origin master
curl -fsSL https://stasian.github.io/brew/brew.sh | head -3   # installer updated?
curl -fsSL https://stasian.github.io/brew | head -5           # polyglot intact?
```
