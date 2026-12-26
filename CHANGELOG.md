# Changes

## 0.1.0 (in development)

The first version as a project of its own. Compared to the emperor inside of MothLinuxServer:

- Hooks decide what happens after an installation. Before, these steps were built in.
- Packages end with `.emperor.tar.zst`. The tools are called `emperor-build` and `emperor-index`.
- Channels can have any name.
- `emperor history` shows what was installed, changed and removed, and when.
- Every package contains the licence texts of its source.
- `emperor --version`
- A server can have its packages in several places, a release on GitHub only holds 1000 files.
- `emperor check` without root rights names files it cannot read instead of calling them missing.
- `emperor owns` finds files in the root directory.
- `OPTIONS` and `REFUSED` adapt `emperor-build` to systems with another layout.
- An upgrade that follows an interrupted one no longer leaves files of the version in between.
- `emperor update` tries again for a moment when the server is being updated and the index is missing or does not match its signature yet.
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
- Ctrl+C, a closed terminal or a shutdown no longer stops emperor while it exchanges files.
- `emperor channel` works without a settings file and with one that has no last line break.
- A timer for systemd installs updates every night, if you turn it on.
- `MIRROR` names an address with copies of the sources, for downloads that have disappeared or changed.
- Manual pages for all three programs.
- Completion for bash, zsh and fish.
