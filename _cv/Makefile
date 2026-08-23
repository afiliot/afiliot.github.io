# Builds the LaTeX CV and drops the PDF where the Jekyll site serves it from.
#
#   make          # build assets/pdfs/cv.pdf
#   make watch    # rebuild on every save
#   make clean    # remove intermediate files
#   make distclean# also remove the published PDF
#
# Requires XeLaTeX plus the `lato`, `raleway` and `fontawesome5` TeX Live
# packages: tlmgr install lato raleway fontawesome5 microtype

SRC       := cv.tex
BUILD     := .build
PDF       := $(BUILD)/cv.pdf
OUT       := ../assets/pdfs/cv.pdf
HEADSHOT  := ../assets/images/bio_photo.jpeg
THUMBNAIL := $(BUILD)/bio_photo.jpeg
LATEXMK   := latexmk -xelatex -interaction=nonstopmode -halt-on-error -output-directory=$(BUILD)

.PHONY: all watch clean distclean

all: $(OUT)

# $(PDF) is a target in its own right rather than a side effect of building
# $(OUT): `make clean` deletes $(BUILD) but leaves the published $(OUT) in
# place, so without this the next `make` sees $(OUT) as up to date and never
# recreates .build/cv.pdf -- which is the file the editor previews.
$(PDF): $(SRC) deedy-resume.cls $(THUMBNAIL)
	$(LATEXMK) $(SRC)

$(OUT): $(PDF)
	@mkdir -p $(dir $(OUT))
	@cp $(PDF) $(OUT)
	@echo "wrote $(OUT) ($$(du -h $(OUT) | cut -f1))"

# The site headshot is a full-resolution photo; embedding it verbatim makes a
# 2 MB PDF for the sake of a 2.8 cm image. Downsample a copy for the build:
# 400 px across 2.8 cm is still ~360 ppi, comfortably above print quality.
$(THUMBNAIL): $(HEADSHOT)
	@mkdir -p $(BUILD)
	@if command -v magick >/dev/null 2>&1; then \
		magick "$<" -resize 400x400 -quality 88 -strip "$@"; \
	elif command -v sips >/dev/null 2>&1; then \
		sips -Z 400 -s format jpeg -s formatOptions 88 "$<" --out "$@" >/dev/null; \
	else \
		echo "note: no magick or sips found, embedding the photo at full resolution"; \
		cp "$<" "$@"; \
	fi

watch: $(THUMBNAIL)
	$(LATEXMK) -pvc $(SRC)

clean:
	$(LATEXMK) -C $(SRC)
	@rm -rf $(BUILD)

distclean: clean
	@rm -f $(OUT)
