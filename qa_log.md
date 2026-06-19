# QA and Experiment Log

This file tracks real experiments, bugs found, and fixes applied during development.

## Entry 1 - Environment Setup and First BiDi Compile Test

Installed MiKTeX 26.5 (LuaHBTeX 1.25.7) on Windows. Compiled a minimal test document
mixing English and Hebrew text using fontspec, polyglossia, and luabidi, with Hebrew
rendered in the Windows-native David font. Result: PASS on first attempt, zero errors.
Visual check at high zoom confirmed correct word order, correct letter shaping, and
correct punctuation placement in both pure Hebrew and mixed Hebrew and English lines.
This validated the core technical approach before investing time in the full document.

## Entry 2 - Footer and Banner Bug, Found and Fixed Across Several Iterations

Built template.cls with a fancyhdr-based footer and banner. First compile: page numbers
worked but header banner and footer left and right text were missing on title, TOC, and
chapter pages. Root cause: the report document class forces a plain page style on these
specific pages, which by default overrides fancyhdr. Fixed by redefining the plain style
itself to match the custom fancy style. This required two more iterations: first, the
header banner text collided with the team code text because the full document title was
too long, fixed by using a short running title instead; second, titlesec was loaded after
fancyhdr and was silently resetting page styles via its internal chapter redefinition,
fixed by reordering titlesec to load before fancyhdr.

## Entry 3 - Custom Title Page: Multiple Failed Fixes, Eventually Abandoned

Attempted to build a fully custom title page command for more visual control than
maketitle. Hit an identical Misplaced crcr compile error across four consecutive fix
attempts: missing makeatletter wrapper (added, did not fix it), at-title used without
proper paragraph context for embedded line breaks (fixed with a minipage wrapper, did not
fix it), and bypassing the at-title mechanism entirely with an explicit argument (still
not verified working before a time-pressure decision was made). Under same-day deadline
pressure, the decision was made to abandon the custom title page entirely and revert to
LaTeX's standard, well-tested maketitle command, while keeping the parts of earlier fixes
that were independently verified working, specifically the page-style override that
correctly applies the footer and banner to maketitle's title page too. This is documented
as a legitimate engineering decision: removing a fragile mechanism rather than continuing
to patch it blindly under time pressure.

## Entry 4 - Full Content Build and Real Compile Bugs

After the template stabilized, all chapters, the bibliography, and three native figures
(one TikZ research model diagram, two pgfplots scatter charts) were written. The first
full compile surfaced several real, distinct bugs:

Bug: an unescaped ampersand character in chapter 2 body text (R and D) caused a fatal
Misplaced alignment tab character error. Fixed by escaping it.

Bug: a second, separate unescaped ampersand in the bibliography file itself (a journal
name containing an ampersand) caused the identical error to persist even after the first
fix, and was substantially harder to diagnose because the error's reported line number
pointed at citation-expansion text rather than directly at the bibliography file. Found by
directly searching the bibliography file for any remaining ampersand character rather than
continuing to guess from error line numbers.

Bug: biber repeatedly reported the main bibliography control file as malformed. Traced to
lualatex compile runs being manually interrupted before they finished writing that file.
Fixed by always letting lualatex run to full completion, including past citation warning
messages on a first pass, rather than aborting early.

Bug: a chapter file was found to contain a mix of leftover content from a different
chapter, a stray terminal artifact, and the correct intended content, caused by a
multi-file paste operation being interrupted mid-stream. This produced a visible duplicate
chapter in the compiled output with incorrect downstream chapter numbering. Fixed by
directly inspecting the actual file contents rather than assuming a previous paste had
succeeded, then rewriting the file cleanly.

Bug: the TikZ research model diagram and both pgfplots scatter charts compiled without any
error but rendered with no visible boxes, arrows, or plotted data points, only text
labels. Root cause not fully isolated under time constraints. Resolved pragmatically by
rewriting all three figures using only basic, unstyled TikZ and pgfplots primitives
instead of custom named styles, which restored correct visual rendering. This is
documented as a known simplification traded for reliability under deadline pressure.

## Overall Lesson

A recurring pattern across this entire project was that assuming a file edit or paste
operation had succeeded, without directly verifying the actual file contents afterward,
repeatedly cost debugging time. Shifting to a discipline of always verifying file contents
directly before trusting them resolved each subsequent bug significantly faster. This is
considered one of the genuine practical takeaways of the project's QA process.

## Final Status

The full document compiles cleanly via the documented four-step build sequence. All
chapters are present with correct numbering. Citations and the IEEE bibliography render
correctly. All three figures render with visible content. A Hebrew abstract is present,
satisfying the BiDi requirement. The footer and banner are present on all pages. The
document is considered complete for submission purposes, at approximately 15 pages of
dense Hebrew and English mixed academic content.
