#!/usr/bin/env bash
# SORIA repository hygiene — audited snapshot 2026-12-17
# Run in the existing authenticated full clone of ben-edu/soria-academie-web.
# Default: read-only audit. --apply: archive unique histories, then delete stale branches.
set -Eeuo pipefail
export LC_ALL=C
die() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }
MODE="${1:-}"
[[ -z "$MODE" || "$MODE" == --apply ]] || die 'usage: bash soria-branch-cleanup.sh [--apply]'
BASE_SHA="2867e49d0f35d76ca7d5dfe9f8f068e265638903"
PREFIX="archive/branches-2026-12-17"
git rev-parse --git-dir >/dev/null 2>&1 || die 'run inside the existing SORIA Git clone'
case "$(git remote get-url origin)" in
  https://github.com/ben-edu/soria-academie-web|https://github.com/ben-edu/soria-academie-web.git|git@github.com:ben-edu/soria-academie-web|git@github.com:ben-edu/soria-academie-web.git|ssh://git@github.com/ben-edu/soria-academie-web|ssh://git@github.com/ben-edu/soria-academie-web.git) ;;
  *) die 'origin is not the expected SORIA repository' ;;
esac
declare -A tips kinds refs tagrefs
tips[main]="$BASE_SHA"; tips[dev]="$BASE_SHA"
while read -r name sha kind; do tips["$name"]="$sha"; kinds["$name"]="$kind"; done <<'MANIFEST'
agent/docker05-google-studio 8d6ab78ce948d04c436e9cb6cd4fd6050c131fea archive
chore/gov-r1-academy-control-cutover a205cdab1e0e01ec704ffd46d512121ce2fcfdbd ancestor
chore/matomo-architecture-reconcile cb4d3ae96176ddb0ec3bd10cc6d41248b31b3152 ancestor
chore/measurement-delivery-contract 9838a5487a87a799f202014caa1570f41d8806e1 ancestor
docs/matomo-production-closeout 5cd0bfa8b66bdb6a05fdb6d8057372c12485edfb ancestor
docs/soria-growth-distribution-roadmap 6c6eb521faa0281f1c342f29abc432d68fec5299 ancestor
feature/academy-navigation-seo-matomo 025a356e3af877af7cb666773413b8dd0fe5b39c archive
feature/ansible-central-model 2e3b1d80d9956f6c33136c1029cabc116ec3f1ef ancestor
feature/ansible-model-06-v1 5163ade9b9ed9b48473a0fe834d1aa4ce677e39b archive
feature/ansible-model-06-v2 a34af9709c0ff3085b4962ddbe0ec3ddac3d85a6 archive
feature/docker04-approved-template c844c7625c84dc18ae26a4a19f786d930a7c819c archive
feature/docker-matiere-review 29d0a1393fe000063a6acbf869669eb12d726418 ancestor
feature/docker-model-01-v2 55be7724abd6cd729e4275b658bcbc82712d23fd archive
feature/docker-model-02-v1 b1de974cef657e5b56f605bfeff4c7c48529dd55 archive
feature/docker-model-03-v1 aa87c22c77a8dc802006271ac3b84f93bd3857b1 archive
feature/docker-model-04-v1 8cc8796ae756799b94e3192bcdaa4bcb90d3ed3e archive
feature/docker-model-05-v1 a9f230ff10daf2eeb0b46831a81c086a90e7ad79 archive
feature/docker-unified-architecture 94000f2632850e7a18194b7305119f16728909cd ancestor
feature/f02-sitemap-validation 6bcc6b930d8f789c49fe2eb3b1007c7c080f0b00 archive
feature/f03-docker-canonical a1d6122e25352c6b16e74593ab4d7e6b51f5cfef archive
feature/f04-legacy-redirect-matrix a103f4ca92786ce5d2641b8c42169f3e64c9f19d archive
feature/f05b-academy-structured-data 9cd0e59b926ef632102859f02dba60a136c6c201 archive
feature/kubernetes-lifecycle-refinement-20261212 f55e0c27c40bbd94ddd0f60fc6399f45740c759b archive
feature/kubernetes-metrics-20261212 c6a2d48a0ef43041ed11b6ccc58cf42e741867a8 archive
feature/kubernetes-metrics-visual-redesign-20261212 64737237bce9c54d2d030d42d6efd7d007b153a4 archive
feature/kubernetes-simulator-20261212 9c91fcfcee9f8ee2843a292af5b26a7e77b53384 archive
feature/reconcile-main-dev-20261217 2867e49d0f35d76ca7d5dfe9f8f068e265638903 ancestor
fix/f04-html-normalization-v2 3caa758cf16fd3ca055fa42df7fa82c965e998cd archive
fix/f04-static-redirect-normalization ae532019bf1e721af7e0b9aad1ea4cb7cc01fb0a archive
release/academy-navigation-20261212 cb926234c4e41192afdb0b18ce0c8b7d732383f3 archive
release/bts-sio-sisr-production cff5782d2bd486a8f8632bafeda1a316dc443f9c archive
release/docker-model-01-v2 ab34ee59b42d35df0ff3f386e2bc0cbbee3d8842 archive
release/kubernetes-simulators-20261212 ccad7fa042502e32eef71d11d4866228483295cd archive
sync/bts-publication-state-dev-20261028 6a3d9555374c39e161f3988806ab3afc5b8175b2 archive
MANIFEST

