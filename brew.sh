#!/bin/bash
if [ ! -f /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
fi

brew tap homebrew/cask-fonts

echo BREW: iNSTALL F0RMULAs
brew install ansible             # Automate deployment, configuration, and upgrading
brew install argo               # Get stuff done with container-native workflows for Kubernetes
brew install argocd             # GitOps Continuous Delivery for Kubernetes
brew install asciinema          # Record and share terminal sessions
brew install awscli             # Official Amazon AWS command-line interface
brew install bash               # Bourne-Again SHell, a UNIX command interpreter
brew install bat                # Clone of cat(1) with syntax highlighting and Git integration
brew install binwalk            # Searches a binary image for embedded files and executable code
brew install btop               # Resource monitor. C++ version and continuation of bashtop and bpytop
brew install butane             # Translates human-readable Butane Configs into machine-readable Ignition Configs
brew install checkov            # Prevent cloud misconfigurations during build-time for IaC tools
brew install cilium-cli         # CLI to install, manage & troubleshoot Kubernetes clusters running Cilium
brew install clusterawsadm      # Home for bootstrapping, AMI, EKS, and other helpers in Cluster API Provider AWS
brew install clusterctl         # Home for the Cluster Management API work, a subproject of sig-cluster-lifecycle
brew install coreutils          # GNU File, Shell, and Text utilities
brew install cowsay             # Apjanke's fork of the classic cowsay project
brew install curl               # Get a file from an HTTP, HTTPS or FTP server
brew install delve              # Debugger for the Go programming language
brew install dep                # Go dependency management tool
brew install diffutils          # File comparison utilities
brew install direnv             # Load/unload environment variables based on $PWD
brew install dive               # Tool for exploring each layer in a docker image
brew install expect             # Program that can automate interactive applications
brew install findutils          # Collection of GNU find, xargs, and locate
brew install flux               # Lightweight scripting language for querying databases
brew install fping              # Scriptable ping program for checking if multiple hosts are up
brew install fzf                # Command-line fuzzy finder written in Go
brew install gawk               # GNU awk utility
brew install gh                 # GitHub command-line tool
brew install git                # Distributed revision control system
brew install git-flow           # Extensions to follow Vincent Driessen's branching model
brew install glide              # Simplified Go project management, dependency management, and vendoring
brew install gnu-sed            # GNU implementation of the famous stream editor
brew install gnu-tar            # GNU version of the tar archiving utility
brew install gnupg              # GNU Pretty Good Privacy (PGP) package
brew install go                 # Open source programming language to build simple/reliable/efficient software
brew install hashcat            # World's fastest and most advanced password recovery utility
brew install helm               # Kubernetes package manager
brew install helmfile           # Deploy Kubernetes Helm Charts
brew install httpie             # User-friendly cURL replacement (command-line HTTP client)
brew install httpstat           # Curl statistics made simple
brew install httpstat           # Curl statistics made simple
brew install hubble             # Network, Service & Security Observability for Kubernetes using eBPF
brew install ipcalc             # Calculate various network masks, etc. from a given IP address
brew install iperf              # Tool to measure maximum TCP and UDP bandwidth
brew install jp2a               # Convert JPG images to ASCII
brew install jq                 # Lightweight and flexible command-line JSON processor
brew install jsonnet            # Domain specific configuration language for defining JSON data
brew install k9s                # Kubernetes CLI To Manage Your Clusters In Style!
brew install kind               # Run local Kubernetes cluster in Docker
brew install kops               # Production Grade K8s Installation, Upgrades, and Management
brew install krew               # Package manager for kubectl plugins
brew install krr                # Kubernetes Resource Recommender by Robusta
brew install ksd                # Tool to visualize kubernetes secrets in plain text
brew install kubecolor          # Colorize your kubectl output
brew install kubectl            # Kubernetes command-line interface
brew install kubectx            # Tool that can switch between kubectl contexts easily and create aliases
brew install kubernetes-cli     # Kubernetes command-line interface
brew install kubespy            # Tools for observing Kubernetes resources in realtime
brew install kubie              # Much more powerful alternative to kubectx and kubens
brew install kyverno            # Kubernetes Native Policy Management
brew install logcli             # Run LogQL queries against a Loki server
brew install lolcat             # Rainbows and unicorns in your console!
brew install lsd                # Clone of ls with colorful output, file type icons, and more
brew install mas                # Mac App Store command-line interface
brew install midnight-commander # Terminal-based visual file manager
brew install mtr                # 'traceroute' and 'ping' in a single tool
brew install mysql-client       # Open source relational database management system
brew install ncdu               # NCurses Disk Usage
brew install neofetch           # Fast, highly customisable system info script
brew install nmap               # Port scanning utility for large networks
brew install ollama             # Create, run, and share large language models (LLMs)
brew install p7zip              # 7-Zip (high compression file archiver) implementation
brew install packer             # Tool for creating identical machine images for multiple platforms
brew install pidof              # Display the PID number for a given process name
brew install ponysay            # Cowsay but with ponies
brew install popeye             # Kubernetes cluster resource sanitizer
brew install powerline-go       # Beautiful and useful low-latency prompt for your shell
brew install pre-commit         # Framework for managing multi-language pre-commit hooks
brew install pv                 # Monitor data's progress through a pipe
brew install pwgen              # Password generator
brew install qemu               # Generic machine emulator and virtualizer
brew install qrencode           # QR Code generation
brew install radare2            # Reverse engineering framework
brew install rclone             # Rsync for cloud storage
brew install rust               # Safe, concurrent, practical language
brew install shellcheck         # Static analysis and lint tool, for (ba)sh scripts
brew install skopeo             # Work with remote images registries
brew install socat              # SOcket CAT: netcat on steroids
brew install stern              # Tail multiple Kubernetes pods & their containers
brew install telnet             # User interface to the TELNET protocol
brew install terraform          # Tool to build, change, and version infrastructure
brew install terraform-ls       # Terraform Language Server
brew install tflint             # Linter for Terraform files
brew install thanos             # Highly available Prometheus setup with long term storage capabilities
brew install tig                # Text interface for Git repositories
brew install tmux               # Terminal multiplexer
brew install tree               # Display directories as trees (with optional color/HTML output)
brew install unbound            # Validating, recursive, caching DNS resolver
brew install vault              # Secures, stores, and tightly controls access to secrets
brew install velero             # Disaster recovery for Kubernetes resources and persistent volumes
brew install virtualenv         # Tool for creating isolated virtual python environments
brew install watch              # Executes a program periodically, showing output fullscreen
brew install wget               # Internet file retriever
brew install wireguard-go       # Userspace Go implementation of WireGuard
brew install wireguard-tools    # Tools for the WireGuard secure network tunnel
brew install xz                 # General-purpose data compression with high compression ratio
brew install yara               # Malware identification and classification tool
brew install yq                 # Process YAML, JSON, XML, CSV and properties documents from the CLI
brew install yt-dlp             # Feature-rich command-line audio/video downloader

echo BREW: iNSTALL CASKs
brew install --cask docker-desktop          # App to build and share containerised applications and microservices
brew install --cask font-hack-nerd-font     # Developer targeted fonts with a high number of glyphs
brew install --cask font-meslo-lg-nerd-font # Developer targeted fonts with a high number of glyphs
brew install --cask google-chrome           # Web browser
brew install --cask macfuse                 # File system integration
brew install --cask ollama-app              # Get up and running with large language models locally
brew install --cask pgadmin4                # Administration and development platform for PostgreSQL
brew install --cask slack                   # Team communication and collaboration software
brew install --cask telegram                # Messaging app with a focus on speed and security
brew install --cask tor-browser             # Web browser focusing on security
brew install --cask transmission            # Open-source BitTorrent client
brew install --cask visual-studio-code      # Open-source code editor
brew install --cask vlc                     # Multimedia player
brew install --cask wireshark               # Network protocol analyzer
brew install --cask wireshark-app           # Network protocol analyzer

echo MAS: iNSTALL APPs
mas install 409183694  # Keynote - Apple's presentation software
mas install 409201541  # Pages - Apple's word processor and page layout app
mas install 409203825  # Numbers - Apple's spreadsheet application
mas install 425264550  # Blackmagic Disk Speed Test - Disk performance testing tool
mas install 497799835  # Xcode - Apple's integrated development environment
mas install 549083868  # Display Menu - Display management utility
mas install 803453959  # Slack - Team communication and collaboration platform
mas install 937984704  # Amphetamine - Keep your Mac awake utility
mas install 1153157709 # Speedtest - Internet speed testing by Ookla
mas install 1295203466 # Windows App - Microsoft's remote desktop app for Windows connections
mas install 1440147259 # AdGuard for Safari - Ad blocker extension for Safari
mas install 1451685025 # WireGuard - VPN client
mas install 1482454543 # Twitter - Social media platform (now X)
