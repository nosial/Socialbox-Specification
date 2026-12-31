BIKESHED ?= pipx run bikeshed
SOURCE ?= index.bs
OUTPUT ?= index.html
PORT ?= 8000

.PHONY: all spec check watch serve update clean install help

all: spec

spec:
	@mkdir -p $(dir $(OUTPUT))
	$(BIKESHED) spec $(SOURCE) $(OUTPUT)

# Bikeshed only fails on fatal errors by default; this also fails on broken links.
check:
	@mkdir -p $(dir $(OUTPUT))
	$(BIKESHED) --die-on=link-error spec $(SOURCE) $(OUTPUT)

watch:
	$(BIKESHED) watch $(SOURCE) $(OUTPUT)

serve:
	$(BIKESHED) serve --localhost --port $(PORT) $(SOURCE) $(OUTPUT)

update:
	$(BIKESHED) update

clean:
	rm -f $(OUTPUT)

install:
	pipx install bikeshed

help:
	@echo "Targets:"
	@echo "  spec     build the specification ($(SOURCE) -> $(OUTPUT)) (default)"
	@echo "  check    build, failing on fatal errors and broken links"
	@echo "  watch    rebuild on every change"
	@echo "  serve    rebuild on every change and serve at http://localhost:$(PORT)/"
	@echo "  update   refresh Bikeshed specification data"
	@echo "  clean    remove $(OUTPUT)"
	@echo "  install  install Bikeshed via pipx"
	@echo ""
	@echo "Variables: BIKESHED, SOURCE, OUTPUT, PORT"
