PREFIX = /usr
SYSCONFDIR = /etc

all:

install:
	install -d $(DESTDIR)$(PREFIX)/bin $(DESTDIR)$(SYSCONFDIR)/emperor/keys
	install -m 755 emperor emperor-build emperor-index $(DESTDIR)$(PREFIX)/bin

install-hooks:
	install -d $(DESTDIR)/usr/lib/emperor/hooks
	install -m 755 hooks/* $(DESTDIR)/usr/lib/emperor/hooks

install-doc:
	install -d $(DESTDIR)$(PREFIX)/share/man/man1 $(DESTDIR)$(PREFIX)/share/man/man8
	install -m 644 man/*.1 $(DESTDIR)$(PREFIX)/share/man/man1
	install -m 644 man/*.8 $(DESTDIR)$(PREFIX)/share/man/man8

install-completion:
	install -d $(DESTDIR)$(PREFIX)/share/bash-completion/completions
	install -m 644 completion/emperor.bash $(DESTDIR)$(PREFIX)/share/bash-completion/completions/emperor
	install -d $(DESTDIR)$(PREFIX)/share/zsh/site-functions
	install -m 644 completion/_emperor $(DESTDIR)$(PREFIX)/share/zsh/site-functions
	install -d $(DESTDIR)$(PREFIX)/share/fish/vendor_completions.d
	install -m 644 completion/emperor.fish $(DESTDIR)$(PREFIX)/share/fish/vendor_completions.d

install-systemd:
	install -d $(DESTDIR)/usr/lib/systemd/system
	install -m 644 systemd/* $(DESTDIR)/usr/lib/systemd/system
	sed -i 's|/usr/bin/emperor|$(PREFIX)/bin/emperor|' $(DESTDIR)/usr/lib/systemd/system/emperor-upgrade.service

check:
	sh tests/test.sh
	bash tests/completion.bash

.PHONY: all install install-hooks install-doc install-completion install-systemd check
