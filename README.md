# Web Terminal Paster

Many web-based virtual desktop clients limit pasting due to browser security sandboxes, platform-specific HTML5 client restrictions, and IT administrator policies. Long commands or configuration scripts must often be typed manually, which is cumbersome and error-prone. Some browser extensions type clipboard data into web interfaces, but these typically require permission to read all of your browsing data. This project provides an AutoHotkey script for typing clipboard data into web interfaces. The AutoHotkey script does not require any browser extensions and respects your privacy.

## Primary Use Cases

Paste data using the AutoHotkey script to type commands and configuration files on virtual machines that you access through your web browser. Examples include:

- [NCAE Cyber Games](https://www.ncaecybergames.org/). The NCAE Cyber Games hosts virtual machines on the Proxmox hypervisor. Participants access virtual machines via a web browser using noVNC. Pasting is restricted, so all commands and configuration files must be typed.
- [XP Cyber](https://www.xpcyber.com/). The XP Cyber project grants access to virtual machines via HTML5 interfaces. Pasting data into the environment is not supported natively, so everything must be typed.
- [Apache Guacamole](https://guacamole.apache.org/). Guacamole administrators sometimes prevent pasting into SSH, RDP, and VNC connections. In these cases, all commands must be typed.
- Citrix, VMware, or other virtual desktop environments that lack support for pasting data.

Technically, this script can insert data anywhere you can type, but you should use native copy and paste when available.

## Installation

- Install [AutoHotkey version 2](https://www.autohotkey.com/)
- Download the [TypePaster.ahk](TypePaster.ahk) AutoHotkey script from this repository.
- Double-click the downloaded **TypePaster.ahk** on your computer to activate the script.

## Usage

- Copy data to your host computer's clipboard.
- Activate the web terminal. You will likely need to click the virtual machine desktop; activating the browser tab may be insufficient.
- Press `control+alt+v` to run the script. The script will type the contents of your clipboard one at a time.
- Double-check the contents for accuracy. Some characters may be typed differently than the contents of your clipboard, especially when a combination of keys is required to type those characters.

## Limitations

- Because AutoHotkey only runs on Windows, this script only works on Windows.
- Support for international characters has not been tested.
- As stated in the [license](LICENSE), this script is provided as-is with no warranty.

## Modifications

- You are welcome to modify the script as you please. For example, you can change the command to run the script by changing `^!v` (`control+alt+v`) to an [AutoHotkey Hotkey](https://www.autohotkey.com/docs/v2/Hotkeys.htm) combination of your choosing.
