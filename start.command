#!/bin/bash
set -e

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

if [[ ! -f .venv/bin/activate || ! -x .venv/bin/omnishelf ]]; then
    echo "OmniShelf is not installed in .venv. Run 'uv sync --dev' in the project directory first." >&2
    exit 1
fi

source .venv/bin/activate
exec .venv/bin/omnishelf serve "$@"
