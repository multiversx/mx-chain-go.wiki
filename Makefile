.PHONY : build open compile refresh

MDFILES=Home Tasks Elements Components VM
MDFILES_TO_OPEN=Home Tasks Elements Components VM

MARKDOWN=python3 -m markdown
MARKDOWNEXTRAS = -x fenced_code -x smarty -x toc

# This replaces any links of the form (myfile.md#someanchor) into
# (myfile.html#someanchor), i.e. MD to HTML. Needed because locally, for
# previewing, we need links to HTML files, but on GitHub, links to MD files
# work automatically as if they were HTML files (GitHub renders them automatically)
REGEX_FOR_LINKS_WITH_ANCHORS := 's/([^(]*)\(([^\#]*)\#([^)]*)\)/\1\(\2\.html\#\3\)/g'
REGEX_FOR_PLAIN_LINKS := 's/([^\]]*)\]\(([^)\#]*)\)/\1\]\(\2.html\)/g'
SED_REPLACE_MD_HTML := sed -r -e $(REGEX_FOR_LINKS_WITH_ANCHORS) -e $(REGEX_FOR_PLAIN_LINKS)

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

test:
	cat test.md | $(SED_REPLACE_MD_HTML)
