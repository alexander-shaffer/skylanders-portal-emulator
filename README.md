# Skylanders Portal Emulator
## Contact Information
Please [create a GitHub Issue](https://github.com/alexander-shaffer/skylanders-portal-emulator/issues/new) if you need help, want to suggest
features, or have found a bug. There are no formatting rules or topic restrictions. Alternatively, you may email me at
alexander.shaffer.623@gmail.com.
## AI Usage
This project will always be 100% open source and human-made. All files in this repository contain zero AI-generated text or code.

I only use AI to find resources, summarize topics, or identify best practices, never to understand concepts in detail. I exclusively limit AI usage
to the Google Gemini responses that appear after performing a Google search. Please see the [Resources and Tools Used](#resources-and-tools-used) and
[Credits](#credits) sections, which summarize the information used to develop this project.
## Background
[Skylanders](https://en.wikipedia.org/wiki/Skylanders) is a video game franchise that features six mainline
[toys-to-life](https://en.wikipedia.org/wiki/Toys-to-life) games. These games encourage players to purchase five figure types: Skylanders, Traps,
Vehicles, Creation Crystals, and Magic Items. The Skylanders type can be further categorized into Cores, Giants, Swappers, LightCores, Trap Masters,
Minis, Eon’s Elites, SuperChargers, and Senseis. In addition, players must purchase a circular platform known as a portal, which is a
[USB HID](https://en.wikipedia.org/wiki/USB_human_interface_device_class) device that contains an
[NFC](https://en.wikipedia.org/wiki/Near-field_communication) reader/writer.

To play the games, players plug the portal into their console. Then, they place one or more figures on the portal, transferring each into the game.
While a figure is on the portal, the game frequently reads and writes data to the NFC tag embedded in it. When a figure is removed from the portal,
it is removed from the game.

Skylanders: Trap Team is the only game to introduce a portal embedded with a speaker. This speaker occasionally plays audio depending on game events
and the player's actions.
## Description
This project emulates a Skylanders portal using a
[Pico Series Raspberry Pi](https://www.raspberrypi.com/documentation/microcontrollers/pico-series.html) controlled by a user interacting with a
desktop app. Users plug the Raspberry Pi into their console, which mimics the original portal and communicates with the user's computer via
Bluetooth.
### Features
- This project is compatible with all 603 figures and the six mainline games.
- Users transfer figures between their computer and the game by clicking the figure's icon in the app.
- The app automatically plays the same audio as the original portal.
- The app can display the top and bottom halves of Swappers vertically adjacent to each other.
- Users can mark figure icons on the app with a red tint. This feature is helpful for keeping track of defeated Skylanders.
- Users can assign figures to groups. The app displays figures in the same group adjacent to each other.
### Limitations
- Users must source figure data and icons themselves and store them on the computer running the app.
- The app does not automatically detect Swappers.
- Updated figure data is only saved onto the user's computer when they remove it from the game.
## Motivation
The toys-to-life aspect of Skylanders is arguably its most appealing feature. Most figures have unique in-game abilities, and some game content is
only accessible through specific figure types. There are still many people who play Skylanders despite the last mainline game being released in 2016,
but the figures are no longer being produced, and their prices have risen significantly.

Workarounds to the rising prices exist, but have major disadvantages. For instance, figure data can be written to blank NFC tags using a specific NFC
reader/writer. However, keeping track of which figures are stored on these NFC tags is tedious.

This project makes purchasing NFC tags obsolete for the [compatible consoles](#console-compatibility) because the app can display a virtually
unlimited number of figures. In addition, the cost of this project is fixed, while players must purchase more NFC tags if they wish to store more
figures at once.

Although this project grants players the freedom to play Skylanders without overspending, it will never extinguish the hobby of collecting the
original figures.
## Operating System Compatibility
| Name    | Compatible | Tested Version(s)                            |
| ------- | ---------- | -------------------------------------------- |
| Windows | Yes        | 10 and 11                                    |
| Linux   | Yes        | Debian, Fedora, and Arch-based distributions |
| macOS   | Yes        | Tahoe (version 26)                           |
> [!NOTE]
> The app is likely to work as long as your computer's operating system is compatible. Just because a version is untested does not mean it is
> incompatible.
## Console Compatibility
| Name(s)                  | Compatible | Reason                                                                                                                                                                      |
| ------------------------ | ---------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| PS3, PS4, Wii, and Wii U | Yes        | These consoles do not authenticate portals.                                                                                                                                 |
| Xbox 360 and Xbox One    | No         | If a portal lacks a proprietary computer chip used for authentication, the Xbox rejects it.                                                                                 |
| Nintendo Switch          | No         | The Nintendo Switch version does not support an external portal. Instead, players transfer figures to the game using an NFC reader/writer embedded in a Joy-Con controller. |
> [!NOTE]
> This project supports console emulators compatible with the original portals and the supported game versions listed above. Therefore,
> [RPCS3](https://rpcs3.net), [Dolphin](https://dolphin-emu.org/), and [CEMU](https://cemu.info/) are supported.
## Using
Please watch this [YouTube video](https://youtu.be/kCkBes5geCw), which demonstrates how to install and use this project. This video assumes your
setup meets the [prerequisites](#prerequisites), you have completed step 1 in the [Installing](#installing) section, and you have obtained figure
[dumps](#obtaining-figure-dumps) and [icons](#obtaining-figure-icons).
### Prerequisites
- Desktop computer or laptop with a [compatible operating system](#operating-system-compatibility)
- Bluetooth adapter that supports Bluetooth Low Energy (BLE) and connects to your computer
- [Compatible console](#console-compatibility)
- Raspberry Pi Pico W or Raspberry Pi Pico 2 W
- USB-A to Micro-B cable
> [!IMPORTANT]
> It is likely your computer already has a Bluetooth adapter. If you have paired Bluetooth devices to your computer before, then it has a Bluetooth
> adapter. Today, almost all Bluetooth adapters support BLE.

> [!TIP]
> The [Raspberry Pi website](https://www.raspberrypi.com/products/) typically has cheaper prices than Amazon, but you may have to pay for shipping.
> Here are products that meet some prerequisites:
> - Bundled Raspberry Pi Pico W and USB-A to Micro-B cable:
> [Amazon link](https://www.amazon.com/waveshare-Pre-Soldered-Pi-Pico-Microcontroller/dp/B0BN14J26Q?ref_=ast_bl_cpl_dp)
> - Bundled Raspberry Pi Pico 2 W and USB-A to Micro-B cable:
> [Amazon Link](https://www.amazon.com/waveshare-Pre-Soldered-Raspberry-Microcontroller-Bluetooth/dp/B0DQ7NHGH8?ref_=ast_bl_cpl_dp)
> - USB Bluetooth adapter that supports BLE:
> [Amazon Link](https://www.amazon.com/Long-Range-USB-Bluetooth-Adapter-Desktop/dp/B0C1ZDYFSZ/ref=ast_sto_dp_puis?th=1)
### Installing
1. Identify your computer's operating system (Windows, Linux, or macOS) and CPU architecture (x64 or ARM64), and whether you have a Pico W or Pico 2
W. Then, download exactly two `.zip` files [here](https://github.com/alexander-shaffer/skylanders-portal-emulator/releases/tag/v0.1.0) based on this
information:
   - One file must have a name containing `windows`, `linux`, or `macos`. This file contains the app binary.
   - The other file must have a name containing `picow` or `pico2w`. This file contains the Pico binary.
> [!TIP]
> If you are using Windows and are unsure what your CPU architecture is, it is most likely x64.

2. Extract the app and Pico binaries from the two `.zip` files you downloaded.
3. If you are using Windows, install the
[Microsoft Visual C++ Redistributable](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist?view=msvc-180#latest-supported-redistributable-version)
unless you are confident that it is already installed.
4. Open the app, which should display the Pico connection status on the top left. Ensure the status says `Scanning`. If the status is displayed in
red, then either Bluetooth is set up incorrectly or the app has insufficient permissions.
5. While holding the white `BOOTSEL` button on the Pico, plug it into your computer.
6. Your computer should recognize the Pico as an external storage device like a USB drive. Transfer the Pico binary to the Pico. As long as the Pico
is powered, the app should connect to it automatically within 30 seconds. 
### Configuring
#### Obtaining Figure Dumps
- [Skylanders Ultimate NFC Pack](https://github.com/skylandersnfc/Skylanders-Ultimate-NFC-Pack/): A GitHub repository containing a comprehensive
collection of figure dumps from each game. Avoid having multiple copies of the same figure from this pack. Otherwise, the game will treat each copy
the same, causing undesired behavior such as both copies being registered as resting despite only one being defeated.
- [SkyDumps Generator](https://skylandersnfc.github.io/SkyDumps-Generator/): A website that allows you to generate dumps with specific UIDs.
- [RPCS3](https://rpcs3.net) or [Dolphin](https://dolphin-emu.org/): These console emulators have a built-in feature that generates figure dumps.
#### Obtaining Figure Icons
There are no image size requirements for the icons. The app displays six icons per row by scaling the icons to have the same width. 
- [Skylanders Image Generator](https://skylandersnfc.github.io/Skylanders-Image-Generator/): Generates figure icons for a specific game. You can
right-click an icon and select `Save Image As` to download it.
- Drawing your own images using an image editor like [GIMP](https://www.gimp.org/) or [Paint.NET](https://paint.net/).
#### Creating Figure Groups
1. If missing, create a folder named `Figures` in the same location as the app binary.
2. Create a folder within `Figures` named after the group you wish to create.
3. Create a folder named `Dumps` and another named `Icons` within the group folder.
4. You may optionally create a directory named `Top Halves` and another named `Bottom Halves` within the group folder. These two folders must have
their own `Dumps` and `Icons` folders.
#### Adding a Figure
1. Ensure the figure dump and icon files have the same name. Differing file extensions are allowed.
2. Find the `Dumps` and `Icons` folders for the group or Swapper half to which you are assigning the figure.
3. Move the figure dump into the `Dumps` folder.
4. Move the figure icon into the `Icons` folder.
#### Removing Groups or Figures
Delete or move their corresponding dumps and icons out of the `Figures` folder.
### Playing
#### Setting Up
1. Open the app.
2. Plug the Pico into the console.

The app should automatically connect to the Pico. Ensure the location of the Pico does not disrupt the connection by maximizing its line of sight to
your computer's Bluetooth adapter.
#### Transferring Figures Between the App and the Game
Left-clicking a figure causes the app to transfer it to the game. The app displays all active figures in a gold tint. Left or right-clicking the
figure again will remove it from the game, and any modifications to the figure by the game are saved. Like the original portals, at most 16 figures
can be active at a time.

Right-clicking a figure causes it to display in a red tint. Because the game never notifies the portal when a figure is defeated or used, the red
tint is intended to help you keep track of used and defeated figures. However, you may interpret the red tint in any way you wish. Marking a figure
red is purely visual and serves no functional purpose. Left or right-clicking the figure again will remove the red tint.

Pressing the middle mouse button removes all figures from the game and red tints. This action is helpful after all figures are revived when a level
in the game ends or is restarted.

If there are too many figures to display all at once, use the scroll wheel to scroll up and down.
#### Troubleshooting
- If portal audio is stuttering, try using an external Bluetooth adapter and placing the Pico next to it. Components within your computer may be
interfering with the connection. Also, avoid putting the Pico near metal surfaces. 
- If the figure icon is blank, then the app failed to read the icon file. Ensure the icon file has a supported format like `.jpg` or `.png` and the
app has permission to read it.
- If the figure icon is displayed in a blue tint, then ensure the app has permission to read and write to the dump file.
- If the game displays an error while receiving a figure from the app, then the dump file is invalid or corrupted.
- If the app is stuck in `Scanning` mode, try holding the white `BOOTSEL` button on the Pico and plugging it into your computer. Then, download
[`nuke_universal.uf2`](https://github.com/raspberrypi/pico-sdk-prebuilts/releases/latest/download/nuke_universal.uf2) and transfer it to the Pico.
Finally, redownload the Pico binary if you deleted it and follow steps 5 and 6 in the [Installing](#installing) section.
### Uninstalling
Because the app never saves data outside the `Figures` directory, uninstalling is as simple as deleting the app binary and the `Figures` directory.
The binary stored on the Pico does not need to be deleted. It is naturally replaced when another binary is flashed into it.
## Building
Clone this repository. Then, use `build.bat` on Windows or `build.sh` on Linux and macOS to automatically fetch all build and library dependencies.
If the scripts are modified, the dependencies are automatically updated. Otherwise, the scripts skip to building the binary.
- The first script argument is required and must be `app`, `picow`, or `pico2w`.
- The second script argument is optional and represents the
[CMake build configuration](https://cmake.org/cmake/help/latest/manual/cmake-buildsystem.7.html#build-configurations). The default is `Debug`.

For example, run the following command on Linux or macOS in the root directory of this repository to install all dependencies and build the app
binary:
```bash
./build.sh app Release
```
> [!IMPORTANT]
> - On Windows, [WinGet](https://learn.microsoft.com/en-us/windows/package-manager/winget/) must be installed.
> - Only Linux distributions with the `apt`, `dnf`, or `pacman` package manager are supported.
> - On macOS, [MacPorts](https://www.macports.org/) must be installed, and `build.sh` must be executed with a recent
> [Bash](https://www.gnu.org/software/bash/) version. The preinstalled Bash version is insufficient. Also, building Pico binaries on macOS is
> unsupported.

> [!TIP]
> It is highly recommended to run the build script in a container or virtual machine to ensure it runs consistently and to avoid cluttering your
> computer with build dependencies.
## Planned Features
- Write a command or script that automatically downloads the correct app binary.
- Update the app to automatically download the correct Pico binary and flash it into the Pico.
- Automatically generate figure dumps and icons.
- Automatically detect and display figure types.
- Implement a figure search and filter system.
- Implement a figure backup system.
- Port the app to mobile devices.
- Allow mobile devices to plug into consoles and emulate the portal.
- Implement an overlay mode that makes the app easier to use on console emulators.
- Allow users to view and edit figure data.
## Resources and Tools Used
<table>
  <thead>
    <tr>
      <th>Name(s)</th>
      <th>Description and Usage</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>
        <ul>
          <li><a href="https://cppreference.com/">cppreference.com</a></li>
          <li><a href="https://cmake.org/cmake/help/latest/">CMake</a></li>
        </ul>
      </td>
      <td>Documentation for using the C++ Standard Library and generating build systems.</td>
    </tr>
    <tr>
      <td>
        <ul>
          <li><a href="https://github.com/ocornut/imgui/wiki/Image-Loading-and-Displaying-Examples">imgui/wiki/Image-Loading-and-Displaying-Examples</a></li>
          <li><a href="https://github.com/ocornut/imgui/blob/master/examples/example_sdl3_sdlrenderer3/main.cpp">imgui/examples/example_sdl3_sdlrenderer3/main.cpp</a></li>
        </ul>
      </td>
      <td>Dear ImGui code examples used to implement the app GUI.</td>
    </tr>
    <tr>
      <td><a href="https://github.com/simpleble/simpleble/tree/main/examples/simpleble">simpleble/examples/simpleble</a></td>
      <td>SimpleBLE code examples used to implement communication from the app to the Pico.</td>
    </tr>
    <tr>
      <td>
        <ul>
          <li><a href="https://marijnkneppers.dev/posts/reverse-engineering-skylanders-toys-to-life-mechanics/">Reverse engineering Skylanders' Toys-to-life mechanics by Marijn Kneppers</a></li>
          <li><a href="https://www.wireshark.org/">Wireshark</a></li>
        </ul>
      </td>
      <td>A blog post and a USB packet-capturing tool used to reverse engineer the portal USB protocol.</td>
    </tr>
    <tr>
      <td><a href="https://github.com/raspberrypi/pico-examples/tree/master/usb/device/dev_hid_composite">pico-examples/usb/device/dev_hid_composite</a></td>
      <td>TinyUSB code example used to program the Pico to follow the portal USB protocol.</td>
    </tr>
    <tr>
      <td>
        <ul>
          <li><a href="https://github.com/raspberrypi/pico-examples/tree/master/bluetooth/ble_temp_sensor">pico-examples/bluetooth/ble_temp_sensor</a></li>
          <li><a href="https://github.com/raspberrypi/pico-examples/blob/master/bluetooth/ble_secure_temp_sensor/server.c">pico-examples/bluetooth/ble_secure_temp_sensor/server.c</a></li>
          <li><a href="https://vanhunteradams.com/Pico/BLE/GATT_Server.html">Building a Bluetooth GATT Server on the Pi Pico W by V. Hunter Adams</a></li>
        </ul>
      </td>
      <td>BTstack code examples and a blog post used to implement communication from the Pico to the app.</td>
    </tr>
    <tr>
      <td><a href="https://github.com/raspberrypi/pico-examples/blob/master/multicore/hello_multicore/multicore.c">pico-examples/multicore/hello_multicore/multicore.c</a></td>
      <td>PicoSDK code example that demonstrates how to call functions on separate Pico CPU cores.</td>
    </tr>
    <tr>
      <td>
        <ul>
          <li><a href="https://www.gnu.org/software/bash/manual/bash.html">Bash Reference Manual</a></li>
          <li><a href="https://learn.microsoft.com/en-us/visualstudio/install/use-command-line-parameters-to-install-visual-studio?view=visualstudio">Use command-line parameters to install, update, and manage Visual Studio</a></li>
          <li><a href="https://tutorialreference.com/batch-scripting">Learn Batch Scripting on Tutorial Reference</a></li>
        </ul>
      </td>
      <td>Documentation and tutorials used to write the build scripts.</td>
    </tr>
    <tr>
      <td><a href="https://docs.github.com/en/actions">GitHub Actions documentation</a></td>
      <td>Documentation used to automatically build and upload binaries to a release page after pushing code to the main branch.</td>
    </tr>
    <tr>
      <td><a href="https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements">HTML elements reference</a></td>
      <td>Documentation used to format tables in this document in ways unsupported by Markdown.</td>
    </tr>
  </tbody>
</table>

## Credits
<table>
  <thead>
    <tr>
      <th>Name</th>
      <th>License</th>
      <th>Usage</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><a href="https://github.com/ocornut/imgui">Dear ImGui</a></td>
      <td><a href="https://github.com/ocornut/imgui/blob/master/LICENSE.txt">MIT License</a></td>
      <td rowspan=4>Libraries for the app.</td>
    </tr>
    <tr>
      <td><a href="https://github.com/libsdl-org/SDL">SDL</a></td>
      <td><a href="https://github.com/libsdl-org/SDL/blob/main/LICENSE.txt">zlib License</a></td>
    </tr>
    <tr>
      <td><a href="https://github.com/nothings/stb/blob/master/stb_image.h">stb_image</a></td>
      <td><a href="https://github.com/nothings/stb/blob/2c980bb59875b0d32144a71867fbdebb2f77cd20/stb_image.h#L7952">MIT License</a></td>
    </tr>
    <tr>
      <td><a href="https://github.com/simpleble/simpleble">SimpleBLE</a></td>
      <td><a href="https://github.com/simpleble/simpleble/blob/main/LICENSE.md">Business Source License 1.1</a></td>
    </tr>
    <tr>
      <td><a href="https://github.com/somefreefonts/techna-sans">Techna Sans Font</a></td>
      <td><a href="https://github.com/somefreefonts/techna-sans/blob/master/LICENSE.txt">SIL Open Font License 1.1</a></td>
      <td>Font for the app, which is embedded in <a href="app/src/Font.cppm">Font.cppm</a>.</td>
    </tr>
    <tr>
        <td><a href="https://github.com/raspberrypi/pico-sdk">Raspberry Pi Pico SDK</a></td>
        <td><a href="https://github.com/raspberrypi/pico-sdk/blob/master/LICENSE.TXT">BSD 3-Clause License</a></td>
        <td rowspan=4>Libraries for the Pico.</td>
    </tr>
    <tr>
        <td><a href="https://github.com/hathach/tinyusb">TinyUSB</a></td>
        <td><a href="https://github.com/hathach/tinyusb/blob/master/LICENSE">MIT License</a></td>
    </tr>
    <tr>
        <td><a href="https://github.com/bluekitchen/btstack">BTstack</a></td>
        <td><a href="https://github.com/bluekitchen/btstack/blob/master/LICENSE">Custom</a></td>
    </tr>
    <tr>
        <td><a href="https://github.com/georgerobotics/cyw43-driver">CYW43xx WiFi/BT SoC driver</a></td>
        <td><a href="https://github.com/georgerobotics/cyw43-driver/blob/main/LICENSE">MIT License</a></td>
    </tr>
    <tr>
        <td><a href="https://github.com/raspberrypi/pico-examples">Raspberry Pi Pico SDK Examples</a></td>
        <td><a href="https://github.com/raspberrypi/pico-examples/blob/master/LICENSE.TXT">BSD 3-Clause License</a></td>
        <td>Copied configuration files for the Pico: <a href="pico/config/btstack_config.h">btstack_config.h</a> and <a href="pico/config/tusb_config.h">tusb_config.h</a>.</td>
    </tr>
  </tbody>
</table>

## Legal
This project is a non-commercial, fan-made creation designed for entertainment and educational purposes only. It is not approved by Activision
Publishing, Inc. or any of its current or former affiliated companies. All rights are reserved to their respective owners.

This repository does not contain any copyrighted images or assets from the Skylanders franchise, or any proprietary information like encryption keys
or code. Also, no proprietary code was decompiled or reverse-engineered to develop this project. Because the true implementation of the Skylanders
portal is unknown, this project strictly follows a [clean-room design](https://en.wikipedia.org/wiki/Clean-room_design), and is protected by the
legal precedent established in
[Sony Computer Entertainment v. Connectix Corporation](https://en.wikipedia.org/wiki/Sony_Computer_Entertainment,_Inc._v._Connectix_Corp.).
