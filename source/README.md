# emperor for packages from source

This emperor is written in C and builds every package on your computer: download, check the checksum, build, install. It has no dependencies between packages yet.

The programs expect this directory at `/moth`:

```sh
sudo cp -R source /moth
cd /moth
sudo make
sudo env PATH="/moth/bin:$PATH" emperor install hello
```

The programs call each other, so `/moth/bin` has to be in `PATH`. Packages go to `/moth/root`. `EMPEROR_ROOT=/` installs them into the running system instead, so only use it inside of a system that was built this way.

| Path | Content |
| --- | --- |
| `src` | The programs |
| `repo` | The recipes: `version`, `build`, `sources` and `checksums` |
| `bin/moth-enter` | Opens a shell in `/moth/root` |

## Origin

The code and the recipes come from [MothLinux](https://github.com/mothlinux2/mothlinux) by Yurryurr2, commit 57170d9, under the MIT license, see [LICENSE](LICENSE). The name and the logo of MothLinux are not part of this copy.
