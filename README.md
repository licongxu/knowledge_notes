# cosmo-vault

Personal knowledge vault (Obsidian + Markdown) for theoretical physics study notes — CMB, cosmic birefringence, axions/ALPs, the Standard Model, and cosmology.

## Layout

| path | what |
|---|---|
| `ai_notes/` | study notes, one subfolder per topic (`axion_fundamental/`, `cmb_birefringence/`, `standard_model/`, …) |
| `CMB/`, `theory_cosmo/`, `string_theory/`, `standard_model/` | reference PDFs (read-only) |
| `.obsidian/` | vault config (workspace is per-user; see `.gitignore`) |

## Conventions

- Notes are **drafts**: they summarize and cite (arXiv IDs, book chapters) but are not the primary sources — re-verify numbers before using them.
- `⚠` flags mark values/conventions that should be checked against the reference.
- Math in `$...$` / `$$...$$` (MathJax); cross-links via `[[wikilinks]]`; PDFs link as `[[pdf_basename]]`.
- Bilingual: each note has an English original plus a Chinese version (`*-zh.md`), cross-linked at the top of each; formulas unchanged in both.

## Using with Obsidian

1. In Obsidian: **Open folder as vault** → select this `cosmo-vault/` directory.
2. No plugins needed — MathJax math, `[[wikilinks]]`, and callouts (`> [!warning]`) are all core features.
3. PDFs link by basename: `[[birefringence_p18]]` opens `CMB/birefringence_p18.pdf` (works while the basename is unique).
4. `ai_notes/CLAUDE.md` is AI-agent context, not a study note — ignore it in graph view.
5. `.obsidian/`: shared settings are tracked; per-machine files (workspace, plugins) are git-ignored.
6. Version control: Obsidian does no git — `git status` / `git add` / `git commit` / `git push` from a terminal.

## Development

This repository is developed with qwen3.8-27b-nvfp4 local LLM (via Qwen Code).
