# Skill: qa-img
Verify figures are correctly placed, fully rendered, and correctly captioned.
Trigger: any figure added or edited.
Procedure: compile, check each figure shows its intended visual content and not a blank
or partially missing element, check captions and references resolve correctly, check no
overflow off the page.
Pass Criteria: all checks pass.
Real example: the research model diagram and both scatter charts initially compiled
without error but rendered
mkdir skills
@'
# Skill: qa-super
Master orchestration skill. Runs all other QA skills in sequence after any significant
change, and aggregates their pass/fail results.
Trigger: after any chapter is added or edited, after any template.cls change, before
considering a build final.
Procedure: run a full clean build, run qa-typeset against the log, visually inspect the
PDF running qa-bidi, qa-table, and qa-img checks, run qa-infra against folder structure,
run qa-cls-version if template.cls was touched, summarize each as pass or fail.
Pass Criteria: all sub-skills report pass.
