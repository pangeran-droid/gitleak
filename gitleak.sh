#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

banner() {
    local cyan='\033[1;36m'
    local yellow='\033[1;33m'
    local reset='\033[0m'

    printf '%b' "$cyan"
    cat <<'EOF'
          _ __  __           __  
   ____ _(_) /_/ /__  ____ _/ /__
  / __ `/ / __/ / _ \/ __ `/ //_/
 / /_/ / / /_/ /  __/ /_/ / ,<   
 \__, /_/\__/_/\___/\__,_/_/|_|  
/____/                           
EOF
    printf '%b' "$reset"
    printf '%b\n' "${yellow}  [ Git Exposure Toolkit ]${reset}"
}

usage() {
    cat <<'EOF'
Usage:
  ./gitleak.sh finder [gitfinder arguments]
  ./gitleak.sh dumper [gitdumper arguments]
  ./gitleak.sh extractor [extractor arguments]

Examples:
  ./gitleak.sh finder -i targets.txt -o found.txt
  ./gitleak.sh dumper http://example.test/.git/ ./download
  ./gitleak.sh extractor ./download ./recovered

Run a tool with -h to see its available options.
EOF
}

banner
echo ""

if (($# == 0)); then
    usage
    exit 0
fi

tool=$1
shift

case "$tool" in
    finder)
        exec python3 "$SCRIPT_DIR/Finder/gitfinder.py" "$@"
        ;;
    dumper)
        exec bash "$SCRIPT_DIR/Dumper/gitdumper.sh" "$@"
        ;;
    extractor)
        exec bash "$SCRIPT_DIR/Extractor/extractor.sh" "$@"
        ;;
    -h|--help|help)
        usage
        ;;
    *)
        printf 'Unknown tool: %s\n\n' "$tool" >&2
        usage >&2
        exit 2
        ;;
esac
