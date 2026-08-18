# Knowledge notes — cosmology & theoretical physics

Personal study vault in **Obsidian + Markdown**. Help me learn, connect ideas, and write clear linked notes — not ship production code.

## Project overview

- **Obsidian vault root:** `/scratch/scratch-lxu/knowledge_notes`
- **Markdown notes:** `ai_notes/` (this directory — write study notes here)
- **PDF sources:** `CMB/`, `theory_cosmo/`, `string_theory/` (read-only)
- **Templates:** `templates/study-note.md`
- **Agent config:** `ai_notes/CLAUDE.md`, `ai_notes/AGENTS.md` (do not overwrite with study content)

### Directory map

| Path | Contents |
|------|----------|
| `ai_notes/` | Obsidian Markdown study notes **and** agent instructions |
| `ai_notes/CLAUDE.md` | Agent entrypoint (this file) |
| `ai_notes/AGENTS.md` | Symlink → `CLAUDE.md` (Qwen / Cursor) |
| `CMB/` | Source PDFs — polarized CMB, birefringence, axions |
| `theory_cosmo/` | Source PDFs — perturbations, EFT, Komatsu lectures |
| `string_theory/` | Source PDFs — Tong string theory |
| `templates/` | Obsidian note templates |

## How to help me study

1. **Explain before solving.** State assumptions, definitions, and what is being approximated.
2. **Use standard physics notation.** Natural units where conventional ($c = \hbar = 1$); cosmology often $a = 1$ today; specify unit system when it matters.
3. **Cite sources.** When summarizing a PDF, name the file and section/equation if possible.
4. **Separate facts from guesses.** Label speculation, hand-waving, and steps I should verify.
5. **Prefer short, durable notes.** Bullet summaries, key equations, physical interpretation, common pitfalls.
6. **Connect topics.** Use Obsidian wikilinks across notes (e.g. birefringence ↔ axions ↔ CMB polarization).

## Obsidian conventions

- **Vault:** open `/scratch/scratch-lxu/knowledge_notes` as the Obsidian vault.
- **Write notes in** `ai_notes/` as `kebab-case-topic.md` — flat folder, topic via YAML `tags:`.
- **Do not** write study notes in `CMB/`, `theory_cosmo/`, or `string_theory/` (PDFs only).
- **Do not** edit `CLAUDE.md` or `AGENTS.md` unless I ask to change agent instructions.
- **Link notes:** `[[note name]]` or `[[note name|display text]]`.
- **Link PDFs:** `[[axion_cosmology_review]]` (Obsidian resolves by filename in vault).
- **Tags:** YAML `tags:` list and/or inline `#tag` (prefer YAML for status/topic).
- **Math:** `$...$` inline, `$$...$$` display blocks (Obsidian LaTeX).
- **Filenames:** `kebab-case-topic.md` for evergreen notes; `YYYY-MM-DD-topic.md` for session notes.
- **Frontmatter:** always include `title`, `date`, `tags`, `source`, `status`.
- **Callouts** (optional): `> [!note]`, `> [!question]`, `> [!warning]` for pitfalls.

Copy from `templates/study-note.md` when creating a new note.

## Note format (when writing files)

Save to `ai_notes/<name>.md`:

```markdown
---
title: EFT of large-scale structure
date: 2026-08-18
tags:
  - theory_cosmo
  - eft
  - draft
source: "[[eftcosmowhitepaper]]"
prerequisites:
  - "[[FRW cosmology]]"
status: draft
aliases:
  - EFT LSS
---

# EFT of large-scale structure

> **Source:** [[eftcosmowhitepaper]] (§2.3)
> **Prerequisites:** [[FRW cosmology]], conformal time

## Key ideas
- ...

## Definitions
- ...

## Main equations
$$
\delta_m = ...
$$

## Physical interpretation
...

## Open questions
- ...

## Related
- [[birefringence overview]]
- [[axion-cosmology-intro]]
```

For long derivations, show steps; skip algebra I can do myself unless I ask for full detail.

## Conventions

- **Cosmology:** $\Omega_i$, $h$, $H_0$, comoving vs physical distances — state which.
- **Perturbations:** specify gauge (Newtonian, comoving, etc.) when discussing LSS/EFT.
- **Fourier conventions:** state $P(k)$ definition if used ($\langle \delta(\mathbf{k})\delta^*(\mathbf{k}')\rangle$, etc.).
- **Signs & factors of $2\pi$:** be explicit; flag when conventions may differ from a reference.

## Commands & tools

No build system. Typical tasks:

- Summarize or explain a PDF (I may paste excerpts or point to a path)
- Check a derivation or dimensional analysis
- Draft or refine Markdown notes in `ai_notes/`
- Build concept maps or reading order across the vault

If you run Python/sympy for a check, keep scripts minimal and disposable in `ai_notes/` unless I ask to keep them.

## Boundaries

- Do **not** edit PDFs in `CMB/`, `theory_cosmo/`, or `string_theory/`.
- Do **not** invent citations, experimental numbers, or paper claims — say when you are unsure.
- Ask before large refactors of the folder layout or renaming source PDFs.
- Personal paths on this cluster stay in this file; do not copy them into shared notes unless I ask.

## Qwen / agent specifics

- Vault root `AGENTS.md` → `ai_notes/CLAUDE.md`; local `ai_notes/AGENTS.md` → `CLAUDE.md`.
- Run `/memory show` in Qwen Code to confirm context is active.
- For Claude Code: `ai_notes/CLAUDE.md` is the entrypoint.

## Session start (optional)

When I begin a study session, I may say:

> Topic: [e.g. EFT of LSS]
> Source: [PDF or lecture]
> Goal: [summary | derivation | problem set | connect to X]

Use that to scope the reply.
