.PHONY : build open compile refresh

MDFILES=Home Elements-of-the-Protocol Components-of-the-Node
MDFILES_TO_OPEN=Home Elements-of-the-Protocol Components-of-the-Node
MARKDOWNEXTRAS="header-ids,numbering,cuddled-lists,fenced-code-blocks"
BROWSER="firefox"
BROWSER_WINDOW := $(shell xdotool search --sync --all --onlyvisible --name ${BROWSER})

build: compile refresh

refresh:
	xdotool key --window $(BROWSER_WINDOW) "F5"

compile: $(MDFILES)

$(MDFILES):
	markdown2-3 -x ${MARKDOWNEXTRAS} $@.md > $@.html

open:
	xdg-open ./Home.html
	xdg-open ./Elements-of-the-Protocol.html
	xdg-open ./Components-of-the-Node.html
