#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TARGET_ROOT="${1:-${SOURCE_ROOT}}"
IDE="${2:-all}"

mkdir -p "${TARGET_ROOT}"
TARGET_ROOT="$(cd "${TARGET_ROOT}" && pwd)"

if [[ "${SOURCE_ROOT}" != "${TARGET_ROOT}" ]]; then
  cp -f "${SOURCE_ROOT}/AGENTS.md" "${TARGET_ROOT}/AGENTS.md"
  mkdir -p "${TARGET_ROOT}/agents" "${TARGET_ROOT}/skills" "${TARGET_ROOT}/docs"
  cp -R "${SOURCE_ROOT}/agents/." "${TARGET_ROOT}/agents/"
  cp -R "${SOURCE_ROOT}/skills/." "${TARGET_ROOT}/skills/"
  if [[ ! -f "${TARGET_ROOT}/docs/README.md" ]]; then
    cp "${SOURCE_ROOT}/docs/README.md" "${TARGET_ROOT}/docs/README.md"
  fi
fi

if [[ "${IDE}" == "all" || "${IDE}" == "antigravity" ]]; then
  if [[ "${SOURCE_ROOT}" != "${TARGET_ROOT}" ]]; then
    mkdir -p "${TARGET_ROOT}/.agents"
    cp -R "${SOURCE_ROOT}/.agents/." "${TARGET_ROOT}/.agents/"
  fi
  echo "[OK] Antigravity IDE configurado en ${TARGET_ROOT}/.agents"
fi

if [[ "${IDE}" == "all" || "${IDE}" == "claude" ]]; then
  [[ "${SOURCE_ROOT}" != "${TARGET_ROOT}" ]] && cp -f "${SOURCE_ROOT}/CLAUDE.md" "${TARGET_ROOT}/CLAUDE.md"
  mkdir -p "${TARGET_ROOT}/.claude/agents"
  [[ "${SOURCE_ROOT}" != "${TARGET_ROOT}" ]] && cp -R "${SOURCE_ROOT}/.claude/agents/." "${TARGET_ROOT}/.claude/agents/"
  rm -rf "${TARGET_ROOT}/.claude/skills"
  mkdir -p "${TARGET_ROOT}/.claude/skills"
  for d in "${SOURCE_ROOT}/skills/"*/; do
    sname="$(basename "${d}")"
    [[ "${sname}" == "_template" ]] && continue
    cp -R "${d}" "${TARGET_ROOT}/.claude/skills/${sname}"
  done
  echo "[OK] Claude Code configurado en ${TARGET_ROOT}/.claude"
fi

if [[ "${IDE}" == "all" || "${IDE}" == "cursor" ]]; then
  if [[ "${SOURCE_ROOT}" != "${TARGET_ROOT}" ]]; then
    mkdir -p "${TARGET_ROOT}/.cursor/rules"
    cp -R "${SOURCE_ROOT}/.cursor/rules/." "${TARGET_ROOT}/.cursor/rules/"
  fi
  echo "[OK] Cursor IDE configurado en ${TARGET_ROOT}/.cursor/rules"
fi

if [[ "${IDE}" == "all" || "${IDE}" == "vscode" ]]; then
  if [[ "${SOURCE_ROOT}" != "${TARGET_ROOT}" ]]; then
    mkdir -p "${TARGET_ROOT}/.github"
    cp -R "${SOURCE_ROOT}/.github/." "${TARGET_ROOT}/.github/"
  fi
  echo "[OK] VS Code / GitHub Copilot configurado en ${TARGET_ROOT}/.github"
fi

if [[ "${IDE}" == "all" || "${IDE}" == "roo" ]]; then
  [[ "${SOURCE_ROOT}" != "${TARGET_ROOT}" ]] && cp -f "${SOURCE_ROOT}/.roomodes" "${TARGET_ROOT}/.roomodes"
  echo "[OK] Roo Code / Cline configurado en ${TARGET_ROOT}/.roomodes"
fi

if [[ "${IDE}" == "all" || "${IDE}" == "codex" ]]; then
  mkdir -p "${TARGET_ROOT}/.codex"
  [[ "${SOURCE_ROOT}" != "${TARGET_ROOT}" ]] && cp -f "${SOURCE_ROOT}/.codex/config.toml" "${TARGET_ROOT}/.codex/config.toml"
  rm -rf "${TARGET_ROOT}/.codex/skills"
  mkdir -p "${TARGET_ROOT}/.codex/skills"
  for d in "${SOURCE_ROOT}/skills/"*/; do
    sname="$(basename "${d}")"
    [[ "${sname}" == "_template" ]] && continue
    cp -R "${d}" "${TARGET_ROOT}/.codex/skills/${sname}"
  done
  echo "[OK] OpenAI Codex configurado en ${TARGET_ROOT}/.codex"
fi

if [[ "${IDE}" == "all" || "${IDE}" == "opencode" ]]; then
  if [[ "${SOURCE_ROOT}" != "${TARGET_ROOT}" ]]; then
    cp -f "${SOURCE_ROOT}/opencode.json" "${TARGET_ROOT}/opencode.json"
    rm -rf "${TARGET_ROOT}/.opencode/agent" "${TARGET_ROOT}/.opencode/agents"
    mkdir -p "${TARGET_ROOT}/.opencode/agents"
    cp -f "${SOURCE_ROOT}/.opencode/agents/"*.md "${TARGET_ROOT}/.opencode/agents/"
  else
    mkdir -p "${TARGET_ROOT}/.opencode/agents"
  fi
  rm -rf "${TARGET_ROOT}/.opencode/skills"
  mkdir -p "${TARGET_ROOT}/.opencode/skills"
  for d in "${SOURCE_ROOT}/skills/"*/; do
    sname="$(basename "${d}")"
    [[ "${sname}" == "_template" ]] && continue
    cp -R "${d}" "${TARGET_ROOT}/.opencode/skills/${sname}"
  done
  OC_AGENTS="$(for f in "${TARGET_ROOT}/.opencode/agents/"*.md; do basename "${f}" .md; done | tr '\n' ' ' | sed 's/ $//')"
  echo "[OK] OpenCode configurado en ${TARGET_ROOT}/.opencode (agentes: ${OC_AGENTS})"
fi
