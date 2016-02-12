### Tools

#### Basic packages
```bash
sudo apt-get update
### ssh
sudo apt-get install -y ssh
### version control and build automation
sudo apt-get install -y git gitk subversion mercurial maven cloc
### system (for formatting USB drives)
sudo apt-get install -y gparted
### text editors
sudo apt-get install -y mc vim
### SSH server and cluster SSH client
sudo apt-get install -y ssh clusterssh zssh
### network
sudo apt-get install -y network-manager-openvpn-gnome curl
### terminal
sudo apt-get install -y guake
### utility
sudo apt-get install -y unrar htop meld xsel xmlstarlet silversearcher-ag graphviz screen
### ebook
sudu apt-get install -y fbreader
### file sharing
sudo apt-get install -y dropbox owncloud-client
### media
sudo apt-get install -y vlc
### MySQL
sudo apt-get install -y mysql-server
### misc
sudo apt-get install -y zip unrar p7zip-full pdftk
### graphics
sudo apt-get install -y gimp gthumb inkscape
### remote desktop
sudo apt-get install -y remmina remmina-plugin-rdp
### LaTeX
sudo apt-get install -y texlive-full
### okular
sudo apt-get install -y okular kdelibs-bin kdelibs5-data kdelibs5-plugins oxygen-icon-theme
### fun
sudo apt-get install -y sl cowsay xcowsay cmatrix aafire toilet
### also, don't forget to install asciiquarium from source
```

#### Google Chrome

```bash
wget -q -O - https://dl-ssl.google.com/linux/linux_signing_key.pub | sudo apt-key add -
sudo sh -c 'echo "deb http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google-chrome.list'
sudo apt-get update
sudo apt-get install -y google-chrome-stable
```

One-liner:

```bash
(wget -q -O - https://dl-ssl.google.com/linux/linux_signing_key.pub | sudo apt-key add -) && (sudo sh -c 'echo "deb http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google-chrome.list') && sudo apt-get update && sudo apt-get install -y google-chrome-stable
```

#### Oracle JDK

JDK8:

```bash
### prerequisites
sudo apt-get install -y software-properties-common
### on Mint 17.1, do not install software-properties common, instead use
# sudo apt-get install -y mintsources

### accept licenses
sudo bash -c "echo oracle-java8-installer shared/accepted-oracle-license-v1-1 select true | /usr/bin/debconf-set-selections"

### install
sudo add-apt-repository -y ppa:webupd8team/java
sudo apt-get update
sudo apt-get install -y oracle-java8-installer
```
One-liner:
```bash
sudo apt-get install -y software-properties-common && sudo bash -c "echo oracle-java8-installer shared/accepted-oracle-license-v1-1 select true | /usr/bin/debconf-set-selections" && sudo add-apt-repository -y ppa:webupd8team/java && sudo apt-get update && sudo apt-get install -y oracle-java8-installer
```
Some older distributions may require `python-software-properties` instead of `software-properties-common`.

To set the `JAVA_HOME` environment variable, add the following lines to the `.bashrc` file (setting the `PATH` variable is optional):
```bash
export JAVA_HOME=/usr/lib/jvm/java-8-oracle
export PATH=$PATH:/usr/lib/jvm/java-8-oracle/bin
```

To install Java 7, just issue:

```bash
sudo apt-get install -y oracle-java7-installer
```

#### Maven (latest version)

