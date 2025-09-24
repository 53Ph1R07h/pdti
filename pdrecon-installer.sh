#!/bin/bash
# ProjectDiscovery Tools Installer
# Author: YourName
# Repo: https://github.com/yourname/pdtools-installer

set -euo pipefail

# ========================
#   CONFIGURATION
# ========================
GOBIN="${HOME}/go/bin"
TOOLS=(
  "github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest"
  "github.com/projectdiscovery/cloudlist/cmd/cloudlist@latest"
  "github.com/projectdiscovery/naabu/v2/cmd/naabu@latest"
  "github.com/projectdiscovery/katana/cmd/katana@latest"
  "github.com/projectdiscovery/chaos-client/cmd/chaos@latest"
  "github.com/projectdiscovery/uncover/cmd/uncover@latest"
  "github.com/projectdiscovery/asnmap/cmd/asnmap@latest"
  "github.com/projectdiscovery/alterx/cmd/alterx@latest"
  "github.com/projectdiscovery/shuffledns/cmd/shuffledns@latest"
  "github.com/projectdiscovery/httpx/cmd/httpx@latest"
  "github.com/projectdiscovery/dnsx/cmd/dnsx@latest"
  "github.com/projectdiscovery/tlsx/cmd/tlsx@latest"
  "github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest"
  "github.com/projectdiscovery/interactsh/cmd/interactsh-client@latest"
  "github.com/projectdiscovery/cvemap/cmd/cvemap@latest"
  "github.com/projectdiscovery/notify/cmd/notify@latest"
  "github.com/projectdiscovery/pdtm/cmd/pdtm@latest"
  "github.com/projectdiscovery/mapcidr/cmd/mapcidr@latest"
  "github.com/projectdiscovery/cdncheck/cmd/cdncheck@latest"
  "github.com/projectdiscovery/aix/cmd/aix@latest"
  "github.com/projectdiscovery/proxify/cmd/proxify@latest"
  "github.com/projectdiscovery/simplehttpserver/cmd/simplehttpserver@latest"
)

# ========================
#   FUNCTIONS
# ========================

banner() {
cat << "EOF"
██████╗ ██████╗     ████████╗ ██████╗  ██████╗ ██╗     ███████╗       
██╔══██╗██╔══██╗    ╚══██╔══╝██╔═══██╗██╔═══██╗██║     ██╔════╝       
██████╔╝██║  ██║       ██║   ██║   ██║██║   ██║██║     ███████╗       
██╔═══╝ ██║  ██║       ██║   ██║   ██║██║   ██║██║     ╚════██║       
██║     ██████╔╝       ██║   ╚██████╔╝╚██████╔╝███████╗███████║       
╚═╝     ╚═════╝        ╚═╝    ╚═════╝  ╚═════╝ ╚══════╝╚══════╝       
██╗███╗   ██╗███████╗████████╗ █████╗ ██╗     ██╗     ███████╗██████╗ 
██║████╗  ██║██╔════╝╚══██╔══╝██╔══██╗██║     ██║     ██╔════╝██╔══██╗
██║██╔██╗ ██║███████╗   ██║   ███████║██║     ██║     █████╗  ██████╔╝
██║██║╚██╗██║╚════██║   ██║   ██╔══██║██║     ██║     ██╔══╝  ██╔══██╗
██║██║ ╚████║███████║   ██║   ██║  ██║███████╗███████╗███████╗██║  ██║
╚═╝╚═╝  ╚═══╝╚══════╝   ╚═╝   ╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝╚═╝  ╚═╝
EOF
}




check_go() {
  if ! command -v go >/dev/null 2>&1; then
    echo "❌ Go is not installed. Please install Go first: https://go.dev/doc/install"
    exit 1
  fi
}

install_tools() {
  mkdir -p "$GOBIN"
  for tool in "${TOOLS[@]}"; do
    bin_name=$(basename "${tool%%@*}")
    if command -v "$bin_name" >/dev/null 2>&1; then
      echo "⚡ Skipping $bin_name (already installed)"
    else
      echo "⬇️  Installing $bin_name ..."
      if go install "$tool"; then
        echo "✅ Installed $bin_name"
      else
        echo "❌ Failed to install $bin_name"
      fi
    fi
  done
}

post_install() {
  echo
  echo "🎯 All tools attempted."
  echo "📍 Make sure $GOBIN is in your PATH:"
  echo "    export PATH=\"\$PATH:$GOBIN\""
  echo
  echo "🚀 Installed ProjectDiscovery tools:"
  ls -1 "$GOBIN"
}

# ========================
#   MAIN
# ========================
banner
check_go
install_tools
post_install
