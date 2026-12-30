# Development container

This repository includes a Dev Container for working on the JSON Resume LaTeX package.

## Requirements

- [Docker](https://docs.docker.com/get-docker/) or another runtime that can run Dev Containers
- [Visual Studio Code](https://code.visualstudio.com/) with the [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) extension, or another tool that supports the [Dev Container specification](https://containers.dev/)

## Open the container

1. Open this repository in Visual Studio Code.
2. Run **Dev Containers: Reopen in Container** from the command palette.

The container uses the official [`texlive/texlive:latest-medium`](https://hub.docker.com/r/texlive/texlive) image. It includes LuaLaTeX, latexmk, latexindent, ChkTeX, curl, git, and zip, and it runs on both `amd64` and `arm64`.

LaTeX Workshop is configured to compile with LuaLaTeX and `--shell-escape`, which the package needs for URL loading.

## Common commands

```bash
cd tests && ./run-tests.sh
cd example && lualatex --shell-escape jsonresume-example.tex
lualatex jsonresume-doc.tex
./scripts/build-ctan.sh 1.0.2
```

Rebuild the container after changing files in `.devcontainer/`.
