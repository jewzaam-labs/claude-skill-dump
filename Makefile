PYTHON ?= python3

.PHONY: check test-links help

check: test-links  ## Run all checks (default)

.DEFAULT_GOAL := check

help:  ## Show available targets
	@grep -hE '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-32s\033[0m %s\n", $$1, $$2}'

test-links:  ## Validate local markdown links and anchors
	$(PYTHON) scripts/check-links.py
