# emperor

A small package manager for your own Linux distribution: signed binary packages, dependencies and channels, written in shell.

> **Status: early development.** emperor passes its tests, and the version inside of [MothLinuxServer](https://github.com/MothLinuxServer/MothLinuxServer) that it comes from installs that system in virtual machines. It has not run on many real computers yet. The format of packages can still change. Try it in a virtual machine first.

Three scripts do everything:

| Script | Task |
| --- | --- |
| `emperor` | Installs, upgrades and removes packages |
| `emperor-build` | Builds a package from a recipe |
| `emperor-index` | Writes and signs the index of a repository |

## Is it for you?

**Yes**, if you build a Linux system yourself, for example with Linux From Scratch, and want packages and updates without writing the tools for that.

**No**, if you use Debian, Fedora, Arch or another finished distribution. They have a package manager, and emperor would get in its way.

## Try it

The demo builds two packages, signs a repository and installs from it. It needs root, but only works in a temporary directory:

```sh
git clone https://github.com/MothLinuxServer/emperor
cd emperor
sudo sh example/demo.sh
```

## What it looks like

```sh
emperor update             # fetch the current package index
emperor upgrade            # upgrade everything
emperor install NAME       # install with all dependencies
emperor remove NAME
emperor autoremove         # remove dependencies nobody needs any more
emperor search TEXT
emperor check              # find changed or missing files
emperor history            # what was changed, and when
emperor channel NAME       # follow another channel
```

`emperor --help` lists all commands and options.

## What it takes care of

- The index is signed with Ed25519 and contains the SHA-256 checksum of every package. Nothing is unpacked before both are verified.
- An index for another channel or processor type, or one older than the known one, is refused.
- All packages are unpacked and checked for conflicts before the first file of the system changes.
- Each file is replaced in one step, so a program is either old or new. Running the same command again completes an interrupted installation.
- Settings in `/etc` that were changed on the machine stay as they are. The new version is next to them and ends with `.new`.
- Packages contain no scripts of their own. What has to happen after an installation is decided by the [hooks](docs/hooks.md) of your system.

emperor follows its channel exactly. If the channel contains an older version than the one installed, `upgrade` installs the older version.

## What it does not do

- Requirements for certain versions. A package needs another one, not a certain version of it. Build packages of one channel together.
- Choosing between packages that offer the same thing.
- Undoing an upgrade by itself.

## Building packages from source

The directory [source](source) holds a second emperor, written in C. It downloads the source code of a program, builds it on your computer and installs it. It comes with recipes for a small system with musl, from the compiler to the kernel. `make source` compiles it.

The two do not share a database or recipes yet. Use one of them per system.

## Documentation

- [Using emperor in your own system](docs/your-system.md)
- [Writing recipes](docs/recipes.md)
- [Hooks](docs/hooks.md)

## Tests

```sh
sudo make check
```

The tests only work in a temporary directory.

## Origin

emperor is developed for [MothLinuxServer](https://github.com/MothLinuxServer/MothLinuxServer). The name and the first idea come from [MothLinux](https://github.com/mothlinux2/mothlinux), which has its own, separate emperor. Their packages do not fit together.

## License

MIT, see [LICENSE](LICENSE).
