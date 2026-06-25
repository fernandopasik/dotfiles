verify: format-check lint hooks

venv:
	@python3 -m venv .venv
	@echo 'run `. .venv/bin/activate` to develop'

install:
	pip install -r requirements-dev.txt
	pre-commit install

format:
	yamlfmt .
	mdformat .
	stylua -a .

format-check:
	yamlfmt -lint .
	mdformat --check .
	stylua -a -c .

hooks:
	pre-commit run --all-files

lint:
	yamllint .
	pymarkdownlnt scan -r --respect-gitignore .
	shellcheck -x profile/.bash_aliases
	sed 's/.*= "!\(.*\)"/\1/;t;s/.*//' profile/.gitconfig | sed 's/\\"/"/g' | shellcheck -s sh -e SC2119,SC2120 -

build:
	stow .
