# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.5.0] - 2026-12-30

### Added

- Working directory next to the model name, shortened to the last three folders when the path is long
- Free context tokens next to the context percentage

### Changed

- Status line now has two lines instead of three
- Context bar is wider, and the percentage is calculated from token counts against the full context window
- `+/-` now counts lines changed in the session instead of the git diff

### Removed

- Git branch, last commit and used/total token counts

## [1.4.0] - 2026-08-28

### Added

- Logged-in Claude account (email) at the end of the stats line, read from `~/.claude.json`

## [1.3.2] - 2026-03-19

### Added

- Automated changelog generation workflow using AI SDK and Anthropic API
- Node.js configuration with `.node-version` file and `package.json` dependencies
- Environment configuration with `.env.example` template
- `make changelog` target for manual changelog generation

### Changed

- CI workflow now tests Docker code path with `ASYLUM_DOCKER=1`
- Updated setup-node action to v6 in changelog workflow
- Changelog workflow now skips pre-releases

### Fixed

- Install script referencing wrong path for statusline config


## [1.3.1] - 2026-03-19

### Fixed

- Replace Nerd Font icon with Unicode shield emoji (`🛡`) for asylum indicator for broader font compatibility
- Git commands in statusline script failing CI due to `set -e` and non-zero exit codes in shallow clones

## [1.3.0] - 2026-03-19

### Added

- Make `CLAUDE_DIR` configurable via environment variable in install script
- `CHANGELOG.md` following Keep a Changelog format

## [1.2.0] - 2026-03-19

### Added

- Asylum sandbox indicator to statusline

## [1.1.2] - 2026-03-18

### Fixed

- `grep` failing with `set -e` when no insertions/deletions found

## [1.1.1] - 2026-03-18

### Fixed

- Use `~/.claude/` instead of absolute path in `settings.json`

## [1.1.0] - 2026-03-18

### Added

- Fail-fast shell options (`set -eu`) to both scripts
- CI workflow to run shellcheck on push and PRs
- Makefile with shellcheck linting
- Reference to official Claude Code statusline docs

### Changed

- Update `actions/checkout` to v6

### Fixed

- Shellcheck lint errors

## [1.0.0] - 2026-03-18

### Added

- Custom Claude Code statusline displaying model, git branch, diff stats, last commit, context usage, session duration, and cost
- Install script with automatic `settings.json` patching

[Unreleased]: https://github.com/peschee/claude-statusline/compare/v1.5.0...HEAD
[1.5.0]: https://github.com/peschee/claude-statusline/compare/v1.4.0...v1.5.0
[1.4.0]: https://github.com/peschee/claude-statusline/compare/v1.3.2...v1.4.0
[1.3.2]: https://github.com/peschee/claude-statusline/compare/v1.3.1...v1.3.2
[1.3.1]: https://github.com/peschee/claude-statusline/compare/v1.3.0...v1.3.1
[1.3.0]: https://github.com/peschee/claude-statusline/compare/v1.2.0...v1.3.0
[1.2.0]: https://github.com/peschee/claude-statusline/compare/v1.1.2...v1.2.0
[1.1.2]: https://github.com/peschee/claude-statusline/compare/v1.1.1...v1.1.2
[1.1.1]: https://github.com/peschee/claude-statusline/compare/v1.1.0...v1.1.1
[1.1.0]: https://github.com/peschee/claude-statusline/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/peschee/claude-statusline/releases/tag/v1.0.0
