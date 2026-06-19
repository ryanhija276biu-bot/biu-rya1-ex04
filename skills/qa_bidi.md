# Skill: qa-bidi
Verify Hebrew and English text render correctly when mixed, including word order, letter
shaping, and punctuation placement.
Trigger: any time Hebrew content is added or edited, or font and language configuration
changes.
Procedure: compile, zoom in on every page with Hebrew text, check word order and letter
shaping, check mixed-language lines do not reverse or reorder either language's words,
check punctuation position.
Pass Criteria: all checks pass with no visible defects.
Real example: a minimal mixed Hebrew and English test document was verified at high zoom
and passed cleanly on the first attempt, validating the font and BiDi configuration before
use in the full document.
