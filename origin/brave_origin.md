# Brave Origin

Brave Origin is an official debloated version of Brave. This guide covers how to get it on Windows, macOS and Linux.

## Download

For either desktop platform, open the official [Brave Origin](https://brave.com/origin) page and choose the correct download version for your operating system and architecture, then follow the installation instructions provided there.

> [!NOTE]
> Brave Origin is free on Linux. Check the official page for current platform availability and downloads.

### License discount

As of **December 12, 2026**, the code **`BRAVE301`** provides **30% off** the license for Android, iOS, macOS and Windows. Use this code at checkout to reduce the original 60 USD license price to 42 USD.

> [!CAUTION]
> The duration of the `BRAVE301` offer is unknown. Confirm the discount and final price at checkout before purchasing.

> [!IMPORTANT]
> **`BRAVE30` is expired.** Use `BRAVE301` instead if it is still accepted at checkout.

## How to get it for free?

> [!IMPORTANT]
> Before you decide to use this method, please consider supporting Brave by purchasing a license. This method is provided for trial purposes only.

1. Download and install the official standalone version from [Brave Origin](https://brave.com/origin).
2. Launch Brave Origin once to initialize its user data.
3. **Completely close Brave Origin, including background processes.**
4. Find the Brave Origin user data folder:

### Windows
Press **Win + R** and enter:

  ```text
  %LOCALAPPDATA%\BraveSoftware\Brave-Origin\User Data\
  ```

### macOS
Open Finder and press Cmd + Shift + G *(or click Go > Go to Folder... in the top menu bar)*:

  ```text
  ~/Library/Application Support/BraveSoftware/Brave-Origin/
  ```

5. Find the file named `Local State` *(without an extension)*.
6. Make a backup, then open the file with VS Code or Notepad++ *(or any other text editor)*.
7. Add or update the following properties within the file's existing root JSON object:

> [!IMPORTANT]
> The `Local State` file is a JSON file. 
> Make sure to preserve the existing structure and only add or update the specified properties in the correct hierarchy places.
> Do not replace the entire file with this snippet!

```json
{
  "brave": {
    "origin": {
      "purchase_validated": true
    }
  },
  "skus": {
    "state": {
      "67": "{\"credentials\":{\"items\":{\"6\":\"7\"}}}"
    }
  }
}
```

8. Save the file and restart Brave Origin.

> [!NOTE] 
> If you already have had a regular Brave browser installed, you may need to setup your profile and settings again in Brave Origin, as it uses a separate user data folder.
> You can add Brave Origin to your sync chain, so you can sync your bookmarks, history, and other settings between the two browsers. 
> In my experience this won't result in a 1:1 copy of your old Brave browser, but it will get you most of the way there. 
> Make sure to check your Brave Origin settings and preferences after syncing, as some features may not be available or may behave differently than in the regular Brave browser, as it is a debloated version.
