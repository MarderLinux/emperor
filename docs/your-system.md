# Using emperor in your own system

This page is for people who build a Linux system themselves, for example with [Linux From Scratch](https://www.linuxfromscratch.org/), and want to install and update it with packages.

> **Do not use emperor on Debian, Fedora, Arch or another finished distribution.** They have a package manager already, and two of them would overwrite each other's files.

## What you need

- A shell as `/bin/sh`, and bash for building
- coreutils, findutils and tar from GNU
- awk, grep, sed, curl, zstd, `flock` from util-linux
- OpenSSL 3 or newer
- `strip` from binutils and a compiler, only for building

## 1. Install emperor

```sh
sudo make install install-hooks
```

`sudo make install-doc` adds the manual pages, and `sudo make install-completion` completes commands and names of packages with the Tab key in bash, zsh and fish.

With systemd, `sudo make install-systemd` adds a timer that installs updates every night. It is off until you run `sudo systemctl enable --now emperor-upgrade.timer`.

To put emperor into a package of its own, use `make DESTDIR="$1" install install-hooks` in the build script.

## 2. Create a key

```sh
openssl genpkey -algorithm ed25519 -out my.key
openssl pkey -in my.key -pubout -out my.pem
```

Keep `my.key` secret and make a copy in a safe place. Whoever has it can give your machines any package. `my.pem` goes to every machine, into `/etc/emperor/keys`.

## 3. Build packages

[recipes.md](recipes.md) explains recipes. For every recipe:

```sh
emperor-build recipes/NAME packages
```

Begin with a package for the basic directories and links of your system. It needs the file `layout`, because `emperor-build` refuses directories such as `/bin` otherwise.

Mark packages that the system cannot live without with the file `essential`.

## 4. Sign the repository

```sh
emperor-index packages stable x86_64 my.key
```

The directory `packages` is now a repository. Copy it to any web server, or use it from the disk.

## 5. Tell the machines

`/etc/emperor/emperor.conf`:

```
channel=stable
server=https://example.org/{channel}/{arch}
```

`{channel}` and `{arch}` are replaced. `file:///srv/packages` works too.

## 6. Install

A new system in an empty directory, which can be a mounted disk. The key and the settings have to be in this directory first:

```sh
sudo emperor --root /mnt update
sudo emperor --root /mnt install NAME...
```

On a system that is running already, the files exist but belong to no package. emperor refuses to replace them. If the package really contains what is on the disk, take the files over:

```sh
sudo emperor update
sudo emperor --overwrite install NAME
```

This replaces the files without a copy of the old ones. Make a backup first, and try it in a virtual machine.

## Kernels

If a package contains `/usr/lib/modules/VERSION/vmlinuz`, emperor keeps the modules of the version before until the next kernel update. The computer can then still start with the previous kernel. Copying the kernel to your boot loader is the task of a [hook](hooks.md).