read_remote() {
  local data sha ref name
  data="$(git ls-remote --heads origin)" || die 'cannot read origin heads'
  refs=()
  while read -r sha ref; do
    [[ -n "${ref:-}" ]] || continue
    name="${ref#refs/heads/}"
    refs["$name"]="$sha"
  done <<< "$data"
  [[ "${refs[main]:-}" == "$BASE_SHA" && "${refs[dev]:-}" == "$BASE_SHA" ]] || die 'main/dev changed; stop and re-audit'
  for name in "${!refs[@]}"; do
    [[ "${tips[$name]:-}" == "${refs[$name]}" ]] || die "unexpected/new/changed branch: $name"
  done
}
read_tags() {
  local data sha ref
  data="$(git ls-remote --tags --refs origin "refs/tags/$PREFIX/*")" || die 'cannot read archive tags'
  tagrefs=()
  while read -r sha ref; do
    [[ -n "${ref:-}" ]] || continue
    tagrefs["$ref"]="$sha"
  done <<< "$data"
}
verify_existing_archives() {
  local name tag actual
  for name in "${!kinds[@]}"; do
    [[ "${kinds[$name]}" == archive ]] || continue
    tag="refs/tags/$PREFIX/$name"
    actual="${tagrefs[$tag]:-}"
    [[ -z "$actual" || "$actual" == "${tips[$name]}" ]] || die "archive tag already exists at different commit: $tag"
    if [[ -z "${refs[$name]:-}" && "$actual" != "${tips[$name]}" ]]; then
      die "branch disappeared without its expected archive: $name"
    fi
  done
}
read_remote
read_tags
verify_existing_archives
printf 'Verified main and dev: %s\n' "$BASE_SHA"
printf 'Current remote branch count: %s; audited stale branch count: %s\n' "${#refs[@]}" "${#kinds[@]}"
printf 'Plan: preserve 25 independent branch tips as archive tags; remove 34 audited stale heads (including already merged heads).\n'
if [[ "$MODE" != --apply ]]; then
  printf 'Read-only audit complete. To execute: bash %s --apply\n' "$0"
  exit 0
fi
if [[ "${#refs[@]}" == 2 ]]; then
  printf 'Already clean (all independent archives verified).\n'
  exit 0
fi
[[ "$(git rev-parse --is-shallow-repository)" == false ]] || die 'use a full clone, not a shallow Jenkins checkout'
git fetch --no-tags origin '+refs/heads/*:refs/remotes/origin/*'
read_remote; read_tags; verify_existing_archives
declare -a archive_push=() delete_push=() leases=()
for name in "${!kinds[@]}"; do
  sha="${tips[$name]}"
  if [[ -n "${refs[$name]:-}" ]]; then
    git cat-file -e "$sha^{commit}" || die "missing commit object: $name"
    if [[ "${kinds[$name]}" == ancestor ]]; then
      git merge-base --is-ancestor "$sha" "$BASE_SHA" || die "ancestry no longer verified: $name"
    else
      if git merge-base --is-ancestor "$sha" "$BASE_SHA"; then
        die "audit mismatch: $name unexpectedly reachable"
      fi
    fi
  fi
  if [[ "${kinds[$name]}" == archive ]]; then
    tag="refs/tags/$PREFIX/$name"
    if [[ -z "${tagrefs[$tag]:-}" ]]; then archive_push+=("$sha:$tag"); fi
  fi
done
if (("${#archive_push[@]}")); then
  printf 'Creating %s immutable archive references (no existing tag overwritten).\n' "${#archive_push[@]}"
  git push --atomic origin "${archive_push[@]}"
fi
read_tags
for name in "${!kinds[@]}"; do
  if [[ "${kinds[$name]}" == archive ]]; then
    tag="refs/tags/$PREFIX/$name"
    [[ "${tagrefs[$tag]:-}" == "${tips[$name]}" ]] || die "archive missing or incorrect: $tag"
  fi
done
printf 'All 25 independent tips verified on remote archive tags.\n'
read_remote
for name in "${!kinds[@]}"; do
  if [[ -n "${refs[$name]:-}" ]]; then
    leases+=("--force-with-lease=refs/heads/$name:${tips[$name]}")
    delete_push+=(":refs/heads/$name")
  fi
done
if (("${#delete_push[@]}")); then
  printf 'Deleting %s stale branches atomically with exact-tip leases. No active branch is rewritten.\n' "${#delete_push[@]}"
  git push --atomic "${leases[@]}" origin "${delete_push[@]}"
fi
read_remote; read_tags; verify_existing_archives
[[ "${#refs[@]}" == 2 ]] || die 'remote still has other branches; inspect before proceeding'
printf 'SUCCESS — remote heads:\n'
git ls-remote --heads origin
printf 'Archive tags verified: %s\n' "$PREFIX"
printf 'Next: inspect PR #94 (archive tag exists) and rescan the SORIA Jenkins multibranch job.\n'
