#!/usr/bin/env bash
set -euo pipefail

# uv をインストール（Spec Kit 推奨のパッケージマネージャ）
curl -LsSf https://astral.sh/uv/install.sh | sh

# PATH を通す（同一スクリプト内で使うため）
export PATH="$HOME/.local/bin:$PATH"

# Spec Kit (specify-cli) を永続的にインストール
uv tool install specify-cli --from git+https://github.com/github/spec-kit.git@v0.8.6

# 動作確認
specify --version
specify check