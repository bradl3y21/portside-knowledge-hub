Portside Knowledge Hub
======================

Tooling, manifests and the license audit for Portside's local documentation
packs. This repository deliberately contains **no generated packs** and no
third-party documentation content.

Generated packs are local, versioned derivatives built from official sources.
Several upstream licenses do not permit redistribution. A private GitHub
repository does not grant those rights, so packs are excluded.

## Contents

- `tools/import_devdocs.py` - DevDocs pack importer.
- `tools/import_html_site.py` - generic HTML documentation importer.
- `tools/import_markdown_docs.py` - Markdown repository/zip importer.
- `tools/import_java_docs.py` - official Javadoc crawler.
- `tools/import_blender_docs.py` - Blender API docs.
- `tools/import_blender_modules.py` - installed Blender Python modules.
- `tools/import_matlab_links.py` - link-only MATLAB metadata.
- `tools/import_swift_stdlib.py` - Swift stdlib DocC crawler.
- `tools/import_project_docs.py` - in-place project Markdown importer.
- `tools/build-starter-packs.ps1` - build the curated DevDocs core set locally.
- `tools/merge_packs.py` - merge packs with a source map.
- `tools/audit_packs.py` - publication gate; fails on restricted packs.
- `docs/PACK-LICENSES.md` - per-pack status and restricted list.
- `docs/LANGUAGE-PACKS.md` - current pack catalog and rebuild commands.

## Build locally

```powershell
python tools\audit_packs.py
python tools\audit_packs.py --fail-on-restricted
```

Build the curated starter set (13 DevDocs packs, about 50 MB on disk) with:

```powershell
.\tools\build-starter-packs.ps1
.\tools\build-starter-packs.ps1 -Out "D:\portside-docs"
```

The importer retries a slow pack, skips packs that are already built, and
keeps going when one pack fails, so a rerun finishes the set incrementally. The
pack store defaults to `%LOCALAPPDATA%\llm-client\docs`. See
`docs/LANGUAGE-PACKS.md` for the exact importer commands.

## Publishing policy

Never commit generated packs to this repository or the client repository.
Keep the importer, manifest and audit. Before publishing any pack, resolve its
upstream license and attribution; never publish the restricted packs listed in
`docs/PACK-LICENSES.md`.

The tooling is Apache-2.0. Third-party documentation remains under its own
license.
