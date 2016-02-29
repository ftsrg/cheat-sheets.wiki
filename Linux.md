Related pages:

* [[Linux Mint]]
* [[Linux packages]]

A superb cheat sheet is available at: https://github.com/WilliamHackmore/linuxgems/blob/master/cheat_sheet.org.sh

### Bash commands

#### Create a bootable pendrive (USB stick)
```bash
sudo dd if=/path/to/installer.iso of=/dev/sdX oflag=direct bs=1048576 && sync
```

`sdX` should be set to the address of the device (e.g. `sdc`) and **not** the address of the partition (e.g. `sdc1`). Else you may get one of the following error messages:

* `Operating system load error.`
* `isolinux.bin missing or corrupt.`

You can list the devices with `sudo fdisk -l`.

#### Navigate to the directory the bash script is stored in

```bash
cd "$( cd "$( dirname "$0" )" && pwd )"
```

Source: http://stackoverflow.com/questions/59895/can-a-bash-script-tell-what-directory-its-stored-in

#### Compress a directory with tar
```bash
tar -zcvf prog-1-jan-2005.tar.gz /home/jerry/prog
```
Pay attention that that order of the `zcvf` arguments matter, `z` has to come first.

#### Copy the current working directory to the clipboard

Use [xsel](http://www.vergenet.net/~conrad/software/xsel/):

```bash
pwd | xsel -b
```

#### Using arrays in Bash

* http://www.cyberciti.biz/faq/bash-for-loop-array/
* http://www.thegeekstuff.com/2010/06/bash-array-tutorial/

#### Updating Apt repositories in Ubuntu

The following command changes the Apt repositories form 12.04 (Precise Pangolin) to 14.10 (Utopic Unicorn).

```bash
sudo sed -i "s/precise/utopic/" /etc/apt/sources.list
sudo apt-get update
```

#### No password for `sudo` commands
Edit the `sudoers` file with the following command:
```bash
sudo visudo
```
Add a line for your user, e.g.:
```
myuser ALL=(ALL) NOPASSWD: ALL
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

#### Halting an Ubuntu server machine
In a virtual machine `sudo halt` will require you to stop the vm manually. Use the following command instead:

```bash
sudo shutdown -h now
```
Source: http://ubuntuforums.org/showthread.php?t=1968626

#### Copying a file from the file manager to the working directory of a terminal emulator
If you copy a file from the file manager application (e.g. Nautilus, Nemo), you can paste it in the terminal by issuing `cp <path> .`, where you can obtain the `<path>` by right clicking and choosing **Paste** (`Shift`+`Insert` will not work).

```bash
cp file:///home/szarnyasg/eclipse/about.html .
```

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

Install `zssh` on both the client and the server. Login to the server using the `zssh user@host` command. Use `sz <filename>` to send the file, then go to file transfer mode with `Ctrl`+`Space` and use `rz` to receive the file.

Source: http://askubuntu.com/questions/13382/download-a-file-over-an-active-ssh-session

#### File operations

##### Read a file line by line
```bash
while read line; do echo $line; done < filename
```

##### Calculate MD5 checksums for each file in a directory
The `-print0` and the `-0` switches are required for files with spaces in the filename.
```bash
find . -type f -print0 | xargs -0 md5sum
```

##### Set the modification date of all files with a given extension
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

##### Convert subtitles to UTF-8

Most Hungarian subtitles use Latin-2 encoding, which results in malformed `õûÕÛ` characters. To fix them, run this script:

```bash
for f in *.srt; do g=${f%%.*}; mv $g.srt $g-original.srt; iconv -f ISO-8859-2 -t UTF-8 $g-original.srt > $g.srt; done
```

### Troubleshooting

#### HDMI output does not work

My laptop is a Dell Latitude E6520, equipped with an NVS4200 video card.

Ubuntu 15.10 (with Unity) is fine, but on Linux Mint 17.3 (with Cinnamon) the HDMI output is laggy, the screen is redrawn in a "lazy manner", e.g. just around the mouse cursor. To fix this, go to the **Driver Manager** and change the open-source `xserver-xorg-video-nouveau` driver to the closed source nVidia driver (e.g. `nvidia-352`). Unfortunately, this one does not work well with the VGA output, so I usually have reinstall the driver (and reboot) if I have to change from HDMI to VGA or vica versa.


#### Clock time in Windows is off in dual boot

<http://askubuntu.com/questions/169376/clock-time-is-off-on-dual-boot>

The simplest solution is to fix this in Linux:

Tell Linux to use 'local' time:

1. edit `/etc/default/rcS`
2. add or change the following section

```
# Set UTC=yes if your hardware clock is set to UTC (GMT)
UTC=no
```

#### Eclipse UI behaves weirdly
The GTK3 is not working properly with Eclipse. To fix this bug, you have to force Eclipse to use GTK2.

If you run Eclipse from command line, add the following line to your `~/.profile` file:

```bash
export SWT_GTK3=0
```

If you want to run Eclipse from a file manager or any other way, add this to `eclipse.ini`:
```
--launcher.GTK_version
2
```
after the following lines:
```
-startup
[...].jar
```

If there are huge toolbars and titlebars, install [jeeeyul/eclipse-themes](https://github.com/jeeeyul/eclipse-themes) and follow the [Linux User Guide](https://github.com/jeeeyul/eclipse-themes/wiki/Linux-User-Guide) section of its wiki!

#### Pairing devices using the Logitech Unifying Receiver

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

#### Maximum argument length in Bash

The maximum length of the arguments if 2 MB for most Ubuntu-based Linux systems.

```bash
$ getconf ARG_MAX
2097152
```

"Also as additional limit since 2.6.23, one argument must not be longer than MAX_ARG_STRLEN (131072)." (<http://www.in-ulm.de/~mascheck/various/argmax/>)

#### Ubuntu -- switch from Unity to GNOME Classic

```bash
sudo apt-get upgrade
sudo apt-get install -y gnome-session-fallback
```

(Source: http://askubuntu.com/questions/450294/how-to-switch-from-unity-to-gnome)

#### Ubuntu GNOME search

Disable automatic search and return to normal (Nemo- and traditional Nautilus-like) behaviour:

```bash
gsettings set org.gnome.nautilus.preferences enable-interactive-search true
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

#### Disable IPv6
Source: http://www.noobslab.com/2012/05/disable-ipv6-if-your-internet-is.html

Add the following lines to the `/etc/sysctl.conf` file:
```
net.ipv6.conf.all.disable_ipv6 = 1
net.ipv6.conf.default.disable_ipv6 = 1
net.ipv6.conf.lo.disable_ipv6 = 1
```
Run `sudo sysctl -p` or reboot.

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





### Pro tips and tools for Linux users

#### Powerline

Powerline supports version control systems (e.g. SVN, Git) from the command line.

* Shell: https://github.com/milkbikis/powerline-shell
* Fonts: https://github.com/powerline/fonts

Install the fonts using the `./install.sh` script. (If you would like to install the fonts manually, copy the selected fonts to the `~/.fonts` directory and update the font cache wtih the `fc-cache -vf ~/.fonts` command).

Personally, I recommend the DejaVu Sans Mono for Powerline font.

#### Typing Unicode characters

`Ctrl`+`Shift`+`U`, type the character code and press `Space`. Character codes:
* en dash (–): `u2013`
* ellipsis (…): `u2026`
* first level do
cp file:///home/szarnyasg/eclipse/aboutuble quotes for Hungarian texts („”): `u201e`, `u201d`

See also <http://en.wikipedia.org/wiki/International_variation_in_quotation_marks>.

#### Guake

Guake (<https://github.com/Guake/guake>) is a Quake-like terminal emulator for the GNOME desktop environment. Guake may not work properly on dual monitor systems, in this case use the solution provided here (http://brightbyte.de/page/Guake_on_the_right_screen):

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

Troubleshooting for Guake:

* **Problem:** you have F12 twice to open Guake
* **Solution:** go to **Guake Preferences**, **General**, **Main Window** and tick **Hide on lose focus**.

#### IRSSI

IRSSI is az IRC client for Linux. Install `screen`, `irssi` and start them.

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

#### Remote desktop client (RDP)

Use Remmina with the RDP plugin. You may need to reboot your system to access the plugin. You can list the availabe plugins in **Remmina** in the **Tools** |  **Plugins** menu.

#### Screencasts

**SimpleScreenRecorder** is an excellent choice for Ubuntu-based systems: <http://www.maartenbaert.be/simplescreenrecorder/>

### Linux goodies

#### Videos

* [Linux sucks](http://www.youtube.com/watch?v=5pOxlazS3zs): a very good overview of the key strengths and weaknesses of the Linux ecosystem.