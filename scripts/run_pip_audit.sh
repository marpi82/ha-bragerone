#!/usr/bin/env bash
# Run pip-audit for the locked environment.
# HA 2026.11+ pins Pillow==13.0.0 — do not re-add Pillow 12.x ignores.
# Pillow 13.0.0 (HA-pinned) has no fixed release for CVE-2026-137940 (GHSA-rr9w-vmjp-9cg9); drop the ignore once one ships.
# Bump unpinned transitive/build deps (filelock, setuptools via hatch-vcs) in
# the lockfile instead of ignoring them.
# orjson 3.13.0 (latest, HA-pinned) has no fixed release for PYSEC-2026-4403..4406; drop the ignores once one ships. Only add --ignore-vuln for HA-pinned
# advisories that still fire after a bump, and keep the list equal to what
# pip-audit currently reports.
set -euo pipefail

uv run --group dev pip-audit \
  --format=json \
  --output=pip-audit-results.json \
  --progress-spinner=off \
  --skip-editable \
  --ignore-vuln PYSEC-2026-4403 \
  --ignore-vuln PYSEC-2026-4404 \
  --ignore-vuln PYSEC-2026-4405 \
  --ignore-vuln PYSEC-2026-4406 \
  --ignore-vuln CVE-2026-137940
