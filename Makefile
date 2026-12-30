####################################################################################################
# Configuration
####################################################################################################

BUILD = build
MAKEFILE = Makefile
OUTPUT_FILENAME = book
OUTPUT_FILENAME_HTML = index
METADATA = metadata.yml
CHAPTERS = $(sort $(wildcard chapters/*.md))
TOC = --toc --toc-depth 2
CHAPTER_TOC = --toc --toc-depth 3
METADATA_ARGS = --metadata-file $(METADATA)
IMAGES = $(shell find images -type f)
TEMPLATES = $(shell find templates/ -type f)
COVER_IMAGE = images/cover.png
BIBLIOGRAPHY = --bibliography=chapters/bib.bib --citeproc --csl=templates/ieee.csl

# Concatenate all chapters for whole-book builds while stripping per-chapter YAML frontmatter
CONTENT = awk 'FNR==1 { if (NR!=1) print "\n"; in_yaml = ($$0 == "---"); if (in_yaml) next } in_yaml { if ($$0 == "---") { in_yaml = 0; next } next } { print }' $(CHAPTERS)
# Rewrite web chapter links (/c/*.html) into internal Pandoc anchors for whole-book builds (PDF/EPUB/DOCX)
CONTENT_FILTERS = python3 scripts/rewrite_links.py

# Enable pandoc-crossref automatically if installed
HAS_CROSSREF := $(shell command -v pandoc-crossref 2>/dev/null)
ifdef HAS_CROSSREF
FILTER_ARGS = --filter pandoc-crossref
else
FILTER_ARGS =
endif

PANDOC_COMMAND = pandoc

# Shared arguments
BOOK_ARGS = $(TOC) $(METADATA_ARGS) $(FILTER_ARGS) $(BIBLIOGRAPHY)
CHAPTER_ARGS = $(CHAPTER_TOC) $(METADATA_ARGS) $(FILTER_ARGS) $(BIBLIOGRAPHY)

# Per-format options
DOCX_ARGS = --standalone --reference-doc templates/docx.docx
EPUB_ARGS = --template templates/epub.html --epub-cover-image $(COVER_IMAGE)
HTML_ARGS = --template templates/html.html --standalone --to html5 --math-method=mathjax
CHAPTER_HTML_ARGS = --template templates/chapter.html --standalone --to html5 --math-method=mathjax
PDF_ARGS = --template templates/pdf.latex --pdf-engine xelatex

# Nested HTML outputs
NESTED_HTML_DIR = $(BUILD)/html/c
CHAPTER_HTMLS = $(patsubst chapters/%.md,$(NESTED_HTML_DIR)/%.html,$(CHAPTERS))

# Dependencies
BASE_DEPENDENCIES = $(MAKEFILE) $(CHAPTERS) $(METADATA) $(IMAGES) $(TEMPLATES)

MKDIR_CMD = mkdir -p
RMDIR_CMD = rm -rf

####################################################################################################
# Targets
####################################################################################################

.PHONY: all book clean epub html nested_html pdf docx latex files redirects

all: book

book: epub html pdf docx

clean:
	$(RMDIR_CMD) $(BUILD)

epub: $(BUILD)/epub/$(OUTPUT_FILENAME).epub

html: $(BUILD)/html/$(OUTPUT_FILENAME_HTML).html nested_html

nested_html: $(CHAPTER_HTMLS)

pdf: $(BUILD)/pdf/$(OUTPUT_FILENAME).pdf

docx: $(BUILD)/docx/$(OUTPUT_FILENAME).docx

latex: $(BUILD)/latex/$(OUTPUT_FILENAME).tex

$(BUILD)/epub/$(OUTPUT_FILENAME).epub: $(BASE_DEPENDENCIES)
	@echo "building $@..."
	$(MKDIR_CMD) $(BUILD)/epub
	$(CONTENT) | $(CONTENT_FILTERS) | $(PANDOC_COMMAND) $(BOOK_ARGS) $(EPUB_ARGS) -o $@

$(BUILD)/docx/$(OUTPUT_FILENAME).docx: $(BASE_DEPENDENCIES)
	@echo "building $@..."
	$(MKDIR_CMD) $(BUILD)/docx
	$(CONTENT) | $(CONTENT_FILTERS) | $(PANDOC_COMMAND) $(BOOK_ARGS) $(DOCX_ARGS) -o $@

$(BUILD)/pdf/$(OUTPUT_FILENAME).pdf: $(BASE_DEPENDENCIES)
	@echo "building $@..."
	$(MKDIR_CMD) $(BUILD)/pdf
	$(CONTENT) | $(CONTENT_FILTERS) | $(PANDOC_COMMAND) $(BOOK_ARGS) $(PDF_ARGS) -o $@

$(NESTED_HTML_DIR)/%.html: chapters/%.md $(BASE_DEPENDENCIES)
	$(MKDIR_CMD) $(NESTED_HTML_DIR)
	$(PANDOC_COMMAND) $(CHAPTER_ARGS) $(CHAPTER_HTML_ARGS) -o $@ $<
	@echo "Built HTML for $<"

$(BUILD)/html/$(OUTPUT_FILENAME_HTML).html: $(BASE_DEPENDENCIES) nested_html
	@echo "building $@..."
	$(MKDIR_CMD) $(BUILD)/html
	$(CONTENT) | $(CONTENT_FILTERS) | $(PANDOC_COMMAND) $(BOOK_ARGS) $(HTML_ARGS) -o $@

$(BUILD)/latex/$(OUTPUT_FILENAME).tex: $(BASE_DEPENDENCIES)
	@echo "building $@..."
	$(MKDIR_CMD) $(BUILD)/latex
	$(CONTENT) | $(CONTENT_FILTERS) | $(PANDOC_COMMAND) $(BOOK_ARGS) $(PDF_ARGS) --resource-path=. -o $@
	$(foreach img,$(IMAGES), cp $(img) $(BUILD)/latex/$(notdir $(img));)
	cp chapters/bib.bib $(BUILD)/latex/
	cp templates/ieee.csl $(BUILD)/latex/

# Copy static assets, downloadable formats, and legacy URL redirects into build/html/
files: redirects
	test -f favicon.ico || (echo "favicon.ico not found" && exit 1)
	$(MKDIR_CMD) $(BUILD)/html/c $(BUILD)/html/images
	cp favicon.ico $(BUILD)/html/
	cp favicon.ico $(BUILD)/html/c/
	cp -r images/* $(BUILD)/html/images/
	cp templates/nav.js $(BUILD)/html/
	cp templates/header-anchors.js $(BUILD)/html/
	if [ -f $(BUILD)/pdf/$(OUTPUT_FILENAME).pdf ]; then cp $(BUILD)/pdf/$(OUTPUT_FILENAME).pdf $(BUILD)/html/; fi
	if [ -f $(BUILD)/epub/$(OUTPUT_FILENAME).epub ]; then cp $(BUILD)/epub/$(OUTPUT_FILENAME).epub $(BUILD)/html/; fi

# Preserve old chapter URLs from the first edition with lightweight HTML redirects
redirects:
	python3 scripts/make_redirects.py $(NESTED_HTML_DIR)
