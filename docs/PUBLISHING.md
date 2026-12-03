# Publishing Portside

Status: **audit complete, not pushed**. All repositories will be **private**.
A private repository reduces exposure but does not grant redistribution rights;
the license checks below still apply.

## Repositories

| Repository | Content | Visibility | State |
| --- | --- | --- | --- |
| `llm-client` | Rust/WebView2 client, docs, importers, eval fixtures | private | needs LICENSE/NOTICE and machine-specific cleanup |
| `edge0` or `edge0-strata` | Modified Edge0/Strata engine | private | Apache-2.0 + NOTICE present; local branch uncommitted |
| `llama.cpp-moe-tier` | Modified llama.cpp source for `--moe-pack` | private | source tree not reconstructed yet |
| `portside-knowledge-hub` | Importers, manifests and license audit only | private | do **not** include generated packs |

## Client audit

- 345 tracked files; no `LICENSE` or `NOTICE` yet.
- Secret scan: **0 hits** across tracked files.
- Tracked machine-specific files to sanitize before publishing:
  - `server-145b.json` (absolute model and CUDA paths)
  - `launch_145b.py`, `launch_edge0_infer.py` (local paths)
  - `docs/HANDOFF-CURRENT.md` (private project notes; keep only if intentional)
- `target/`, logs, `tmp/`, `eval/runs/`, `__pycache__/` are ignored.
- `ui-web/cat-clips.js` is 5.5 MB but generated locally by
  `tools/framepack_behavior.py`; it is not a third-party asset.
- `docs/shots/*.png` are local screenshots; no external assets found.
- Add `LICENSE` (proposed Apache-2.0, matching Edge0) and a `NOTICE` naming
  Edge0/Strata, llama.cpp, GGML, cpp-httplib and the Rust dependencies.
- `Cargo.lock` is committed. No vendored Rust source is present.

## Edge0 / Strata audit

- Upstream: `https://github.com/Edge0-AI/Edge0`.
- License: **Apache-2.0**; `NOTICE` already credits GGML (MIT), the llama.cpp
  tokenizer (MIT) and cpp-httplib (MIT).
- Local branch: `local/serving-knobs`; six modified files:
  `make_assets.py`, `models/edge0-145b.json`, `serving_knobs.hpp`,
  `session.cpp`, `verify.cpp`, `generate.cpp`.
- Untracked and **must not be committed**:
  - `edge0-strata/third_party/llama-source.tar.gz` (37.5 MB)
  - `edge0-strata/edge0/models.bak-before-flashnext/`
- Add those paths to `.gitignore`, commit the six intentional files, then push
  the branch to the private fork. Do not push the public upstream remote.

## llama.cpp fork audit

- The client builds against `moe-tier-mixed/build-mixed/.../llama-server.exe`.
- `moe-tier-mixed` is **not a git repository**; `vendor/llama.cpp` is missing,
  though the CMake cache records it as the source directory.
- The reproducible source is `patches/moe-pack.patch` for llama.cpp **b12210**
  (commit **b65bf6921**), plus `src/llama-moe-pack.{h,cpp}` and `src/moe_tier.cpp`.
- The local `llama-v1` / `llama-upstream` clones do not contain commit
  `b65bf6921`, so the patch base must be confirmed or reconstructed from the
  matching b12210 source tarball.
- Preferred publication shape: a private patch-overlay repository with:
  - the patch and overlay sources;
  - a pinned upstream commit/tag;
  - a script that clones upstream, applies the patch and builds the server;
  - upstream MIT license and `NOTICE`.
- Do not commit `build-mixed/`, `build-native/`, DLLs, model files or logs.

## Knowledge hub audit

The local store has **52 packs / ~345 MB**. `tools/audit_packs.py` classifies
each manifest; the full table is in `docs/PACK-LICENSES.md`.

| Class | Count | Meaning |
| --- | ---: | --- |
| OK | 43 | license text present; keep attribution if published |
| VERIFY | 7 | "see source", "mixed" or missing coverage; resolve before publishing |
| RESTRICTED | 5 | must never be published |
| MISSING | 2 | no license text; resolve before publishing |

Restricted: `roadside-picnic-private`, `the-return`, `java-25`,
`swift-stdlib`, `matlab-links`.

Decision: **publish importers, manifests and the audit, not the generated
packs.** They are large third-party derivatives and several are explicitly
non-redistributable. A private repo does not change that. If packs are ever
published, each pack needs its upstream license text and attribution, and the
restricted set must be excluded.

## Before the first push

1. Choose the client license and add `LICENSE` + `NOTICE`.
2. Remove machine-specific files from the tracked set and add:
   - `server.example.json`
   - `docs/HANDOFF-CURRENT.md` only if deliberately private
3. Run `python tools/audit_packs.py --fail-on-restricted` and keep generated
   packs out of git.
4. Add Edge0 `.gitignore` entries for the 37.5 MB tar and model backup, commit
   the six intentional files, and push only to the private fork.
5. Reconstruct or confirm the llama.cpp b12210 source and publish the
   patch-overlay repo with the upstream MIT license.
6. Create all repositories with `gh repo create ... --private`; never use
   `--public` for these.
7. Run `cargo test` and `cargo build --release`; record the binary size and the
   private repo URLs in the handoff.

## Verification after publishing

- `gh repo view <owner>/<repo> --json visibility` returns `PRIVATE` for all
  four repos.
- A fresh clone builds with the README instructions.
- `git ls-files` contains no `target/`, model, log, `.env`, secret, generated
  pack, or 37.5 MB tar.
- `python tools/audit_packs.py --fail-on-restricted` exits non-zero when a
  restricted pack is present and is documented as the knowledge-hub gate.
