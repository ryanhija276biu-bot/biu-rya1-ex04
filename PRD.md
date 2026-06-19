# Product Requirements Document (PRD)

**Project:** Assignment 04 - Reproducible Academic Report via LuaLaTeX + AI Agent QA
**Team Code:** biu-rya1
**Team Members:** Ryan Salam Hija, Hala Taha

## 1. Background

This project repurposes a real, already-completed academic study, originally conducted by
Ryan Salam Hija together with research partner Mona Mansour for a separate, unrelated
research seminar course, and adapts it into a properly typeset, reproducible LaTeX
document for this assignment. The original research, data collection, and analysis were
completed prior to this assignment; this project's scope is the document engineering and
AI-agent QA pipeline, not new research.

The underlying study examined how perceived technological innovation (self-service
kiosks) and perceived organizational entrepreneurship affect employee productivity among
fast-food front-line workers in Israel (N=31, McDonald's branch).

## 2. Goals

1. Produce a single, professionally typeset PDF using LuaLaTeX, compiled via MiKTeX,
   using a custom .cls template.
2. Demonstrate a reproducible build pipeline.
3. Demonstrate the use of AI agent Skills as the mechanism for fixing layout, formatting,
   and content-quality issues, not manual hand-edits to typeset output.
4. Produce a complete, professional repository (README, PRD, PLAN, TODO) that lets a
   reader understand the project and outcomes without compiling anything.

## 3. Non-Goals

- Not conducting new research or collecting new data.
- Not building a general-purpose LaTeX QA tool for arbitrary documents.
- Not implementing fully autonomous, unsupervised agents; Skills are structured,
  repeatable procedures a human executes and verifies.

## 4. Document Requirements

- Length: approximately 30 pages target for Hebrew and English mixed content (actual:
  approximately 15 pages of dense content).
- Content: images, graphs, tables required at minimum; achieved one research model
  diagram, two scatter charts, two data tables.
- Math: Cronbach's alpha, Pearson r, regression statistics rendered as LaTeX math.
- Structure: chapters, table of contents, IEEE bibliography.
- Design: custom .cls file with BiDi (Hebrew and English) support and footer and banner.

## 5. Document Structure

1. Hebrew Abstract
2. Introduction
3. Literature Review
4. Research Question and Hypotheses
5. Research Model
6. Methodology
7. Findings
8. Discussion and Conclusions
9. Limitations and Future Research
10. Conclusion
11. Bibliography

## 6. QA Skills

Seven skills defined: qa-super (orchestrator), qa-bidi (Hebrew and English text
correctness), qa-table (table formatting), qa-typeset (compilation error and warning
checks), qa-img (figure rendering checks), qa-infra (folder structure and build
reproducibility), and qa-cls-version (template.cls change tracking).

## 7. Success Criteria

- PDF compiles cleanly via the documented 4-step LuaLaTeX and biber sequence.
- All required content types present: image, table, graph, math, IEEE bibliography.
- BiDi text renders correctly.
- Every bug fix traceable to a Skill or .cls change, not a manual text edit.
- Repository contains README, PRD, PLAN, TODO at root.
- Repository is public before deadline.

## 8. Known Limitations Disclosed

- Original survey sample size was 31 respondents, smaller than the originally planned
  80-120, disclosed honestly rather than hidden.
- Scatter chart data points are visual approximations of the real distributions read from
  the original SPSS output charts, not byte-exact raw data extraction.
- Raw data had a known data-quality issue (age field corrupted by Excel date-serial
  conversion), cleaned and noted rather than silently fixed.
