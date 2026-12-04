#!/usr/bin/env bash
# Checks Mermaid diagrams with mmdc, for the mermaid skill (SKILL.md):
#   check.sh <diagram.mmd | document.md | ->     (- reads one diagram from stdin)
# Renders every diagram to SVG and PNG in a new temporary directory. Fails when mmdc
# fails, or when a render is Mermaid's error diagram: mmdc exits 0 for some errors
# (eg architecture-beta, pie). Prints the PNGs to look at, since some mistakes
# render without an error (eg `a---ops` draws an edge to a node `ps`).
set -euo pipefail
shopt -s nullglob

input="${1:?usage: check.sh <diagram.mmd | document.md | ->}"
if ! command -v mmdc >/dev/null 2>&1; then
    echo "mmdc not found: the Mermaid CLI isn't installed (dotfiles package mermaid-cli)" >&2
    exit 2
fi

tmp="${TMPDIR:-/tmp}"
out="$(mktemp -d "${tmp%/}/mermaid-check.XXXXXX")"
mkdir "${out}/svg" "${out}/png"
if [ "${input}" = "-" ]; then
    cat > "${out}/diagram.mmd"
    input="${out}/diagram.mmd"
fi

# Renders to ${out}/<format>/; on failure prints mmdc's error without its stack trace.
render() {
    local format="$1" output log
    case "${input}" in
        *.md) output="${out}/${format}/document.md" ;;
        *) output="${out}/${format}/diagram.${format}" ;;
    esac
    if ! log="$(mmdc -q -i "${input}" -o "${output}" -e "${format}" 2>&1 >/dev/null)"; then
        printf '%s\n' "${log}" | sed -E '/^(Parser\.| +at )/,$d' >&2
        echo "INVALID: fix the diagram and check again" >&2
        exit 1
    fi
}

render svg
svgs=("${out}"/svg/*.svg)
if [ "${#svgs[@]}" -eq 0 ]; then
    echo "INVALID: no Mermaid diagram found in ${input}" >&2
    exit 1
fi
bad=0
for svg in "${svgs[@]}"; do
    if grep -q "Syntax error in text" "${svg}"; then
        echo "INVALID: $(basename "${svg}" .svg) renders Mermaid's error diagram (a syntax error mmdc doesn't report)" >&2
        bad=1
    fi
done
[ "${bad}" -eq 0 ] || exit 1

render png
echo "OK: ${#svgs[@]} diagram(s) valid. Look at each render before delivering:"
if [ -f "${out}/png/diagram.png" ]; then
    echo "  ${out}/png/diagram.png"
else
    # In document order (a glob would put document-10 before document-2).
    for i in $(seq "${#svgs[@]}"); do
        echo "  ${out}/png/document-${i}.png"
    done
fi
