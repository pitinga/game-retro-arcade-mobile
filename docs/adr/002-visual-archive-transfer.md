# ADR 002 — Lossless visual approval archival from ChatGPT to GitHub

Status: Accepted for the R1 archive; validated 2026-12-07 local / 2026-12-08 UTC. Scope: approved original images for the existing repository. No new authentication or infrastructure. This ADR does not approve art, authorize external distribution, or change gameplay.

## Context
The four original approved R1 reference PNGs were missing in the repository despite recorded hashes. Local filesystem held exact recovered bytes, but api.github.com DNS resolution failed and no GitHub CLI/token was available in the local environment. The existing GitHub connector can create binary Git blobs from Base64 but cannot read local filesystem paths; normal image file reads return a visual reference, not original bytes usable as tool input. Existing connector blob read also expects UTF-8; path-based fetch_file with explicit Base64 encoding works. The owner requires the agent to archive images without shifting transfer work onto them.

## Decision and validated procedure
1. Materialize only the user-authorized original files to the working filesystem. Validate each historical SHA-256; compute Git object SHA-1 from blob header + original bytes. Refuse missing/changed originals; do not regenerate.
2. Encode each file in standard Base64, split on four-character boundaries into ASCII text chunks no larger than 800,000 bytes (below the Page source read limit of 1 MiB). Calculate SHA-256 and length per chunk, preserve order.
3. Create one explicitly private temporary ChatGPT Page (no space, share or public URL), upload chunks as text file references from the authorized local paths, read those exact references with text-source mode. Verify each receipt and readback SHA-256 and byte length; confirm ASCII Base64 syntax. Do not emit the Base64 payload into the conversation. No external service, API key or credentials needed.
4. Concatenate in order and call existing authenticated GitHub create_blob with encoding=base64. Compare each returned Git SHA to the locally computed object ID. Create tree and commit against observed branch head using only authorized paths; do not commit transport chunks or overwrite different files.
5. Fetch every committed PNG using the exact path, commit SHA and explicit Base64 encoding. Decode bytes, independently recalculate SHA-256, compare original byte length and historical hash. Include checksums, approval scope and immutable archive link in manifest; update branch using expected head (no force), verify actual main tree and handoff/roadmap. Only then close archive gate. Remove the temporary Page after verification; do not remove originals from the user's Library. If cleanup fails report it.

## Evidence
Archive [commit 49a2f7b2b1d7805e1f2d7d8332fb97f5041dca76](https://github.com/pitinga/game-retro-arcade-mobile/commit/49a2f7b2b1d7805e1f2d7d8332fb97f5041dca76), 4/4 PNGs, 7,110,305 bytes total; independently read-back SHA-256 all equal. [Manifest](../visual-targets/G01/R1/README.md) and [checksums](../visual-targets/G01/R1/SHA256SUMS.txt). All four Git blob IDs equal original object IDs. No runtime or workflow changed. No cost-incurring connector or OpenAI API key required.

## Alternatives and tradeoffs
- Prefer authenticated local Git/CLI when available in the same authorized environment. It was unavailable here (DNS failure and no existing local auth). Never request a PAT solely for this transfer.
- Direct GitHub binary upload is the ideal native connector path; it needs file-reference input or access to exact Base64 bytes. Existing connector only accepts text strings for create_blob. Official GitHub API supports Base64 for binary blobs.
- A file-aware private MCP integration with official OpenAI file parameters could eliminate chunk staging; proposal only, not implemented or necessary now. Any new deployment/auth requires separate authorization, security design and testing. OpenAI Platform API Files is a separate store, not a way to retrieve ChatGPT Library files with an API key alone.
- GitHub Actions cannot fetch opaque chat file references on its own. Avoid public file hosts, emailed attachments, Base64 in commit history, new secrets, or unnecessary CI jobs. The private temporary Page fallback adds calls and temporary copies; revalidate permissions, limits and response shapes each session, fail closed on any mismatched hash. It is tested for these four PNGs, not guaranteed for arbitrarily large files or every surface.

## References
- GitHub REST Git blobs: https://docs.github.com/en/rest/git/blobs
- GitHub REST contents: https://docs.github.com/en/rest/repos/contents
- OpenAI plugin file APIs: https://developers.openai.com/plugins/reference
- GitHub Skills git-commit / github-actions-hardening and Engineering Governance Skills ADR / docs-sync-audit; upstream github/awesome-copilot commit 8d5f0a6ce22af2bf95525d1a547fc59793f5cf9e; source identities checked. No upstream scripts executed.
