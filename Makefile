verify: format-check lint hooks

venv:
	@python3 -m venv .venv
	@echo 'run `. .venv/bin/activate` to develop'

install:
ifeq ($(CI)$(VIRTUAL_ENV),)
	$(error no virtual environment is active: run `make venv` and `. .venv/bin/activate` first)
endif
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
	pre-commit run --all-files --show-diff-on-failure

lint:
	yamllint .
	pymarkdownlnt scan -r --respect-gitignore .
	shellcheck -x profile/.bash_aliases
	sed -e '/^# shellcheck /b' -e 's/.*= "!\(.*\)"/\1/' -e t -e 's/.*//' profile/.gitconfig | sed 's/\\"/"/g' | shellcheck -s sh -

build:
	stow .
