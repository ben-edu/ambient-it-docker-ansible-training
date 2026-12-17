#!/usr/bin/env bash
set -eu
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
for f in "$root"/lib/*.sh "$root"/diagnostics/*.sh "$root"/prepare/*.sh "$root"/recovery/*.sh "$root"/validation/*.sh; do
    bash -n "$f"
    printf 'Syntaxe OK : %s\n' "$f"
done
echo "Syntaxe seulement ; aucun script de preparation ou reparation execute."
