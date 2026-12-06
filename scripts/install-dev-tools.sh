#!/usr/bin/env bash

set -euo pipefail

LOCAL_BIN="${HOME}/.local/bin"
GO_BIN="${LOCAL_BIN}"

mkdir -p "${LOCAL_BIN}"

install_go_tool() {
	local package="$1"
	local name="$2"

	echo "Installing ${name} via go install..."
	GOBIN="${GO_BIN}" go install "${package}"
}

install_npm_tool() {
	local package="$1"

	echo "Installing ${package} via npm..."
	npm install -g "${package}"
}

if command -v rustup >/dev/null 2>&1; then
	echo "Ensuring Rust analyzer, rust-src, clippy, and rustfmt are installed via rustup..."
	rustup component add rust-analyzer rust-src clippy rustfmt
fi

install_go_tool "golang.org/x/tools/gopls@latest" "gopls"
install_go_tool "mvdan.cc/gofumpt@latest" "gofumpt"
install_go_tool "golang.org/x/tools/cmd/goimports@latest" "goimports"
install_go_tool "github.com/go-delve/delve/cmd/dlv@latest" "dlv"

install_npm_tool "typescript"
install_npm_tool "typescript-language-server"
install_npm_tool "prettier"
install_npm_tool "@fsouza/prettierd"
install_npm_tool "tree-sitter-cli"
install_npm_tool "clang-format"

# Ensure cmake is available
if ! command -v cmake >/dev/null 2>&1; then
	CMAKE_VERSION="3.30.5"
	echo "Installing CMake ${CMAKE_VERSION}..."
	mkdir -p "${HOME}/.local/opt"
	curl -fsSL "https://github.com/Kitware/CMake/releases/download/v${CMAKE_VERSION}/cmake-${CMAKE_VERSION}-linux-x86_64.tar.gz" | tar -xz -C "${HOME}/.local/opt/"
	ln -sfn "${HOME}/.local/opt/cmake-${CMAKE_VERSION}-linux-x86_64" "${HOME}/.local/opt/cmake"
	ln -sf "${HOME}/.local/opt/cmake/bin/cmake" "${LOCAL_BIN}/cmake"
	ln -sf "${HOME}/.local/opt/cmake/bin/ctest" "${LOCAL_BIN}/ctest"
	ln -sf "${HOME}/.local/opt/cmake/bin/cpack" "${LOCAL_BIN}/cpack"
fi

# Ensure clangd and codelldb from Mason or local bin are linked
if [ -f "${HOME}/.local/share/nvim/mason/bin/clangd" ]; then
	ln -sf "${HOME}/.local/share/nvim/mason/bin/clangd" "${LOCAL_BIN}/clangd"
fi
if [ -f "${HOME}/.local/share/nvim/mason/bin/codelldb" ]; then
	ln -sf "${HOME}/.local/share/nvim/mason/bin/codelldb" "${LOCAL_BIN}/codelldb"
fi
if command -v clang-format >/dev/null 2>&1; then
	ln -sf "$(command -v clang-format)" "${LOCAL_BIN}/clang-format" 2>/dev/null || true
fi

echo
echo "Installed tools:"
for bin in rust-analyzer rustc cargo clippy rustfmt tree-sitter gopls gofumpt goimports dlv tsc typescript-language-server prettier prettierd clangd clang++ g++ cmake ctest codelldb clang-format; do
	printf "  %-28s %s\n" "${bin}" "$(command -v "${bin}" || echo "missing")"
done
