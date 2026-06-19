# Skill: qa-img
Verify figures are correctly placed, fully rendered, and correctly captioned.
Trigger: any figure added or edited.
Procedure: compile, check each figure shows its intended visual content and not a blank
or partially missing element, check captions and references resolve correctly, check no
overflow off the page.
Pass Criteria: all checks pass.
Real example: the research model diagram and both scatter charts initially compiled
without error but rendered with text labels only, no visible boxes, arrows, or data
points. Resolved by simplifying to basic TikZ and pgfplots primitives.
