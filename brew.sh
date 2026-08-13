#!/bin/bash
#
# 🍺 stasian's macOS bootstrap — Homebrew taps, formulae, casks & App Store apps
#
# Usage:
#   curl -fsSL https://stasian.github.io/brew | sh              # interactive section menu
#   BREW_SECTIONS=all sh -c "$(curl -fsSL https://stasian.github.io/brew)"   # everything
#   BREW_SECTIONS="1 3 5" sh -c "$(curl -fsSL https://stasian.github.io/brew)" # preselect
#
# The menu reads from /dev/tty, so it stays interactive even when piped.
# Without a TTY (CI, headless) it installs everything.

set -o pipefail

BOLD=$'\033[1m'; DIM=$'\033[2m'; GRN=$'\033[32m'; YLW=$'\033[33m'; BLU=$'\033[34m'; RST=$'\033[0m'
step() { printf '\n%s==>%s %s%s%s\n' "${BLU}${BOLD}" "${RST}" "${BOLD}" "$*" "${RST}"; }
info() { printf '    %s\n' "$*"; }
ok()   { printf '    %s✓%s %s\n' "${GRN}" "${RST}" "$*"; }
warn() { printf '    %s!%s %s\n' "${YLW}" "${RST}" "$*"; }

# ---------------------------------------------------------------------------
# 📦 Sections — parallel arrays: icon / name / description / formulae / casks
# ---------------------------------------------------------------------------
SEC_ICON=(  "🧰" "🛠️ " "☸️ " "☁️ " "🌐" "🔐" "🤖" "🎬" "💬" "🏬" )
SEC_NAME=(  "Core CLI" "Dev & Build" "Kubernetes" "Cloud & IaC" "Network & VPN" "Security & RE" "AI tools" "Media & Fun" "Desktop apps" "App Store (mas)" )
SEC_DESC=(
  "GNU userland, shell QoL, terminal tools, nerd fonts"
  "compilers, languages, git tooling, IDE, containers"
  "cluster CLIs, GitOps, observability for k8s"
  "cloud CLIs, Terraform tooling, Vault, Prometheus stack"
  "diagnostics, HTTP tools, WireGuard, NetBird, Wireshark, Little Snitch"
  "reverse engineering, password recovery, Tor, Flipper Zero"
  "local LLMs, Claude, ChatGPT"
  "downloads, terminal eye-candy, DAWs, audio plugins, 3D, VLC"
  "browser, messengers, conferencing, office, remote desktop"
  "Mac App Store apps via mas"
)
SEC_FORMULAE=(
  "bash coreutils findutils diffutils gawk gnu-sed gnu-tar gnupg curl wget watch expect pv pwgen tmux fzf bat lsd btop ncdu midnight-commander direnv jq yq mas pidof powerline-go neofetch"
  "git git-flow gh glab tig go rust node python@3.12 uv virtualenv cmake ninja go-task delve pre-commit shellcheck graphviz glfw jsonnet mysql-client pgloader rtk"
  "helm helmfile k9s kind kops krew kubecolor kubeconform kubectx kubespy kubie kyverno flux argo argocd cilium-cli hubble stern popeye robusta-dev/krr/krr velero clusterawsadm ingress2gateway dive skopeo"
  "awscli hcloud ansible terraform-ls tflint checkov hashicorp/tap/vault butane acme.sh prometheus thanos logcli qemu"
  "nmap mtr fping iperf ipcalc socat telnet httpie httpstat rclone wireguard-tools wireguard-go netbirdio/tap/netbird"
  "hashcat radare2 binwalk yara tetra"
  "ollama"
  "yt-dlp ffmpegthumbnailer asciinema minidlna qrencode jp2a cowsay ponysay lolcat sl"
  ""
  ""
)
SEC_CASKS=(
  "font-hack-nerd-font font-meslo-lg-nerd-font rar"
  "visual-studio-code orbstack pgadmin4"
  ""
  "gcloud-cli"
  "netbird-ui wireshark-app little-snitch"
  "tor-browser qflipper"
  "claude-code claude chatgpt ollama-app"
  "vlc transmission background-music plugdata pluginval blender ableton-live-suite bitwig-studio bambu-studio sony-ps-remote-play steinberg-activation-manager steinberg-library-manager"
  "google-chrome slack telegram mattermost zoom anydesk libreoffice"
  ""
)

