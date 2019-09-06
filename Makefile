.PHONY : build open compile refresh

EXTRAS="header-ids,numbering,cuddled-lists,fenced-code-blocks"
BROWSER="firefox"
BROWSER_WINDOW := $(shell xdotool search --sync --all --onlyvisible --name ${BROWSER})

build: compile refresh

refresh:
	xdotool key --window $(BROWSER_WINDOW) "F5"

compile:
	markdown2-3 -x ${EXTRAS} node.md > node.html

open:
	xdg-open ./node.html
