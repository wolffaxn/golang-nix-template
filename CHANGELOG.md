# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.3.0] - 2026-12-09

### Changed

- Updated Go version in `go.mod` from `1.22.3` to `1.27.0`.

### Fixed

- Added missing `contents: write` and `pull-requests: write` permissions to `.github/workflows/flake.yml` for `update-flake-lock`.

## [0.2.0] - 2026-12-08

### Added

- `AGENTS.md` with project overview, build/test commands, and guidelines for AI coding agents (Antigravity and GitHub Copilot CLI).
- Unit test suite (`main_test.go`) and extracted testable `greeting()` function in `main.go`.
- `go vet ./...`, `go test -v ./...`, and `nix flake check` checks in `.github/workflows/ci.yml`.
- 7-day cooldown period (`default-days: 7`) for `github-actions` version updates in `.github/dependabot.yml`.

### Changed

- Modernized `flake.nix` to use `packages.default` (`pkgs.buildGoModule` with `vendorHash = null` and `meta.mainProgram`) and `devShells.default`.
- Updated supported Nix systems in `flake.nix` to `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin` (removed invalid `arm64-linux`).
- Read full version string from `VERSION` in `flake.nix` via `pkgs.lib.fileContents` instead of truncating with `majorMinor`.
- Adjusted Dependabot schedule for `github-actions` from `daily` to `weekly` (Mondays at 06:00) to align with the 7-day cooldown.

### Fixed

- Corrected missing leading dot in `.PHONY: docker-run` in `Makefile`.

## [0.1.0] - Unreleased

> Note: Version `0.1.0` was never formally released and serves as a baseline summary of the initial repository setup.

### Added

- Minimal Go "Hello, world!" application (`main.go`, `go.mod`).
- Nix Flake setup (`flake.nix`, `flake.lock`) with `direnv` integration (`.envrc`) for reproducible Go builds and development shells.
- Single-source `VERSION` file consumed by both Nix and Docker builds.
- Multi-stage `Dockerfile` (Nix builder to `FROM scratch` runtime image with OCI labels) and `Makefile` targets (`build`, `run`).
- GitHub Actions CI workflow (`.github/workflows/ci.yml`) installing Nix and running `nix develop -c go version` and `nix run`.
- Weekly scheduled `flake.lock` update workflow (`.github/workflows/flake.yml`).
- Dependabot configuration (`.github/dependabot.yml`) for automated GitHub Actions updates.
- Repository metadata and automation files (`README.md`, `LICENSE`, `.gitignore`, `.github/CODEOWNERS`, `.github/stale.yml`).

### Changed

- Derived Docker image name dynamically from the Git repository root in `Makefile`.
- Bumped `actions/checkout` in GitHub Actions workflows from `v4` to `v7`.

### Fixed

- Configured default owner for Dependabot/repository ownership.
