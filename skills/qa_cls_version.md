# Skill: qa-cls-version
Ensure every change to template.cls is version-tracked with a changelog entry.
Trigger: any edit to template.cls.
Procedure: note the current version before editing, increment the version and add a
changelog entry describing what changed and why after editing, verify the ProvidesClass
line matches the header comment.
Pass Criteria: version incremented, changelog entry present and accurate, strings match.
Real example: template.cls went through versions 1.0 through 1.6 over the course of
development, each with a documented reason in the file's own changelog header.
