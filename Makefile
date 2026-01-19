D2 ?= d2
PANDOC ?= pandoc

D2_SRC := cabling.d2
D2_SVG := cabling.svg

PLAN_MD := plan.md
PLAN_HTML := plan.html
PLAN_PDF := plan.pdf

.PHONY: all svg html pdf clean check-tools

all: svg html

check-tools:
	@command -v $(D2) >/dev/null 2>&1 || (echo "Missing tool: d2" && exit 1)
	@command -v $(PANDOC) >/dev/null 2>&1 || (echo "Missing tool: pandoc" && exit 1)

svg: $(D2_SVG)

$(D2_SVG): $(D2_SRC)
	$(D2) $(D2_SRC) $(D2_SVG)

html: svg $(PLAN_HTML)

$(PLAN_HTML): $(PLAN_MD) $(D2_SVG)
	$(PANDOC) $(PLAN_MD) -s -o $(PLAN_HTML)

pdf: svg $(PLAN_PDF)

$(PLAN_PDF): $(PLAN_MD) $(D2_SVG)
	$(PANDOC) $(PLAN_MD) -o $(PLAN_PDF)

clean:
	rm -f $(D2_SVG) $(PLAN_HTML) $(PLAN_PDF)
