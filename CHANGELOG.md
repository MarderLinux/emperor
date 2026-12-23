# Changes

## 0.1.0 (in development)

- `source/` holds the emperor in C that builds packages from source, with its recipes, taken from [MothLinux](https://github.com/mothlinux2/mothlinux).

The first version as a project of its own. Compared to the emperor inside of MothLinuxServer:

- Hooks decide what happens after an installation. Before, these steps were built in.
- Packages end with `.emperor.tar.zst`. The tools are called `emperor-build` and `emperor-index`.
- Channels can have any name.
- `emperor history` shows what was installed, changed and removed, and when.
- `emperor --version`
- `OPTIONS` and `REFUSED` adapt `emperor-build` to systems with another layout.
- An upgrade that follows an interrupted one no longer leaves files of the version in between.
- `--root` with an empty name is refused, and removing never deletes files outside of it.
- Answering no no longer changes the mark of a dependency.
- Options work before and after the command. Words that a command does not need are an error.
- `emperor upgrade` finishes a first installation that was interrupted, and `emperor remove` can remove it.
- A hook that fails is tried again by the next run.
- After a change of the channel, emperor asks for an update instead of using the old index.
- The variables of a recipe no longer reach the Makefiles of the programs.
- A download with a wrong checksum is not kept.
- Packages keep the capabilities of files. This needs GNU tar, and for building also `getcap` and `setcap`.
- A download that stands still for a minute is given up.
- A timer for systemd installs updates every night, if you turn it on.
