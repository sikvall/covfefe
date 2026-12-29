PREFIX ?= /usr/local
MANDIR ?= $(PREFIX)/share/man/man7
SOURCE = coffee.md
MANPAGE = coffee.7

HAS_GROPS   := $(shell command -v grops 2>/dev/null)
HAS_GROPDF  := $(shell command -v gropdf 2>/dev/null)
HAS_PS2PDF  := $(shell command -v ps2pdf 2>/dev/null)
HAS_GROHTML := $(shell command -v grohtml 2>/dev/null)
HAS_PANDOC  := $(shell command -v pandoc 2>/dev/null)

FORMATS := man txt
ifneq ($(HAS_GROPS),)
FORMATS += ps
endif
ifneq ($(HAS_GROPDF)$(if $(HAS_GROPS),$(HAS_PS2PDF)),)
FORMATS += pdf
endif
ifneq ($(HAS_GROHTML)$(HAS_PANDOC),)
FORMATS += html
endif

.PHONY: view all check man txt ps pdf html install uninstall clean distclean

view: $(MANPAGE)
	man -l $(MANPAGE)

all: $(FORMATS)
	@echo "Built available formats: $(FORMATS)"
	man -l $(MANPAGE)

check: $(MANPAGE)
	@out=$$(groff -ww -t -man -Tutf8 $(MANPAGE) 2>&1 >/dev/null); \
		if [ -n "$$out" ]; then echo "$$out"; exit 1; fi
	@out=$$(groff -ww -t -man -Tascii $(MANPAGE) 2>&1 >/dev/null); \
		if [ -n "$$out" ]; then echo "$$out"; exit 1; fi
	@echo "OK: $(MANPAGE) passed groff UTF-8 and ASCII checks with zero warnings."

man: $(MANPAGE)
txt: $(MANPAGE).txt
ps: $(MANPAGE).ps
pdf: $(MANPAGE).pdf
html: $(MANPAGE).html

$(MANPAGE): $(SOURCE)
	@if ! command -v pandoc >/dev/null 2>&1; then \
		echo "Error: install pandoc to generate $(MANPAGE) from $(SOURCE)." >&2; \
		exit 1; \
	fi
	pandoc -s -f markdown -t man --wrap=none $(SOURCE) | awk '\
		/^\.TS$$/{t=1; print; next} \
		/^\.TE$$/{t=0; print; next} \
		!t{print; next} \
		/^T\{$$/{in_cell=1; buf=""; next} \
		/^T\}@T\{$$/{buf=buf "@"; next} \
		/^T\}$$/{print buf; in_cell=0; buf=""; next} \
		in_cell{if (buf=="" || substr(buf,length(buf),1)=="@") buf=buf $$0; else buf=buf " " $$0; next} \
		{print}' > $@
	@echo "Generated $@ from $(SOURCE)"

$(MANPAGE).txt: $(MANPAGE)
	groff -t -man -Tutf8 $(MANPAGE) | col -bx > $@
	@echo "Rendered $@"

$(MANPAGE).ps: $(MANPAGE)
	groff -t -man -Tps $(MANPAGE) > $@
	@echo "Rendered $@"

$(MANPAGE).pdf: $(MANPAGE)
	@if command -v gropdf >/dev/null 2>&1; then \
		groff -t -man -Tpdf $(MANPAGE) > $@; \
	elif command -v grops >/dev/null 2>&1 && command -v ps2pdf >/dev/null 2>&1; then \
		groff -t -man -Tps $(MANPAGE) | ps2pdf - $@; \
	else \
		echo "Error: install gropdf (groff) or grops+ps2pdf (ghostscript) to build PDF." >&2; \
		exit 1; \
	fi
	@echo "Rendered $@"

$(MANPAGE).html: $(SOURCE) $(MANPAGE)
	@if command -v grohtml >/dev/null 2>&1; then \
		groff -t -man -Thtml $(MANPAGE) > $@; \
	elif command -v pandoc >/dev/null 2>&1; then \
		pandoc -s -f markdown -t html --metadata title="COFFEE(7)" $(SOURCE) -o $@; \
	else \
		echo "Error: install grohtml (groff) or pandoc to build HTML." >&2; \
		exit 1; \
	fi
	@echo "Rendered $@"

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

distclean: clean
	rm -f $(MANPAGE)
