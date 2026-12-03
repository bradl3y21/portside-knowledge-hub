# Publishing the knowledge hub

Status: **public**, 2026-12-03.

This repository contains the importers, the manifest catalog and the license
audit for Portside's local documentation packs. It does **not** contain
generated packs or third-party documentation content.

## Rule

Generated packs are local, versioned derivatives built from official sources.
Several upstream licenses do not permit redistribution. A public repository
does not grant those rights, so packs are excluded from the repository and from
the client installer.

- Never commit generated packs to this repository or the client repository.
- Keep the importer, manifest and audit.
- Before publishing any pack, resolve its upstream license and attribution.
- Never publish the restricted packs listed in `docs/PACK-LICENSES.md`.

## Starter set

Build the curated DevDocs core set locally (13 packs, about 50 MB):

```powershell
.\tools\build-starter-packs.ps1
```

The importer retries slow packs, skips packs that are already built, and keeps
going when one pack fails, so a rerun finishes the set incrementally.

## License

The tooling is Apache-2.0. Third-party documentation remains under its own
license.
