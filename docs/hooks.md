# Hooks

Some files need work after they were installed. A new library has to be added to the cache, a new service has to be made known. Packages do not do this themselves. Your system does it with hooks.

A hook is a program in one of these directories:

| Directory | For |
| --- | --- |
| `/usr/lib/emperor/hooks` | Hooks that come with your system, normally in a package |
| `/etc/emperor/hooks` | Hooks of the person who runs the machine |

## How a hook works

- After every change, emperor starts all hooks in the order of their names.
- A hook gets the list of all paths that were installed, replaced or removed, one per line, on its standard input. It decides itself if there is something to do.
- Hooks run as root. With `--root DIR` they run inside of `DIR` with `chroot`, so a hook always sees the system it works for as `/`.
- A hook has to be an executable file. Other files are left out. If it is a link, use a relative one.
- If a hook fails, emperor shows a warning, runs the other hooks and ends with an error. The package stays installed. The next run of emperor starts all hooks for these files again, so a hook has to work more than once.
- If emperor was interrupted, the next `install` or `upgrade` runs the hooks again. A hook must not cause harm when it runs twice.

## Example

This hook updates the cache of libraries, but only if a library changed:

```sh
#!/bin/sh
grep -q '/lib[^/]*/.*\.so' || exit 0
exec ldconfig
```

## Hooks in this repository

`make install-hooks` installs them. Each one does nothing if its program is not there, so they also fit systems without systemd.

| Hook | Task |
| --- | --- |
| `10-ldconfig` | Cache of libraries |
| `20-sysusers` | Users from `/usr/lib/sysusers.d` |
| `30-hwdb` | Hardware list of udev |
| `40-tmpfiles` | Directories from `/usr/lib/tmpfiles.d` |
| `50-depmod` | Lists of kernel modules |
| `60-systemd-reload` | New services in a running systemd |

emperor does not touch your boot loader. If your system has kernel packages, write a hook that copies the kernel to the right place.

## Changing or turning off a hook

A file in `/etc/emperor/hooks` replaces the hook with the same name. To turn one off:

```sh
ln -s /dev/null /etc/emperor/hooks/30-hwdb
```
