#!/usr/bin/env bash
# Dev + security tools that are not plain pacman packages. Run by install.sh, or alone.
D="$(cd "$(dirname "$0")" && pwd)"
sudo pacman -S --needed --noconfirm go ruby base-devel git python-pipx rustup
rustup default stable

GB="$(ruby -e 'puts Gem.user_dir')/bin"
export PATH="$HOME/go/bin:$HOME/.cargo/bin:$HOME/.local/bin:$HOME/.npm-global/bin:$GB:$PATH"
grep -q 'go/bin' ~/.bashrc || echo "export PATH=\"\$HOME/go/bin:\$HOME/.cargo/bin:\$HOME/.local/bin:\$HOME/.npm-global/bin:$GB:\$PATH\"" >> ~/.bashrc

# docker + wireshark access (log out/in afterwards)
sudo systemctl enable --now docker
sudo usermod -aG docker,wireshark "$USER"

# npm globals in home
mkdir -p ~/.npm-global && npm config set prefix ~/.npm-global
npm i -g wrangler typescript

# AUR helper + AUR packages
if ! command -v yay >/dev/null; then
  (cd /tmp && rm -rf yay-bin && git clone https://aur.archlinux.org/yay-bin.git && cd yay-bin && makepkg -si --noconfirm)
fi
grep -v '^yay' "$D/aur-pkglist.txt" | xargs -r yay -S --needed --noconfirm

# tools built from source
go install github.com/ffuf/ffuf/v2@latest
go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
go install github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest
go install github.com/owasp-amass/amass/v4/...@master
pipx install git+https://github.com/Pennyw0rth/NetExec
gem install --user-install evil-winrm
cargo install feroxbuster --locked
nuclei -update-templates

# wordlists
mkdir -p ~/wordlists && [ -d ~/wordlists/SecLists ] || git clone --depth 1 https://github.com/danielmiessler/SecLists.git ~/wordlists/SecLists
grep -q SECLISTS ~/.bashrc || echo 'export SECLISTS="$HOME/wordlists/SecLists"' >> ~/.bashrc

# firewall
sudo pacman -S --needed --noconfirm ufw
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw --force enable
sudo systemctl enable --now ufw

# power management
sudo pacman -S --needed --noconfirm tlp ethtool smartmontools
sudo install -d /etc/tlp.d && sudo cp "$D/system/10-roy-tlp.conf" /etc/tlp.d/10-roy.conf
sudo systemctl enable --now tlp.service
sudo systemctl mask systemd-rfkill.service systemd-rfkill.socket
