# ProjectDiscovery Recon Tools Installer 🚀

This is a one-shot installer for all [ProjectDiscovery](https://projectdiscovery.io) open source tools.

## ✨ Features
- Installs all PD tools in one go
- Skips already-installed tools
- Works on Linux & macOS
- Easy to extend

## 📦 Requirements
- [Go](https://go.dev/doc/install) v1.18+ installed and available in `$PATH`

## 🔧 Installation
Clone this repository:

```bash
git clone https://github.com/yourname/pdtools-installer.git
cd pdtools-installer
chmod +x install-pdtools.sh
./install-pdtools.sh
```
## ⚡Usage

After installation, ensure Go’s bin directory is in your $PATH:
- export PATH="$PATH:$HOME/go/bin"

## Then run PD tools directly:
- subfinder -d example.com
- httpx -l urls.txt
- nuclei -u https://target.com
