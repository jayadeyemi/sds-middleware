# Jay fork security-remediation instructions

This branch starts from the newest SDS middleware source and is maintained only
for the explicitly authorized security and container-packaging work.

- Preserve application behavior except where a failing security test proves a
  vulnerability or unsafe disclosure that the user authorized us to correct.
- Keep dependency changes locked in `uv.lock`; do not use unpinned downloads in
  the runtime image.
- Runtime images must run as a numeric non-root user with a read-only root
  filesystem and digest-pinned base image.
- Do not add credentials or real infrastructure identifiers. Configuration and
  credentials must be supplied at runtime and must never be returned by an API.
- Do not hide or globally suppress scanner results. Any SBOM correction must
  match one documented false identification exactly and prove that the real
  operating-system and language packages remain in the inventory.
- Before committing, run the frozen unit tests, type checks, container tests,
  dependency audit, and vulnerability scan. Push tested commits only to the
  `jayadeyemi/sds-middleware` fork on an `agent/` branch.
