# Skill: qa-table
Verify tables render with correct alignment, no overflow, and correct headers.
Trigger: any table added or edited.
Procedure: compile, check column alignment under headers, check for overflow off the page
margin, check the log for Overfull hbox warnings pointing at a table.
Pass Criteria: no misalignment, no overflow, no related warnings.
