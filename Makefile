PREFIX = /usr
SYSCONFDIR = /etc

all:

install:
	install -d $(DESTDIR)$(PREFIX)/bin $(DESTDIR)$(SYSCONFDIR)/emperor/keys
	install -m 755 emperor emperor-build emperor-index $(DESTDIR)$(PREFIX)/bin

install-hooks:
	install -d $(DESTDIR)/usr/lib/emperor/hooks
	install -m 755 hooks/* $(DESTDIR)/usr/lib/emperor/hooks

install-systemd:
	install -d $(DESTDIR)/usr/lib/systemd/system
	install -m 644 systemd/* $(DESTDIR)/usr/lib/systemd/system
	sed -i 's|/usr/bin/emperor|$(PREFIX)/bin/emperor|' $(DESTDIR)/usr/lib/systemd/system/emperor-upgrade.service

source:
	$(MAKE) -C source

check:
	sh tests/test.sh

.PHONY: all install install-hooks install-systemd source check
