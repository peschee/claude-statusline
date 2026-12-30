SHELL_FILES := $(shell find . -name '*.sh' -type f)
STATUSLINE_SCRIPT ?= ./statusline-command.sh

MOCK_JSON := {"model":{"display_name":"Opus 5.5"},"workspace":{"current_dir":"$(CURDIR)"},"context_window":{"total_input_tokens":250000,"context_window_size":1000000},"cost":{"total_duration_ms":111600000,"total_cost_usd":193.34,"total_lines_added":5473,"total_lines_removed":1424}}

.PHONY: lint
lint:
	shellcheck $(SHELL_FILES)

.PHONY: test
test:
	@echo '$(MOCK_JSON)' | bash $(STATUSLINE_SCRIPT)

.PHONY: changelog
changelog:
	node scripts/update-changelog.js $(TAG)
