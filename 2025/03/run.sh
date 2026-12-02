#!/usr/bin/env bash
set -euo pipefail
jar="$(mktemp --suffix=.jar)"
trap 'rm -f "$jar"' EXIT
kotlinc solution.kt -include-runtime -d "$jar"
java -jar "$jar"
