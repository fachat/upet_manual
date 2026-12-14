SHELL := /bin/bash

BUILD_DIR := build
SRC := index.adoc

.PHONY: html clean

html:
	mkdir -p $(BUILD_DIR)
	@if command -v asciidoctor >/dev/null 2>&1; then \
		asciidoctor -D $(BUILD_DIR) -o index.html $(SRC); \
	elif command -v asciidoc >/dev/null 2>&1; then \
		asciidoc -o $(BUILD_DIR)/index.html $(SRC); \
	else \
		echo "Neither asciidoctor nor asciidoc was found in PATH"; \
		exit 1; \
	fi
	touch $(BUILD_DIR)/.nojekyll

clean:
	rm -rf $(BUILD_DIR)

clone:

update:
	git pull

status:
	git status
