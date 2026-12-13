#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
reference_config="${1:-}"
run_dir="${2:-$(mktemp -d /tmp/hls4ml-bambu-preprocess.XXXXXX)}"
project_dir="${run_dir}/bambu-project"
artifact_dir="${run_dir}/artifacts"

reference_args=()
if [[ -n "$reference_config" ]]; then
  reference_args=(--reference-config "$reference_config")
fi
"${BAMBU_PYTHON:-python}" "${repo_dir}/scripts/generate_bambu_smoke_project.py" \
  "${project_dir}" "${reference_args[@]}"

PYTHONPATH="${repo_dir}/src" \
  "${GRAPH_PYTHON:-python}" -m hls_ir_graph \
  "${project_dir}" "${artifact_dir}" \
  --backend bambu --clang "${BAMBU_CLANG:-clang-16}"

echo "Reproduction output: ${run_dir}"