TAPS="go-task/tap hashicorp/tap netbirdio/tap robusta-dev/krr"

# 📀 Manual downloads — no cask / mas entry, install these DMGs yourself:
#   Cubase 15            → https://www.steinberg.net/cubase/ (via Steinberg Download Assistant)
#   UniFi OS Server      → https://ui.com/download/software/unifi-os-server
#   TASCAM ModelMixer    → https://tascam.com/us/product/model_12/download
#   Phase Manager (MWM)  → https://www.phasedj.com/configuration

# 🏬 Mac App Store apps — "id:Name"
MAS_APPS="
409183694:Keynote
409201541:Pages
409203825:Numbers
497799835:Xcode
408981434:iMovie
682658836:GarageBand
310633997:WhatsApp
302584613:Kindle
937984704:Amphetamine
425264550:Blackmagic-Disk-Speed-Test
549083868:Display-Menu
1153157709:Speedtest
1440147259:AdGuard-for-Safari
1451685025:WireGuard
1497506650:Yubico-Authenticator
1295203466:Windows-App
6504287215:Happ
"

N_FORMULAE=0; N_CASKS=0; N_MAS=0; N_SKIPPED=0

# ---------------------------------------------------------------------------
# 🍺 Homebrew bootstrap
# ---------------------------------------------------------------------------
ensure_brew() {
  step "🍺 Checking Homebrew"
  if ! command -v brew >/dev/null 2>&1; then
    if [ -x /opt/homebrew/bin/brew ]; then
      eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [ -x /usr/local/bin/brew ]; then
      eval "$(/usr/local/bin/brew shellenv)"
    else
      info "📥 Homebrew not found — installing…"
      NONINTERACTIVE=1 /bin/bash -c \
        "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" || exit 1
      if [ -x /opt/homebrew/bin/brew ]; then BREW=/opt/homebrew/bin/brew; else BREW=/usr/local/bin/brew; fi
      eval "$("$BREW" shellenv)"
      grep -q 'brew shellenv' ~/.zprofile 2>/dev/null || \
        echo "eval \"\$(${BREW} shellenv)\"" >> ~/.zprofile
    fi
  fi
  ok "$(brew --version | head -1) @ $(brew --prefix)"
}

# ---------------------------------------------------------------------------
# 🗂️  Menu
# ---------------------------------------------------------------------------
count_pkgs() { set -- $1 $2; echo $#; }

section_size() {
  if [ "${SEC_NAME[$1]}" = "App Store (mas)" ]; then
    count_pkgs "$MAS_APPS" ""
  else
    count_pkgs "${SEC_FORMULAE[$1]}" "${SEC_CASKS[$1]}"
  fi
}

show_menu() {
  step "🗂️  Available sections"
  local i
  for i in "${!SEC_NAME[@]}"; do
    printf '    %s%2d)%s %s %-16s %s— %s (%s pkgs)%s\n' \
      "${BOLD}" "$((i + 1))" "${RST}" "${SEC_ICON[$i]}" "${SEC_NAME[$i]}" \
      "${DIM}" "${SEC_DESC[$i]}" "$(section_size "$i")" "${RST}"
  done
  printf '    %s a)%s 🚀 Everything\n' "${BOLD}" "${RST}"
}

choose_sections() {
  local selection="${BREW_SECTIONS:-}"
  if [ -z "$selection" ]; then
    if [ -r /dev/tty ]; then
      show_menu
      printf '\n%s❓ Sections to install%s %s(numbers, e.g. "1 3 5", or "a" for all; Enter = all):%s ' \
        "${BOLD}" "${RST}" "${DIM}" "${RST}"
      read -r selection < /dev/tty
    else
      warn "🤖 No TTY detected — installing everything"
      selection=all
    fi
  fi
  [ -z "$selection" ] && selection=all

  CHOSEN=()
  local tok
  for tok in $(echo "$selection" | tr ',' ' '); do
    case "$tok" in
      a|A|all|ALL) CHOSEN=(); local i; for i in "${!SEC_NAME[@]}"; do CHOSEN+=("$i"); done; return ;;
      [0-9]|[0-9][0-9])
        if [ "$tok" -ge 1 ] && [ "$tok" -le "${#SEC_NAME[@]}" ]; then
          CHOSEN+=("$((tok - 1))")
        else
          warn "🚫 Ignoring out-of-range section: $tok"
        fi ;;
      *) warn "🚫 Ignoring invalid selection: $tok" ;;
    esac
  done
  [ "${#CHOSEN[@]}" -eq 0 ] && { warn "🤷 Nothing selected — exiting"; exit 0; }
}

