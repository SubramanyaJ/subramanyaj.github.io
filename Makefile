.PHONY: all publish

all: publish

publish:
	emacs --batch --load publish.el --eval "(org-publish \"website\")"
