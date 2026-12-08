# AGENTS.md

Instructions and context for AI coding agents working in this repository.

## Project Overview

`golang-nix-template` is a minimal template for building Go applications reproducibly with **Nix Flakes** and packaging them into minimal `FROM scratch` Docker images.

- **Language:** Go (`go.mod`, currently `go 1.27.0`, module `hello`)
- **Build & Dev Environment:** Nix Flakes (`flake.nix`, `flake.lock`) with `direnv` support (`.envrc`)
- **Containerization:** Multi-stage `Dockerfile` (Nix builder -> `scratch` runtime image) wrapped by `Makefile`
- **CI/CD:** GitHub Actions (`.github/workflows/ci.yml`, `.github/workflows/flake.yml`) and Dependabot (`.github/dependabot.yml`)

## Repository Structure

- `main.go` – Application entry point
- `main_test.go` – Unit tests
- `go.mod` – Go module definition
- `flake.nix` / `flake.lock` – Nix Flake defining `packages.default` (`buildGoModule`) and `devShells.default` for `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`
- `VERSION` – Single source of truth for the project version (read in full by `flake.nix` and `Makefile`)
- `CHANGELOG.md` – Project changelog following Keep a Changelog format
- `Dockerfile` – Multi-stage Nix-to-`scratch` container build
- `Makefile` – Convenience targets for building and running the Docker image
- `.envrc` – `direnv` hook (`use flake`)
- `.github/workflows/ci.yml` – CI pipeline (installs Nix, runs `go version`, `go vet`, `go test`, `nix flake check`, and `nix run`)
- `.github/workflows/flake.yml` – Weekly scheduled `flake.lock` update PR workflow

## Build, Run & Verification Commands

### Nix (preferred for reproducible builds)
```sh
nix develop              # Enter development shell with Go toolchain
nix build                # Build the binary into ./result/bin/hello
nix run                  # Build and run the application
nix flake check          # Validate flake outputs
```

### Go (inside `nix develop` or local Go toolchain)
```sh
go run .                 # Run application directly
go test ./...            # Run tests
go vet ./...             # Static analysis
gofmt -l .               # Check formatting
```

### Docker / Make
```sh
make build               # Build Docker image tagged <repo-name>:<VERSION>
make run                 # Run the built Docker image
```

## Conventions & Important Details

- **Versioning:** Update `VERSION` for version bumps. Both `flake.nix` and `Makefile` read this file.
- **Nix Sandbox & Go Dependencies:** Nix builds run without network access. `flake.nix` uses `pkgs.buildGoModule` with `vendorHash = null` (no external dependencies yet). When adding external Go modules, set `vendorHash` to the computed hash (or use `pkgs.lib.fakeHash` once to obtain it).
- **Lockfile:** Never hand-edit `flake.lock`; update it via `nix flake update`.
- **Renaming the Module/Binary:** If renaming `hello`, update `go.mod`, `flake.nix` (`pname`, `meta.mainProgram`), and `Dockerfile` (`CMD ["/bin/..."]`) together.
- **Generated Files:** Do not commit `./result` or `.direnv` (listed in `.gitignore`).
- **Commit Messages:** Follow [Conventional Commits](https://www.conventionalcommits.org/) with optional scope (e.g., `feat(ci): ...`, `fix(nix): ...`, `chore(deps): ...`).

## Agent Guidelines

- Keep changes minimal, idiomatic, and aligned with this repository's role as a clean starter template.
- After modifying Go code or Nix configuration, verify changes with `nix run` (or `go test ./...` / `go vet ./...` when Nix is unavailable in the environment).
- After modifying `Dockerfile` or `Makefile`, verify the container build when Docker is available.
- Keep this `AGENTS.md` in sync whenever project structure, build commands, or conventions change.
