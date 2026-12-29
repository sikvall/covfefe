PREFIX ?= /usr/local
MANDIR ?= $(PREFIX)/share/man/man7
MANPAGE = coffee.7

.PHONY: view check txt install uninstall clean

view: $(MANPAGE)
	man -l $(MANPAGE)

check: $(MANPAGE)
	@out=$$(groff -ww -t -man -Tutf8 $(MANPAGE) 2>&1 >/dev/null); \
		if [ -n "$$out" ]; then echo "$$out"; exit 1; fi
	@out=$$(groff -ww -t -man -Tascii $(MANPAGE) 2>&1 >/dev/null); \
		if [ -n "$$out" ]; then echo "$$out"; exit 1; fi
	@echo "OK: $(MANPAGE) passed groff UTF-8 and ASCII checks with zero warnings."

txt: $(MANPAGE)
	groff -t -man -Tutf8 $(MANPAGE) | col -bx > $(MANPAGE).txt
	@echo "Rendered $(MANPAGE).txt"

install: $(MANPAGE)
	install -d $(DESTDIR)$(MANDIR)
	gzip -cn $(MANPAGE) > $(DESTDIR)$(MANDIR)/$(MANPAGE).gz
	chmod 644 $(DESTDIR)$(MANDIR)/$(MANPAGE).gz
	@echo "Installed $(DESTDIR)$(MANDIR)/$(MANPAGE).gz"

uninstall:
	rm -f $(DESTDIR)$(MANDIR)/$(MANPAGE).gz
	@echo "Removed $(DESTDIR)$(MANDIR)/$(MANPAGE).gz"

clean:
	rm -f $(MANPAGE).txt
