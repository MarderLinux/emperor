# Changes

## 0.1.0 (in development)

The first version as a project of its own. Compared to the emperor inside of MothLinuxServer:

- Hooks decide what happens after an installation. Before, these steps were built in.
- Packages end with `.emperor.tar.zst`. The tools are called `emperor-build` and `emperor-index`.
- Channels can have any name.
- `emperor history` shows what was installed, changed and removed, and when.
- `emperor --version`
- `OPTIONS` and `REFUSED` adapt `emperor-build` to systems with another layout.
- A timer for systemd installs updates every night, if you turn it on.
