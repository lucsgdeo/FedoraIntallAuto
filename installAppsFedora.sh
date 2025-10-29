echo -e "\e[1;32m Install Flatpaks \e[0m"
echo " "
flatpak install com.heroicgameslauncher.hgl/x86_64/stable com.bitwarden.desktop/x86_64/stable com.github.tchx84.Flatseal/x86_64/stable com.github.dynobo.normcap/x86_64/stable io.github.flattool.Warehouse/x86_64/stable org.qbittorrent.qBittorrent -y
echo "----------------------------------------------------------------------------------------------"

echo -e "\e[1;32m Install rpmfusion Nonfree \e[0m"
echo " "
sudo dnf install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm -y
sudo dnf config-manager setopt fedora-cisco-openh264.enabled=1
sudo dnf config-manager --enable fedora-cisco-openh264 -y
sudo dnf upgrade --refresh
echo "----------------------------------------------------------------------------------------------"


echo -e "\e[1;32m Install softwares \e[0m"
echo " "

sudo dnf install steam discord firefox vlc -y

# VSCode
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
sudo sh -c 'echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" > /etc/yum.repos.d/vscode.repo'
sudo dnf check-update
sudo dnf install code

echo "----------------------------------------------------------------------------------------------"

echo -e "\e[1;31m Not forgget Iriun Webcam with Distroboxes  \e[0m"
echo -e "\e[1;32m Installattion complete \e[0m"