#!/usr/bin/env bash
# Rebuilds the obsidian / cyber-green Arch + Hyprland setup.
# Run as your NORMAL user (with sudo) on a fresh Arch install that has internet and a bootloader.
set -e
D="$(cd "$(dirname "$0")" && pwd)"

echo "[1/6] packages"
sudo pacman -Syu --needed --noconfirm
sudo pacman -S --needed --noconfirm - < "$D/pkglist.txt"
# NOTE: pkglist.txt has hardware-specific packages (intel-ucode, vulkan-intel).
# On AMD/NVIDIA, edit it first.

echo "[2/6] user config"
mkdir -p ~/.config ~/.local/bin ~/Pictures
cp -r "$D/home/.config/." ~/.config/
cp "$D/home/.local/bin/"* ~/.local/bin/ 2>/dev/null || true
cp "$D/home/Pictures/"* ~/Pictures/ 2>/dev/null || true
cp "$D/home/.bash_profile" "$D/home/.bashrc" ~/
cp "$D/home/.zshrc" ~/ 2>/dev/null || true
chmod +x ~/.local/bin/* 2>/dev/null || true

echo "[3/6] SDDM login theme"
sudo install -d /usr/share/sddm/themes/obsidian-hud /etc/sddm.conf.d
sudo cp -r "$D/system/sddm/obsidian-hud/." /usr/share/sddm/themes/obsidian-hud/
sudo cp "$D/system/sddm/10-theme.conf" /etc/sddm.conf.d/
sudo systemctl enable sddm

echo "[4/6] zram"
sudo cp "$D/system/zram-generator.conf" /etc/systemd/
sudo cp "$D/system/99-swappiness.conf" /etc/sysctl.d/

echo "[5/6] Plymouth splash"
sudo install -d /usr/share/plymouth/themes/obsidian /etc/plymouth
sudo cp -r "$D/system/plymouth/obsidian/." /usr/share/plymouth/themes/obsidian/
sudo cp "$D/system/plymouth/plymouthd.conf" /etc/plymouth/
sudo cp /etc/mkinitcpio.conf /etc/mkinitcpio.conf.setup-bak
sudo sed -i -E '/^HOOKS=/ { /plymouth/! { s/\bsystemd\b/systemd plymouth/; t; s/\budev\b/udev plymouth/; } }' /etc/mkinitcpio.conf
grep '^HOOKS=' /etc/mkinitcpio.conf

echo "[6/6] GRUB theme"
sudo install -d /boot/grub/themes/obsidian
sudo cp -r "$D/system/grub/obsidian/." /boot/grub/themes/obsidian/
sudo install -m755 "$D/system/grub/grub-update" /usr/local/bin/grub-update
sudo cp /etc/default/grub /etc/default/grub.setup-bak
sudo sed -i -E '/^#?(GRUB_TIMEOUT|GRUB_TIMEOUT_STYLE|GRUB_DEFAULT|GRUB_SAVEDEFAULT|GRUB_GFXMODE|GRUB_GFXPAYLOAD_LINUX|GRUB_THEME|GRUB_DISABLE_OS_PROBER)=/d' /etc/default/grub
sudo tee -a /etc/default/grub >/dev/null <<'EOT'

GRUB_TIMEOUT=8
GRUB_TIMEOUT_STYLE=menu
GRUB_DEFAULT=0
GRUB_GFXMODE=1366x768,auto
GRUB_GFXPAYLOAD_LINUX=keep
GRUB_THEME="/boot/grub/themes/obsidian/theme.txt"
GRUB_DISABLE_OS_PROBER=true
EOT
for p in quiet splash loglevel=3 vt.global_cursor_default=0 systemd.show_status=false rd.udev.log_level=3; do
  k=${p%%=*}
  grep -Eq "^GRUB_CMDLINE_LINUX_DEFAULT=.*[\" ]$k([= \"]|$)" /etc/default/grub || sudo sed -i -E "/^GRUB_CMDLINE_LINUX_DEFAULT=/ s/\"\$/ $p\"/" /etc/default/grub
done
sudo chmod -x /etc/grub.d/30_uefi-firmware /etc/grub.d/30_os-prober 2>/dev/null || true

# Windows entry, only if Windows is on this machine (UUID detected here, not copied)
ESP=""
for m in /efi /boot/efi; do
  if sudo test -f "$m/EFI/Microsoft/Boot/bootmgfw.efi"; then ESP=$(findmnt -no SOURCE "$m"); fi
done
if [ -n "$ESP" ]; then
  WUUID=$(sudo blkid -s UUID -o value "$ESP")
  sudo tee /etc/grub.d/41_windows >/dev/null <<EOT
#!/bin/sh
exec tail -n +3 \$0
menuentry 'Windows' --class windows --class os {
    insmod part_gpt
    insmod fat
    insmod chain
    search --no-floppy --fs-uuid --set=root $WUUID
    chainloader /EFI/Microsoft/Boot/bootmgfw.efi
}
EOT
  sudo chmod +x /etc/grub.d/41_windows
fi

sudo plymouth-set-default-theme -R obsidian
sudo grub-update
bash "$D/tools-extra.sh"
echo "Done. Reboot."
