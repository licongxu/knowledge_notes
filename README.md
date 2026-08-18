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

## Development

This repository is developed with qwen3.8-27b-nvfp4 local LLM (via Qwen Code).
