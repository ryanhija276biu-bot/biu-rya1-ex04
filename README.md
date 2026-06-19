# Assignment 04 - Reproducible Academic Report via LuaLaTeX + AI Agent QA

**Team Code:** biu-rya1
**Team Members:** Ryan Salam Hija, Hala Taha
**Course:** L07 - LLMs & AI Agents

## What This Project Is

This project converts a real, previously-completed academic research study into a
professionally typeset, reproducible PDF document using LuaLaTeX, compiled via MiKTeX,
with a custom document class (template.cls). The underlying research examines how
technological innovation (self-service kiosks) and organizational entrepreneurship affect
front-line employee productivity in a fast-food chain in Israel (N=31).

Per the assignment Golden Rule, every bug or formatting issue encountered during
development was fixed by editing template.cls or the source .tex files, never by manually
patching the rendered PDF output. The full, honest debugging process is documented in
qa_log.md.

## Repository Structure

- README.md - this file
- PRD.md - product requirements
- PLAN.md - technical architecture
- TODO.md - implementation checklist
- qa_log.md - real development and debugging log
- main.tex - root LaTeX file
- template.cls - custom document class
- references.bib - IEEE-style bibliography
- chapters/ - one .tex file per chapter
- figures/ - native TikZ and pgfplots diagrams and charts
- skills/ - QA Skill definitions
- main.pdf - final compiled deliverable

## Setup Instructions

1. Install MiKTeX from https://miktex.org/download
2. Restart your computer after install
3. Verify with: lualatex --version
4. Clone this repository

## How to Build
Troubleshooting: if you get a file-write error, close the PDF viewer first. If biber
reports a malformed .bcf file, delete all generated build files and rebuild from a clean
state, letting each command finish completely before running the next.

## Document Contents

The final PDF is approximately 15 pages, Hebrew and English mixed, and includes a Hebrew
abstract, 10 chapters, a native research model diagram, two native scatter charts, two
data tables, real statistical formulas, a full IEEE bibliography, and a professional
footer and banner on every page.

## QA Skills

Seven QA skills are defined in skills/: qa-super, qa-bidi, qa-table, qa-typeset, qa-img,
qa-infra, and qa-cls-version. Each was exercised for real during development; see
qa_log.md for the actual bugs each one caught.

## A Note on Process

This project was built collaboratively with an AI assistant acting as a technical
co-pilot, under time pressure toward a same-day deadline. The development process
included multiple real debugging cycles, documented honestly in qa_log.md rather than
omitted, per the assignment's emphasis on documenting the real thinking process.
