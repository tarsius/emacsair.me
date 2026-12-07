DOMAIN       = emacsair.me
TARGET       = $(subst .,_,$(DOMAIN)):

JEKYLL      ?= jekyll
PORT        ?= 4000
SERVE_ARGS  ?= -P $(PORT)

FONTS = Noto+Sans:400,400i,700,700i|Noto+Serif:400,400i,700,700i

help:
	$(info make build          -- Build using jekyll)
	$(info make serve          -- Run local jekyll server)
	$(info make check-links    -- Check links)
	$(info make update-fonts   -- Download updated fonts)
	$(info make clean          -- Remove build directory)
	@true

build:
	@$(JEKYLL) build

serve:
	@$(JEKYLL) serve $(SERVE_ARGS)

check-links:
	@guix shell linkchecker -- linkchecker http://localhost:$(PORT) --check-extern

update-fonts:
	@mkdir -p assets/fonts
	@cd assets/fonts; google-font-download -o ../font.css -f woff2,woff -u \
	"https://fonts.googleapis.com/css?family=$(FONTS)"
	@cd assets; sed -i -e "s:url('Noto:url('/assets/fonts/Noto:" font.css

clean:
	@echo "Cleaning..."
	@rm -rf _site .jekyll-cache
