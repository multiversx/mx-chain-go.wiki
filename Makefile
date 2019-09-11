.PHONY : build open compile refresh

MDFILES=Home Elements Components VM
MDFILES_TO_OPEN=Home Elements Components VM

MARKDOWN=python3 -m markdown
MARKDOWNEXTRAS = -x fenced_code -x smarty -x toc

# This replaces any links of the form (myfile.md#someanchor) into
# (myfile.html#someanchor), i.e. MD to HTML. Needed because locally, for
# previewing, we need links to HTML files, but on GitHub, links to MD files
# work automatically as if they were HTML files (GitHub renders them automatically)
SED_REPLACE_MD_HTML := sed -r -e 's/([^(]*)\(([^.]*)\.md([)]*)/\1\(\2\.html\3/g'

BROWSER="firefox"
BROWSER_WINDOW := $(shell xdotool search --sync --all --onlyvisible --name ${BROWSER})

build: compile refresh

refresh:
	xdotool key --window $(BROWSER_WINDOW) "F5"

compile: $(MDFILES)

$(MDFILES):
	cat $@.md | $(SED_REPLACE_MD_HTML) | $(MARKDOWN) $(MARKDOWNEXTRAS) > $@.html

open:
	xdg-open ./Home.html
	xdg-open ./Elements.html
	xdg-open ./Components.html
