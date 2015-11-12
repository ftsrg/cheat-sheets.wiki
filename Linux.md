A superb cheat sheet is available at: https://github.com/WilliamHackmore/linuxgems/blob/master/cheat_sheet.org.sh

### Quick commands

#### Navigate to the directory the bash script is stored in

```bash
cd "$( cd "$( dirname "$0" )" && pwd )"
```

Source: http://stackoverflow.com/questions/59895/can-a-bash-script-tell-what-directory-its-stored-in

#### Create a bootable pendrive (USB stick)
```bash
sudo dd if=/path/to/installer.iso of=/dev/sdX oflag=direct bs=1048576 && sync
```

`sdX` should be set to the address of the device (e.g. `sdc`) and **not** the address of the partition (e.g. `sdc1`). Else you may get one of the following error messages:

* `Operating system load error.`
* `isolinux.bin missing or corrupt.`

You can list the devices with `sudo fdisk -l`.

#### No password for `sudo` commands
Edit the `sudoers` file with the following command:
```bash
sudo visudo
```
Add a line for your user, e.g.:
```
szarnyasg ALL=(ALL) NOPASSWD: ALL
```

#### Add a trap for exiting from a Bash script upon `Ctrl`+`C`
Bash will not cancel the script if you are inside a loop, but instead carry on with the next iteration.

Solution:
```bash
cleanup()
# example cleanup function
{
  rm -f /tmp/tempfile
  return $?
}
 
control_c()
# run if user hits control-c
{
  echo -en "\n*** Ouch! Exiting ***\n"
  cleanup
  exit $?
}
 
# trap keyboard interrupt (control-c)
trap control_c SIGINT
```

Source: http://hacktux.com/bash/control/c

#### Halting Ubuntu server
In a virtual machine `sudo halt` will require you to stop the vm manually. Use the following command instead:

```bash
sudo shutdown -h now
```
Source: http://ubuntuforums.org/showthread.php?t=1968626

#### Disable IPv6
Source: http://www.noobslab.com/2012/05/disable-ipv6-if-your-internet-is.html

Add the following lines to the `/etc/sysctl.conf` file:
```
net.ipv6.conf.all.disable_ipv6 = 1
net.ipv6.conf.default.disable_ipv6 = 1
net.ipv6.conf.lo.disable_ipv6 = 1
```
Run `sudo sysctl -p` or reboot.

#### Mount NTFS partition
Add the following line to the `/etc/fstab` file:
```
/dev/sdb1 /home/szarnyasg/hdd ntfs-3g defaults,locale=en_US.utf8 0 0
```
Don't forget to test with
```bash
sudo mount -a
```

#### Send a file back over and SSH connection

Install `zssh` on both the client and the server.

```bash
sudo apt-get install -y zssh
```

Login to the server using the `zssh user@host` command. Use `sz <filename>` to send the file, then go to file transfer mode with `Ctrl`+`Space` and use `rz` to receive the file.

Source: http://askubuntu.com/questions/13382/download-a-file-over-an-active-ssh-session

#### File operations

##### Read a file line by line:
```bash
while read line; do echo $line; done < filename
```

##### Calculate MD5 checksums for each file in a directory:
The `-print0` and the `-0` switches are required for files with spaces in the filename.
```bash
find . -type f -print0 | xargs -0 md5sum 
```

##### Set the modification date of all files with a given extension (or other pattern):
Again, the `find` command can be combined with `touch`.
```bash
find . -iname "*.ext" -exec touch {} \;
``` 
This will touch all files with the given extension under the current directory (transitively).

#### Piping

##### Redirect the output of `time` from `stderr` to a file
```bash
(time ls) 2>&1 | tee results.txt
```

#### Compression

##### Zip files in a directory separately
```bash
for i in *; do zip "$i.zip" "$i"; done
```

##### Unzip multiple zip files
The trick is the apostrophe:
```bash
unzip '*.zip'
```

