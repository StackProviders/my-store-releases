# My Store — releases

Download builds of the **My Store** Android app.

Every build is published on the [Releases](../../releases) page. The app also
updates itself: open **More → Check for updates**.

## Which file do I want?

| File | For |
| --- | --- |
| `my-store-<version>-arm64-v8a.apk` | Almost every phone made since ~2017 |
| `my-store-<version>-armeabi-v7a.apk` | Older 32-bit phones |
| `my-store-<version>-universal.apk` | Works everywhere, but a larger download |
| `my-store-<version>-windows-x64-setup.exe` | Windows installer |
| `my-store-<version>-windows-x64.zip` | Windows, no installer |

Installing an APK outside Google Play means allowing your browser or file
manager to install unknown apps once. Updates only install over an existing
copy when both are signed with the same key, so always take APKs from here.

`*-symbols.zip` holds debug symbols for crash reports. It is not an app build.

## Source

The app's source is in a separate private repository. This repo hosts the release
files and the workflow that builds and publishes them.