Install it from the [binary archive](https://maven.apache.org/download.cgi), or use a PPA (<https://launchpad.net/~andrei-pozolotin/+archive/ubuntu/maven3>).

#### Dropbox

* GNOME:

  ```bash
  sudo apt-get install -y nautilus-dropbox
  ```

* Cinnamon:

  ```bash
  sudo apt-get install -y nemo-dropbox
  ```

* MATE:

  ```bash
  sudo apt-get install -y caja-dropbox
  ```

#### Sublime Text

```bash
sudo add-apt-repository -y ppa:webupd8team/sublime-text-3
sudo apt-get update
sudo apt-get install -y sublime-text-installer
```

There is also a PPA for Sublime Test 2:

```bash
sudo add-apt-repository -y ppa:webupd8team/sublime-text-2
sudo apt-get update
sudo apt-get install -y sublime-text
```

An install script based on http://www.technoreply.com/how-to-install-sublime-text-2-on-ubuntu-12-04-unity/ for Sublime Text 2

```bash
###!/bin/bash

tar xf Sublime\ Text\ 2.0.2\ x64.tar.bz2
sudo mv Sublime\ Text\ 2 /opt/
sudo ln -s /opt/Sublime\ Text\ 2/sublime_text /usr/bin/subl
### create the configuration directory in .config as a regular user
subl
sudo subl /usr/share/applications/subl.desktop
sudo sed -i s/gedit/subl/ /usr/share/applications/defaults.list

exit

### copy this to the subl.desktop file
[Desktop Entry]
Version=1.0
Name=Sublime Text 2
### Only KDE 4 seems to use GenericName, so we reuse the KDE strings.
### From Ubuntu's language-pack-kde-XX-base packages, version 9.04-20090413.
GenericName=Text Editor

Exec=subl
Terminal=false
Icon=/opt/Sublime Text 2/Icon/48x48/sublime_text.png
Type=Application
Categories=TextEditor;IDE;Development
X-Ayatana-Desktop-Shortcuts=NewWindow

[NewWindow Shortcut Group]
Name=New Window
Exec=subl -n
TargetEnvironment=Unity
```

#### Annotated PDFs
The default **Document Viewer** application (`evince`) does not show all PDF annotations correctly. For such documents, use Okular:
```bash
sudo apt-get install -y okular
```

Unfortunately, Okular crashes on non-KDE environments (source: <http://askubuntu.com/questions/529907/okular-crashes-ubuntu-14-04>). To overcome this, install Okular with the following packages:
```bash
sudo apt-get install -y okular kdelibs-bin kdelibs5-data kdelibs5-plugins oxygen-icon-theme
```

#### Basic image processing
gThumb (`gthumb`) is capable of editing images. Open the image end press `E`. If you use Linux Mint, it is probably already installed. If not, the install script is:

```bash
sudo apt-get install -y gthumb
```

### Shutter (Collabshot alternative)

```bash
sudo add-apt-repository -y ppa:shutter/ppa
sudo apt-get update
sudo apt-get install -y shutter
```

### Create bootable USB stick to install Windows

Install and use UNetbootin as described here: <http://www.webupd8.org/2010/10/create-bootable-windows-7-usb-drive.html>

Another, less reliable solution is WinUSB:

```bash
sudo add-apt-repository -y ppa:colingille/freshlight
sudo apt-get update
sudo apt-get install -y winusb
```

### Gradle

The Gradle included in the Ubuntu APT repository is pretty old, you should use a PPA repository instead:

```bash
sudo add-apt-repository -y ppa:cwchien/gradle
sudo apt-get update
sudo apt-get install -y gradle
gradle -v
```

### TeXstudio

```bash
sudo add-apt-repository -y ppa:blahota/texstudio
sudo apt-get update
sudo apt-get install -y texstudio
```

### LibreOffice

If LibreOffice is not installed, use the following command:

```bash
sudo apt-get install -y libreoffice libreoffice-gnome
```

It's important to install the `-gnome` (or `-kde`) package as well to have a proper GUI.

### ownCloud

For Ubuntu 14.04, based on https://software.opensuse.org/download/package?project=isv:ownCloud:desktop&package=owncloud-client

```
cd /tmp
wget http://download.opensuse.org/repositories/isv:ownCloud:desktop/xUbuntu_14.04/Release.key
sudo apt-key add - < Release.key  
sudo sh -c "echo 'deb http://download.opensuse.org/repositories/isv:/ownCloud:/desktop/xUbuntu_14.04/ /' >> /etc/apt/sources.list.d/owncloud-client.list"
sudo apt-get update
sudo apt-get install -y owncloud-client
```

### GUI for version control

If you would to use something similar to TortoiseSVN/TortoiseGit on Windows, use RabbitVCS:

```bash
# for the Nemo app in GNOME/Unity
sudo apt-get install -y nemo-rabbitvcs
# for the Nautilus tool in Cinnamon
sudo apt-get install -y rabbitvcs-nautilus
```