#### Perl/Python cannot find the appropriate locale
**Problem:** The following error message appears:
* Perl:

  ```text
  perl: warning: Setting locale failed.
  perl: warning: Please check that your locale settings:
  	LANGUAGE = "en_US:en",
  	LC_ALL = (unset),
  	LC_PAPER = "hu_HU.UTF-8",
  	LC_ADDRESS = "hu_HU.UTF-8",
  	LC_MONETARY = "hu_HU.UTF-8",
  	LC_NUMERIC = "hu_HU.UTF-8",
  	LC_TELEPHONE = "hu_HU.UTF-8",
  	LC_IDENTIFICATION = "hu_HU.UTF-8",
  	LC_MEASUREMENT = "hu_HU.UTF-8",
  	LC_TIME = "hu_HU.UTF-8",
  	LC_NAME = "hu_HU.UTF-8",
  	LANG = "en_US.UTF-8"
      are supported and installed on your system.
  perl: warning: Falling back to the standard locale ("C").
  ```
* Python:
  
  ```text
    File "/usr/lib/python3.2/locale.py", line 541, in setlocale
      return _setlocale(category, locale)
  locale.Error: unsupported locale setting
  ```

**Solution** (based on 
http://askubuntu.com/questions/144235/locale-variables-have-no-effect-in-remote-shell-perl-warning-setting-locale-f): comment out the `SendEnv LANG LC_*` line in the local `/etc/ssh/ssh_config` file.

#### Shell

Change the default shell to Bash (the `dpkg-reconfigure` command is necessary to avoid the error message `let: not found`)
```bash
chsh -s /bin/bash
sudo dpkg-reconfigure bash
sudo ln -sf bash /bin/sh
```

### Installing programs

#### SSH server
```bash
sudo apt-get install -y ssh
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

#### Maven 3

You can simply install Maven 3 with the following command.

```bash
sudo apt-get install -y maven
```

#### Maven -- latest version

Install it from the [binary archive](https://maven.apache.org/download.cgi), or use a PPA (<https://launchpad.net/~andrei-pozolotin/+archive/ubuntu/maven3>).

#### Useful packages
```bash
### version control and build automation
sudo apt-get install -y git subversion mercurial maven
### text editors
sudo apt-get install -y mc vim
### network 
sudo apt-get install -y network-manager-openvpn-gnome curl ssh clusterssh
### utility 
sudo apt-get install -y unrar htop
### file sharing
sudo apt-get install -y dropbox owncloud-client
### media
sudo apt-get install -y vlc
### LaTeX
sudo apt-get install -y texlive-full
### MySQL
sudo apt-get install -y mysql-server
### misc
sudo apt-get install -y zip unrar p7zip-full pdftk
### fun
sudo apt-get install -y sl
```

#### Using Dropbox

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

#### Sublime Text 2
Install script based on http://www.technoreply.com/how-to-install-sublime-text-2-on-ubuntu-12-04-unity/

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

### Tools

#### Annotated PDFs
The default **Document Viewer** application (`evince`) does not show all PDF annotations correctly. For such documents, use Okular:
```bash
sudo apt-get install -y okular
```

Unfortunately, Okular crashes on non-KDE environments (source: <http://askubuntu.com/questions/529907/okular-crashes-ubuntu-14-04>). To overcome this, install the following packages:
```bash
sudo apt-get install -y kdelibs-bin kdelibs5-data kdelibs5-plugins oxygen-icon-theme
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

### Networking
#### Keyless SSH
Generate keys for keyless/passwordless SSH:
```bash
ssh-keygen -t rsa
```

To copy the public key (`~/.ssh/id_rsa.pub`) to server:
```bash
ssh-copy-id user@host
```

See also http://rcsg-gsir.imsb-dsgi.nrc-cnrc.gc.ca/documents/internet/node31.html.

#### Set static IP address
Edit the `/etc/network/interfaces` file:
```
auto lo
iface lo inet loopback

auto eth0
iface eth0 inet static
address 192.168.203.101
netmask 255.255.255.0
gateway 192.168.203.2
dns-nameservers 208.67.222.222 208.67.220.220
```
Run the following commands:
```bash
sudo ifdown eth0
sudo ifup eth0
```

If you are working in the Budapest University of Technology and Economics, you may want to use the local DNS servers instead of the OpenDNS ones:
```
dns-nameservers 152.66.208.1 152.66.208.7
```

### Linux Mint
Mint (http://www.linuxmint.com/) is a promising (http://distrowatch.com/dwres.php?resource=popularity) Ubuntu-based desktop OS. 

#### Keyboard
Mint comes with a dangerous hotkey: `Ctrl`+`Alt`+`Backspace`. If you use the Cinnamon UI, go to **System Settings** (use **Advanced Mode**) | **Keyboard** | **Keyboard shortcuts** | **System** | **Log out** and press `Backspace` on the hotkey to clear it (it will change to **unassigned**).

#### VMware
Installing Mint with Cinnamon in a virtual machine may lead to low performance because of the lack of hardware acceleration.

##### VMware Workstation does not work

VMware Workstation throws the following message: **Before you can run VMware, several modules must be compiled and loaded into the running kernel.** However, it throws the following error: **Unable to start services. See log file ...**. The solution is to patch the kernel module of VMware, see this site for details: http://askubuntu.com/questions/449629/error-installing-vmware-workstation-on-ubuntu/449630#449630

##### VMware Tools prerequisites
If you are running Mint as a VMware virtual machine, the `linux-headers` packages are required to install VMware Tools.
```bash
sudo apt-get install -y gcc make
sudo apt-get install -y linux-headers-$(uname -r) linux-headers-generic
cd /lib/modules/$(uname -r)/build/include/linux
sudo ln -s ../generated/utsrelease.h
sudo ln -s ../generated/autoconf.h
sudo ln -s ../generated/uapi/linux/version.h
```

##### Install VMware Tools
```bash
tar xf /media/szarnyasg/VMware\ Tools/VMwareTools-*.tar.gz 
cd vmware-tools-distrib/
sudo ./vmware-install.pl
```

##### VMware Tools troubleshooting

* **Problem:** "VMware Tools installation cannot be started manually while Easy Install is in progress" 
* **Solution:** go to the virtual machine settings, **Hardware** tab, **CD/DVD** and **Floppy** devices and set them to **Use a pyhsical drive.**


##### Windows scroll stuck
Windows 7/8.1 machine running in VMware Workstation 9.0/10.0 scrolls left endlessly: press `Ctrl`, `Alt` and `Shift` at once a couple of times, this will cancel the scroll.

##### Using dual monitors

In theory, VMware Workstation is capable of using multiple displays. Shut down the virtual machine, go to the **Virtual Machine Settings**, **Displays** menu and choose **Specify settings for monitors**. Be _**very careful**_ with this option as it may not work with any outer displays (e.g. projectors).

If it works, you can use PowerPoint's presentation view in VMware's **Unity mode**.

#### User interface configurations

##### Change keyboard layout
Depending on the window manager:
* Cinnamon: **Preferences** | **Region & Language** | **Layouts**
* Xfce: Right click on the taskbar, go to **Panel** | **Add new items** | **Keyboard layouts**. You can change the hotkeys by right clicking the keyboard layout flag and choosing **Properties**.

##### Turn off sound effect for volume control
Go to **System Tools** | **System Settings** | **Sound** and set **Sound Effects** to **OFF**.

#### Networking

##### Enable wireless
By default, Mint does not load the drivers necessary for some wireless cards (e.g. the one in Dell E6520 laptops).
To connect to the Internet either
* use a UTP cable or
* use a smartphone with USB tethering

Go to the **Driver Manager**, and enable **bcmwl-kernel-source**.

##### WiFi stops working on Ubuntu after a regular update
This happened once, had 12.10 and just installed regular updates. See http://www.upubuntu.com/2012/10/how-to-fix-unity-and-wireless-problems.html. Connect to the internet with and UTP cable or USB tethering and run:
```bash
sudo apt-get install -y linux linux-headers-generic kernel-package
sudo apt-get install -y --reinstall bcmwl* firmware-b43-lpphy-installer b43-fwcutter
```

#### Package manager

##### Package manager is broken
```
Depends: python-gpgme but it is not installable
...
you have held broken packages.
```
Trying to install ```python-gpgme``` throws:
```
but it is not installable 
...
E: Unable to correct problems, you have held broken packages
```
Solution suggested by http://forums.linuxmint.com/viewtopic.php?f=208&t=137267:
```
sudo apt-get clean && sudo rm -r /var/lib/apt/lists && sudo apt-get update
```

#### Start Collabshot automatically
Go to **Startup Applications** and add the following command:
```bash
bash -c 'sleep 10; collabshot'
```
The latest version of Linux Mint (17) features a **Startup Delay** option, so it is sufficient to use the `collabshot` command and setting the sleep appropriately.

#### Docker on Linux Mint
```bash
sudo apt-get -y install docker.io
```
"The _cgroup-lite_ and the _lxc packages_ are not installed by default on Linux Mint." [(Source)](https://fredjean.net/running-docker-under-linux-mint-16/)
```bash
sudo apt-get install cgroup-lite
sudo apt-get install lxc
```



### Create bootable USB stick to install Windows

Install and use UNetbootin as described here: <http://www.webupd8.org/2010/10/create-bootable-windows-7-usb-drive.html>

Another, less reliable solution is WinUSB:

```bash
sudo add-apt-repository -y ppa:colingille/freshlight
sudo apt-get update
sudo apt-get install -y winusb
```

### Difference between `tar.gz`/`tgz` and `zip` archives

Basic `zip` archives cannot store permissions (e.g. executable bits for Unix-based file systems). If you use a Unix-based system, it is recommended to download the `tar.gz`/`tgz` archives.

See also: http://stackoverflow.com/questions/13633488/can-i-store-unix-permissions-in-a-zip-file-built-with-apache-ant


### Powerline

Powerline supports version control systems (e.g. SVN, Git) from the command line.

* Shell: https://github.com/milkbikis/powerline-shell
* Fonts: https://github.com/Lokaltog/powerline-fonts

Install the fonts to the `~/.fonts` directory. See https://powerline.readthedocs.org/en/latest/installation/linux.html#font-installation for details. You update the font cache wtih the `fc-cache -vf ~/.fonts` command.

Personally, I recommend the DejaVu Sans Mono for Powerline font (SzG).

### Pairing devices using the Logitech Unifying Receiver

See https://wiki.archlinux.org/index.php/Logitech_Unifying_Receiver

Usage:

```bash
$ ls -l /sys/class/hidraw/hidraw*/device/driver | awk -F/ '/receiver/{print $5}'
```

This will show the names of your receiver, for example hidraw0.
Now switch off the device that you want to pair (if it was on) and execute your compiled program with the appropriate device as argument:

```bash
$ sudo ./pairing_tool /dev/hidraw0
The receiver is ready to pair a new device.
Switch your device on to pair it (you have thirty seconds to do so).
```

### Install Gradle

The Gradle included in the Ubuntu APT repository is pretty old, you should use a PPA repository instead:

```bash
sudo add-apt-repository -y ppa:cwchien/gradle
sudo apt-get update
sudo apt-get install -y gradle
gradle -v
```

### Type Unicode characters

`Ctrl`+`Shift`+`U`, type the character code and press `Space`. Character codes:
* en dash (–): `u2013`
* ellipsis (…): `u2026`
* first level do
cp file:///home/szarnyasg/eclipse/aboutuble quotes for Hungarian texts („”): `u201e`, `u201d`

See also <http://en.wikipedia.org/wiki/International_variation_in_quotation_marks>.

### Copying a file from the file manager to the working directory of a terminal emulator
If you copy a file from the file manager application (e.g. Nautilus, Nemo), you can paste it in the terminal by issuing `cp <path> .`, where you can obtain the `<path>` by right clicking and choosing **Paste** (`Shift`+`Insert` will not work).

```bash
cp file:///home/szarnyasg/eclipse/about.html .
```

### Linux Mint desktop environments

Linux Mint offers many options for choosing your desktop environment.

#### Cinnamon

Pros:
* Looks nice
* "Snap function"
* Collabshot works

Cons:
* ~~The `Windows` + `E` hotkey does not work properly, see this issue: <https://github.com/linuxmint/Cinnamon/issues/549>~~ It does work in Mint 17.1.
* Requires more system resources

#### MATE

Pros:
* Very quick and stable
* `Windows` + `E` hotkey works well (but the `Windows` hotkey won't work for the "Start menu", see next section)

Cons:
* Not that pretty
* No "snap" function
* Problems with repaint
* The file manager (Caja) may act buggy sometimes (e.g. jumping between monitors)

### Using the Windows (Super) hotkey in Linux Mint

#### MATE desktop environment
This solution works on Linux Mint MATE, it does not work on Mint Cinnamon. Set the shortcuts in **Keyboard Shortcuts**. Right click the "start menu", choose **Preferences...** and set the **Keyboard shortcut** to **<Super>Alt_L** by pressing the left Windows and the left Alt key.

#### Cinnamon desktop environment

**This only applies for versions <= 17.** Until version 17.1, Cinnamon had a long-going issue (https://github.com/linuxmint/Cinnamon/issues/549) which causes some characters in combination with the Super key (e.g. `Win`+`E`) to be skipped. This way, you have to press `Win`+`E`+`E` to get to the **Home folder**. To work around this, go to **Keyboard**, **Layouts**, **Options...**, set the **Alt/Win key behavior** to **Hyper is mapped to Win-keys**. However, with this, the Super key will not bring up the "start menu" anymore.

### Compress a directory with tar
```bash
tar -zcvf prog-1-jan-2005.tar.gz /home/jerry/prog
```
Pay attention that that order of the `zcvf` arguments matter, `z` has to come first.

### Guake

Guake (<https://github.com/Guake/guake>) is a Quake-like terminal emulator for the GNOME desktop environment.

```bash
sudo apt-get install -y guake
```

Guake may not work properly on dual monitor systems, in this case use the solution provided here (http://brightbyte.de/page/Guake_on_the_right_screen):

In short, (as a superuser,) edit the `/usr/bin/guake` script by replacing the `get_final_window_rect` method with the following code.

```python
def get_final_window_rect(self):
    """Gets the final size of the main window of guake. The height
    is the window_height property, width is window_width and the
    horizontal alignment is given by window_alignment.
    """
    screen = self.window.get_screen()
    height = self.client.get_int(KEY('/general/window_height'))
    width = 100
    halignment = self.client.get_int(KEY('/general/window_halignment'))

    # future we might create a field to select which monitor you
    # wanna use
    #monitor = 0 # use the left most monitor
    monitor = screen.get_n_monitors() - 1 # use the right most monitor

    monitor_rect = screen.get_monitor_geometry(monitor)
    window_rect = monitor_rect.copy()
    window_rect.height = window_rect.height * height / 100
    window_rect.width = window_rect.width * width / 100

    if width < monitor_rect.width:
        if halignment == ALIGN_CENTER:
            window_rect.x = monitor_rect.x + (monitor_rect.width - window_rect.width) / 2
        elif halignment == ALIGN_LEFT:
            window_rect.x = monitor_rect.x
        elif halignment == ALIGN_RIGHT:
            window_rect.x = monitor_rect.x + monitor_rect.width - window_rect.width

    window_rect.y = monitor_rect.y
    return window_rect
```

If the above does not work, try this (source: http://askubuntu.com/a/504509).

```python
    def get_final_window_rect(self):
        """Gets the final size of the main window of guake. The height
        is the window_height property, width is window_width and the
        horizontal alignment is given by window_alignment.
        """
        screen = self.window.get_screen()
        height = self.client.get_int(KEY('/general/window_height'))
        width = 100
        halignment = self.client.get_int(KEY('/general/window_halignment'))

        # get the rectangle just from the first/default monitor in the
        # future we might create a field to select which monitor you
        # wanna use
        monitor = 1 # use the right most monitor
        window_rect = screen.get_monitor_geometry(monitor)
        total_width = window_rect.width
        window_rect.height = window_rect.height * height / 100
        window_rect.width = window_rect.width * width / 100

        if width < total_width:
            if halignment == ALIGN_CENTER:
                window_rect.x = (total_width - window_rect.width) / 2
                if monitor == 1:
                        right_window_rect = screen.get_monitor_geometry(0)
                        window_rect.x += right_window_rect.width
            elif halignment == ALIGN_LEFT:
                window_rect.x = 0
            elif halignment == ALIGN_RIGHT:
                window_rect.x = total_width - window_rect.width
        window_rect.y = window_rect.y = 0
        return window_rect
```

### IRSSI
Install `screen`, `irssi` and start them.

First time IRSSI setup: for auto logging, connecting to Freenode and the #drools channel.
```
/SET autolog ON
/server add -auto -network Freenode irc.freenode.net 8001
/network add -nick <your-nick> Freenode
/network add -autosendcmd "/msg nickserv identify <password> ;wait 2000" Freenode
/channel add -auto #drools Freenode
/save
/quit
```
From now after starting `irssi` logging and connecting to #drools on Freenode should be done automatically.

First time Freenode setup, if not done previously:
```
/set nick <nick> 
/set real_name <Real Name>
/connect irc.freenode.net 8001
/msg nickserv REGISTER <password> <email>
/msg NickServ SET HIDEMAIL ON
```

### Arrays in Bash

* http://www.cyberciti.biz/faq/bash-for-loop-array/
* http://www.thegeekstuff.com/2010/06/bash-array-tutorial/

### Videos

* [Linux sucks](http://www.youtube.com/watch?v=5pOxlazS3zs): a very good overview of the key strengths and weaknesses of the Linux ecosystem.

### Updating Apt repositories in Ubuntu

The following command changes the Apt repositories form 12.04 (Precise Pangolin) to 14.10 (Utopic Unicorn).

```bash
sudo sed -i "s/precise/utopic/" /etc/apt/sources.list
sudo apt-get update
```

### Remote desktop client (RDP)

Use Remmina with the RDP plugin:

```bash
sudo apt-get install -y remmina remmina-plugin-rdp
```

You may need to reboot your system to access the plugin. You can list the availabe plugins in **Remmina** in the **Tools** |  **Plugins** menu.

### Screencasts

**SimpleScreenRecorder** is an excellent choice for Ubuntu-based systems: <http://www.maartenbaert.be/simplescreenrecorder/>

### Bash -- max argument length

The maximum length of the arguments if 2 MB for most Ubuntu-based Linux systems.

```bash
$ getconf ARG_MAX
2097152
```

"Also as additional limit since 2.6.23, one argument must not be longer than MAX_ARG_STRLEN (131072)." (<http://www.in-ulm.de/~mascheck/various/argmax/>)

### Efficient search in code files

#### Ag, the Silver Searcher

"A code-searching tool similar to ack, but faster." (http://geoff.greer.fm/ag/)

```bash
sudo apt-get install -y silversearcher-ag
```

#### ack

"ack is a tool like grep, optimized for programmers" (http://beyondgrep.com/)

```bash
sudo apt-get install -y ack-grep
```

### Ubuntu -- switch from Unity to GNOME

```bash
sudo apt-get upgrade
sudo apt-get install gnome-session-fallback
```

(Source: http://askubuntu.com/questions/450294/how-to-switch-from-unity-to-gnome)

### Guake: you have F12 twice to open Guake

Go to **Guake Preferences**, **General**, **Main Window** and tick **Hide on lose focus**.

### Magnet links in Chrome

Associate torrent magnet links to [qBittorrent](http://www.qbittorrent.org/).

```bash
xdg-mime default qBittorrent.desktop x-scheme-handler/magnet
```

### Atom Editor

* Remove the thin vertical line: disable the `wrap-guide` package.

### TeXstudio

```bash
sudo add-apt-repository -y ppa:blahota/texstudio
sudo apt-get update
sudo apt-get install -y texstudio
```

### Format USB drive

Use GParted:

```bash
sudo apt-get install -y gparted
```

### Copy from command line to the clipboard

Use [xsel](http://www.vergenet.net/~conrad/software/xsel/):

```bash
sudo apt-get install -y xsel
```

Another alternative is [xclip](http://sourceforge.net/projects/xclip/).

### LibreOffice

If LibreOffice is not installed, use the following command:

```bash
sudo apt-get install -y libreoffice libreoffice-gnome
```

It's important to install the `-gnome` (or `-kde`) package as well to have a proper GUI.

### Madoko

Use the following commands to install Madoko

```bash
sudo apt-get install -y npm nodejs-legacy imagemagick
sudo npm install -g madoko
# you may specify the version, e.g. madoko@0.9.2-beta
```
To generate a PDF, issue:

```bash
madoko --pdf <filename>
```

If you don't have Imagemagick, you may get the following error:

```
  error: failure while typesetting math: 
  /bin/sh: 1: convert: not found
```  


### Modify XML from the command line

Use XMLStartlet:

```
sudo apt-get install -y xmlstarlet
```

### Ubuntu GNOME

Disable automatic search and return to normal (Nemo- and traditional Nautilus-like) behaviour:

```bash
gsettings set org.gnome.nautilus.preferences enable-interactive-search true
```