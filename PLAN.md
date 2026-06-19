# PLAN.md - Architecture and Technical Plan

## 1. Repository Structure

- README.md, PRD.md, PLAN.md, TODO.md, qa_log.md at root
- main.tex - root document, loads template.cls, includes all chapters
- template.cls - custom document class
- references.bib - bibliography source
- chapters/ - one .tex file per chapter, input into main.tex in order
- figures/ - native TikZ and pgfplots diagrams and charts
- skills/ - one markdown file per QA skill
- main.pdf - final compiled deliverable

## 2. Build Workflow
Required because LaTeX resolves cross-references, citations, and the table of contents
over multiple passes.

## 3. template.cls Capabilities

- LuaLaTeX-native fonts via fontspec
- Hebrew and English BiDi via polyglossia and luabidi, with the David font for Hebrew
- Math support via amsmath and amssymb
- Tables via booktabs and array
- Figures via tikz and pgfplots
- IEEE bibliography via biblatex and biber
- Footer and banner via fancyhdr, applied to all page styles including the report
  class's default plain style used by title, TOC, and chapter-opening pages
- Chapter heading style via titlesec, loaded before fancyhdr to avoid a known page-style
  reset conflict

## 4. Figures

research_model_diagram.tex: native TikZ diagram showing three constructs (Technological
Innovation, Organizational Entrepreneurship, Employee Productivity) connected by labeled
H1, H2, H3 relationship arrows.

scatter_h1_tech_productivity.tex and scatter_h2_entrep_productivity.tex: native pgfplots
scatter charts plotting visually-approximated real data points consistent with the
study's actual reported correlation statistics.

## 5. QA Skills

Seven skills, each documented in its own file under skills/: qa-super, qa-bidi, qa-table,
qa-typeset, qa-img, qa-infra, qa-cls-version. Each defines its purpose, trigger
conditions, procedure, and pass and fail criteria.

## 6. Golden Rule Enforcement

No manual edits to typeset PDF output. All fixes applied to template.cls or the relevant
.tex source file, with every fix documented in qa_log.md including what broke, how it was
diagnosed, and what was changed.

## 7. Real Technical Risks Encountered

Documented fully and honestly in qa_log.md, including: a custom title page that was
ultimately abandoned after several unsuccessful targeted fixes in favor of LaTeX's
standard maketitle; unescaped ampersand characters causing repeated fatal compile
failures; a corrupted intermediate bibliography control file caused by interrupted
compiles; file corruption from interrupted multi-file paste operations; and TikZ and
pgfplots figures that compiled without error but failed to visually render until
simplified to basic primitives.
