# Install FLATPAK apps
echo -e "\e[1;32m Install Flatpaks \e[0m"
echo " "
flatpak install com.heroicgameslauncher.hgl/x86_64/stable com.bitwarden.desktop/x86_64/stable com.github.dynobo.normcap/x86_64/stable org.qbittorrent.qBittorrent com.discordapp.Discord com.google.Chrome com.vysp3r.ProtonPlus com.mattjakeman.ExtensionManager -y
echo "----------------------------------------------------------------------------------------------"

# Install RPM
echo -e "\e[1;32m Install rpmfusion Nonfree \e[0m"
echo " "
sudo dnf install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm -y
sudo dnf config-manager setopt fedora-cisco-openh264.enabled=1
sudo dnf config-manager --enable fedora-cisco-openh264 -y
sudo dnf upgrade --refresh
echo "----------------------------------------------------------------------------------------------"

# Install DNF apps
echo -e "\e[1;32m Install softwares \e[0m"
echo " "
sudo dnf install steam vlc gnome-tweaks -y

# Install VS CODE
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
sudo sh -c 'echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" > /etc/yum.repos.d/vscode.repo'
sudo dnf check-update
sudo dnf install code -y

# Download Papirus Dark
./papirusDark.sh

# Install ZSH
echo -e "\e[1;32m Install Flatpaks \e[0m"
echo " "
sudo dnf install zsh -y

sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
echo "----------------------------------------------------------------------------------------------"
