# TODO.md - Implementation Checklist

## Environment Setup
- [x] Install MiKTeX
- [x] Verify lualatex --version works

## Core Document Engineering
- [x] Build template.cls with BiDi, math, tables, figures, IEEE bibliography
- [x] Add footer and banner on every page
- [x] Verify BiDi rendering with a minimal test before full build
- [x] Verify footer and banner on title, TOC, and chapter pages

## Content
- [x] Hebrew abstract
- [x] Chapters 1 through 9 (Introduction through Conclusion)
- [x] Bibliography with 10 real sources

## QA and Verification
- [x] Define all 7 QA skills
- [x] Real BiDi verification via zoomed visual inspection
- [x] Real typeset verification, multiple real bugs caught and fixed
- [x] Real figure verification, rendering bug caught and fixed
- [x] Document every fix in qa_log.md including wrong turns

## Edge Cases Considered
- [x] Corrupted age column in raw survey data, disclosed not hidden
- [x] Sample size smaller than planned, disclosed in Limitations chapter
- [x] Chart data points are visual approximations, disclosed in qa_log.md
- [x] File-lock errors when recompiling, documented in README troubleshooting
- [x] PowerShell paste reliability issues, documented honestly

## Documentation
- [x] PRD.md, PLAN.md, TODO.md, README.md, qa_log.md all complete

## Remaining Before Submission
- [ ] Final clean recompile and visual check
- [ ] Rename final PDF to biu-rya1-ex04.pdf for course submission
- [ ] Push repository to GitHub
- [ ] Fill out the course's required Word to PDF submission template
- [ ] Confirm GitHub repo link is public and accessible
- [ ] Each team member submits individually, linking to the same GitHub repo
