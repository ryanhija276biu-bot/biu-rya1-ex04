# Skill: qa-infra
Verify the repository folder structure matches the documented architecture and the build
is reproducible from a clean state.
Trigger: before any commit considered a milestone, and before final submission.
Procedure: compare actual folder structure against PLAN.md, delete all generated build
artifacts, run the full build sequence from this clean state, confirm it succeeds.
Pass Criteria: folder structure matches the plan, clean-state build succeeds.
Real example: this skill's clean-and-rebuild step was used directly to diagnose and
resolve a corrupted bibliography control file issue.