# ---------------------------------------------------------------------------
# 📥 Installers (idempotent — already-installed packages are skipped)
# ---------------------------------------------------------------------------
install_formulae() {
  local missing=() f
  for f in $1; do
    case " $INSTALLED_FORMULAE " in
      *" ${f##*/} "*) N_SKIPPED=$((N_SKIPPED + 1)) ;;
      *) missing+=("$f") ;;
    esac
  done
  if [ "${#missing[@]}" -gt 0 ]; then
    info "🍶 Formulae: ${missing[*]}"
    brew install "${missing[@]}" && N_FORMULAE=$((N_FORMULAE + ${#missing[@]}))
  else
    ok "🍶 All formulae already installed 🎯"
  fi
}

install_casks() {
  local missing=() c
  for c in $1; do
    case " $INSTALLED_CASKS " in
      *" $c "*) N_SKIPPED=$((N_SKIPPED + 1)) ;;
      *) missing+=("$c") ;;
    esac
  done
  if [ "${#missing[@]}" -gt 0 ]; then
    info "📦  Casks: ${missing[*]}"
    brew install --cask "${missing[@]}" && N_CASKS=$((N_CASKS + ${#missing[@]}))
  else
    ok "📦 All casks already installed 🎯"
  fi
}

install_mas() {
  command -v mas >/dev/null 2>&1 || brew install mas
  if ! mas account >/dev/null 2>&1; then
    warn "🔑 mas can't verify App Store sign-in — installs may fail if you're signed out"
  fi
  local installed entry id name
  installed=" $(mas list 2>/dev/null | awk '{print $1}' | tr '\n' ' ') "
  for entry in $MAS_APPS; do
    id="${entry%%:*}"; name="${entry#*:}"
    case "$installed" in
      *" $id "*) N_SKIPPED=$((N_SKIPPED + 1)) ;;
      *)
        info "🏬 ${name//-/ } ($id)"
        mas install "$id" && N_MAS=$((N_MAS + 1)) || warn "❌ Failed: ${name//-/ }" ;;
    esac
  done
}

# ---------------------------------------------------------------------------
# 🚀 Main
# ---------------------------------------------------------------------------
main() {
  printf '%s🍺 stasian'\''s macOS bootstrap%s — %shttps://stasian.github.io/brew%s\n' \
    "${BOLD}" "${RST}" "${DIM}" "${RST}"

  ensure_brew
  choose_sections

  if [ -z "${BREW_NO_UPDATE:-}" ]; then
    step "🔄 brew update"
    brew update --quiet
  fi

  step "🔗 Tapping: $TAPS"
  local tap
  for tap in $TAPS; do brew tap "$tap"; done

  INSTALLED_FORMULAE="$(brew list --formula -1 2>/dev/null | tr '\n' ' ')"
  INSTALLED_CASKS="$(brew list --cask -1 2>/dev/null | tr '\n' ' ')"

  local i
  for i in "${CHOSEN[@]}"; do
    step "${SEC_ICON[$i]} ${SEC_NAME[$i]} — ${SEC_DESC[$i]}"
    [ -n "${SEC_FORMULAE[$i]}" ] && install_formulae "${SEC_FORMULAE[$i]}"
    [ -n "${SEC_CASKS[$i]}" ] && install_casks "${SEC_CASKS[$i]}"
    [ "${SEC_NAME[$i]}" = "App Store (mas)" ] && install_mas
  done

  step "🧹 brew cleanup"
  brew cleanup --quiet || true

  step "🎉 Done in ${SECONDS}s"
  ok "Installed: 🍶 ${N_FORMULAE} formulae · 📦 ${N_CASKS} casks · 🏬 ${N_MAS} App Store apps"
  ok "⏭️  Skipped (already present): ${N_SKIPPED}"
  info "${DIM}♻️  Re-run any time — it only installs what's missing.${RST}"
}

main "$@"
