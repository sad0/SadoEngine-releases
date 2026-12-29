# How to install Sado Engine

It takes about two minutes. You need your own copy of **Baldur's Gate: Enhanced Edition** or **Baldur's Gate II: Enhanced Edition** (Steam,
GOG or Beamdog), installed on this computer. We test with version 2.7.3. Your game is only read, never changed.

## Windows 10 or 11
1. Open the [download page](https://github.com/sad0/SadoEngine-releases/releases/latest) and, under "Assets", download the file that ends in
   **`windows-x64.zip`**.
2. Right-click the file, choose **Extract All**, and pick a new folder, for example `C:\Games`. Do not start the program from inside the
   zip, and do not put it into the game's folder.
3. Open the folder **Sado Engine** and double-click **`sado-engine.exe`**.
4. Windows may say "Windows protected your PC", because the program is not signed. Click **More info**, then **Run anyway**.

## Linux
1. Open the [download page](https://github.com/sad0/SadoEngine-releases/releases/latest) and download the file that ends in
   **`linux-x64.tar.gz`**.
2. Unpack it into a folder of your own, not the game's, and start it:
   ```
   tar xzf SadoEngine-*-linux-x64.tar.gz
   cd "Sado Engine"
   ./sado-engine
   ```
It needs Vulkan and glibc 2.39 or newer (Ubuntu 24.04, Fedora 40, or any current Arch).

## The first start
1. Sado Engine looks for your games by itself. **Pick one from the list** and press **Play**.
2. If it is not there, paste the path of the game's folder with **Ctrl+V**, or find it in the list of folders. It is the folder that
   holds the file `chitin.key`.
3. On the title screen, choose **New game**. On the setup page, take **Balanced**: it is the profile we test most.

Please begin with Baldur's Gate 1, the part we tested most.

## Good to know
- Keep everything that is in the folder together: the program needs `gui` and `camp` beside it.
- Your saves are in `Documents/Sado Engine`. Those of the original game are not touched.
- **To update**: the title screen tells you when there is a new version. One click fetches it and restarts.
- **To remove it**: delete the folder you unpacked, and `Documents/Sado Engine` if you do not want the saves.

## It does not start?
1. Update your graphics driver. Windows needs DirectX 12 or Vulkan, Linux needs Vulkan.
2. Check that you unpacked the whole archive.
3. Still nothing? Send us the newest file of `Documents/Sado Engine/logs`, with your Windows or Linux version and your graphics card.

If the game runs but something is wrong, press **B** in the game and send us the file it makes.
