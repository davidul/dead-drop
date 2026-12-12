PYTHON := python3

venv:
	$(PYTHON) -m venv .venv

venv-3.12:
	$(PYTHON) -m venv venv-3.12

.PHONY: venv venv-3.12
