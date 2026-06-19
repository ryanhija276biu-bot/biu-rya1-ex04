# Skill: qa-typeset
Catch compilation errors and warnings after every build.
Trigger: after every lualatex or biber run.
Procedure: check terminal output or the log file for fatal errors, identify root cause by
verifying file contents directly rather than assuming a previous edit took effect, check
for warnings and decide if each is harmless or needs a fix.
Pass Criteria: zero fatal errors, warnings reviewed and resolved or explicitly accepted.
Real examples: this skill caught a missing makeatletter wrapper, a package load order
conflict, two unescaped ampersand characters, and a corrupted bibliography control file
caused by interrupted compiles.
