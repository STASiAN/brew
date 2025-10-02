#!/bin/bash
if [ ! -f /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
fi

echo BREW: iNSTALL F0RMULAs
brew install ansible argo argocd asciinema awscli bash bat binwalk btop butane checkov cilium-cli clusterawsadm clusterctl coreutils cowsay curl delve diffutils direnv dive expect findutils flux fping fzf gawk gh git git-flow glide gnu-sed gnu-tar gnupg go hashcat helm helmfile httpie httpstat hubble ipcalc iperf jp2a jq jsonnet k9s kind kops krew krr ksd kubecolor kubectl kubectx kubernetes-cli kubespy kubie kyverno logcli lolcat lsd mas midnight-commander mtr mysql-client ncdu neofetch nmap ollama p7zip packer pidof ponysay popeye powerline-go pre-commit pv pwgen qemu qrencode radare2 rclone rust shellcheck skopeo socat stern telnet terraform terraform-ls tflint thanos tig tmux tree unbound vault velero virtualenv watch wget wireguard-go wireguard-tools xz yara yq yt-dlp

echo BREW: iNSTALL CASKs
brew install --cask chatgpt docker-desktop font-hack-nerd-font font-meslo-lg-nerd-font google-chrome ollama-app pgadmin4 slack telegram tor-browser transmission visual-studio-code vlc wireshark wireshark-app

echo MAS: iNSTALL APPs
mas install 409183694 409201541 409203825 425264550 497799835 549083868 937984704 1153157709 1295203466 1440147259 1451685025
