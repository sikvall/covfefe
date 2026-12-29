PREFIX ?= /usr/local
MANDIR ?= $(PREFIX)/share/man/man7
MANPAGE = coffee.7

.PHONY: view check txt ps pdf html install uninstall clean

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

ps: $(MANPAGE)
	groff -t -man -Tps $(MANPAGE) > $(MANPAGE).ps
	@echo "Rendered $(MANPAGE).ps"

pdf: $(MANPAGE)
	@if command -v gropdf >/dev/null 2>&1; then \
		groff -t -man -Tpdf $(MANPAGE) > $(MANPAGE).pdf; \
	elif command -v ps2pdf >/dev/null 2>&1; then \
		groff -t -man -Tps $(MANPAGE) | ps2pdf - $(MANPAGE).pdf; \
	else \
		echo "Error: install gropdf (groff) or ps2pdf (ghostscript) to build PDF." >&2; \
		exit 1; \
	fi
	@echo "Rendered $(MANPAGE).pdf"

html: $(MANPAGE)
	@if command -v grohtml >/dev/null 2>&1; then \
		groff -t -man -Thtml $(MANPAGE) > $(MANPAGE).html; \
	elif command -v pandoc >/dev/null 2>&1; then \
		pandoc -s -f man -t html --metadata title="COFFEE(7)" $(MANPAGE) -o $(MANPAGE).html; \
	else \
		echo "Error: install grohtml (groff) or pandoc to build HTML." >&2; \
		exit 1; \
	fi
	@echo "Rendered $(MANPAGE).html"

install: $(MANPAGE)
	install -d $(DESTDIR)$(MANDIR)
	gzip -cn $(MANPAGE) > $(DESTDIR)$(MANDIR)/$(MANPAGE).gz
	chmod 644 $(DESTDIR)$(MANDIR)/$(MANPAGE).gz
	@echo "Installed $(DESTDIR)$(MANDIR)/$(MANPAGE).gz"

uninstall:
	rm -f $(DESTDIR)$(MANDIR)/$(MANPAGE).gz
	@echo "Removed $(DESTDIR)$(MANDIR)/$(MANPAGE).gz"

clean:
	rm -f $(MANPAGE).txt $(MANPAGE).ps $(MANPAGE).pdf $(MANPAGE).html
