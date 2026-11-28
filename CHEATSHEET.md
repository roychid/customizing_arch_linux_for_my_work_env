 MY ARCH SETUP, CHEAT SHEET      (q to quit, arrows to scroll)
 "Super" = the Windows key

 KEYS
  Super+Q  terminal (kitty)        Super+B  browser (Chromium)
  Super+E  files (Dolphin)         Super+R  app launcher (type to search)
  Super+X  close window            Super+V  float / unfloat window
  Super+F  fullscreen              Super+arrows  move focus between windows
  Super+1..5  go to workspace      Super+Shift+1..5  send window there
  3-finger swipe left/right  switch workspace
  Super+L  lock screen             Super+H  this cheat sheet
  Super+Shift+S  screenshot area to clipboard (paste with Ctrl+V)
  Shift+Print  full screenshot to ~/Pictures/Screenshots
  Fn keys  volume, brightness, mute

 DOCK (bottom bar)
  left: launcher, terminal, browser, files.  middle: open windows
  right: wifi (click = network settings), battery, volume (click = mixer),
         tray (bluetooth), notifications, clock

 SYSTEM
  sudo grub-update                 rebuild boot menu (use this, not grub-mkconfig)
  sudo timeshift --create          snapshot before risky changes
  sudo timeshift --list            see snapshots
  sudo ufw status                  firewall
  sudo tlp-stat -b                 battery info
  wpctl status                     audio devices
  hyprctl reload                   reload Hyprland config after editing it
  Config: ~/.config/hypr/hyprland.lua   Waybar: ~/.config/waybar/
  Your setup repo: ~/arch-setup  (git add -A; git commit -m "msg"; git push)

 DEVELOPMENT
  Python:   uv init myproj ; cd myproj ; uv add fastapi ; uv run python main.py
  Node:     pnpm init / npm init ; node file.js
  Rust:     cargo new app ; cargo run
  Docker:   docker ps ; docker run -it ubuntu bash ; docker compose up
  Cloudflare: wrangler login ; wrangler dev ; wrangler deploy
  Git/GitHub: gh auth status ; lazygit (terminal git UI)
  Editors:  code (VS Code) ; nvim

 SECURITY (only on systems you own or are authorised to test)
  nmap -sV TARGET                  scan ports and services
  ffuf -u http://TARGET/FUZZ -w $SECLISTS/Discovery/Web-Content/common.txt
  nuclei -u http://TARGET          known-vulnerability templates
  subfinder -d example.com         find subdomains
  sqlmap -u "URL?id=1"             SQL injection testing
  hashcat / john                   password hash cracking
  wireshark                        packet capture (you are in the wireshark group)
  burpsuite                        web proxy (GUI)
  msfconsole                       Metasploit
  ghidra / r2                      reverse engineering
  sudo lynis audit system          audit this laptop
  Wordlists: $SECLISTS  (~/wordlists/SecLists)
