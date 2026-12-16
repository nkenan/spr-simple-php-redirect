# AI agents in this repo

Which agents may work here, on which model, and what stays with the owner.
Written by `scripts/repo-duties.sh` of the framework repo (rules 1.31.0); keep it current by hand when the repo's agents change.

## Agents of this repo

Own agents: keine. This repo defines no agent of its own under `.claude/agents/`.

## Shared agents

This repo carries no `.nzm/project.json`, so no shared agent is configured for it yet.
Adding the manifest is what connects it to the shared agents of the framework repo.

## Autonomy

Per task: `1 frei` (the subagent decides), `2 orchestrator` (the orchestrator answers questions),
`3 empfehlung` (the orchestrator recommends, the owner gets a card), `4 owner` (every question goes
to the owner). Every brief names its level.

## Test command

keine — this repo has no test runner yet, so nothing gates a merge here.

## Stays with the owner

- Moving `stable`, force pushes and rewriting shared history
- Production deploys, unless this repo is listed in `autodeploy.repos` of `loop/limits.json`
- Deleting data or files outside the agent's own branch work
- Anything that costs money
