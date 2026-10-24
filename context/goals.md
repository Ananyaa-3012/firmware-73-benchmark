# Goals

The project's goals, derived from `primary_question.md`. project-setup drafts the first
ones with the researcher; idea-goals keeps them up to date (progress only with a link to
the evidence). Tools read this file — `tools.status.experiments index` maps every
experiment to its goals in `experiments/INDEX.md` — so keep each goal in this shape:

```markdown
## G1: <the goal in one line>
- **Done when:** <what result, shown how, would close this goal>
- **Status:** open
- **Progress:**
  - <date> — <what moved> — <evidence: session file, run id or analysis report>
```

- Ids are `G1`, `G2`, … in order. An id is never reused or renumbered: a goal that is
  given up keeps its id with status `dropped`.
- **Status** is one of `open`, `in progress`, `done`, `dropped`
  (config `experiment_docs.goal_statuses`).
- An experiment names the goal(s) it serves on its spec's `- **Goal:** G2` line
  (one or more ids, e.g. `G1, G3`).
- After changing a goal, regenerate the map:
  `"$RESEARCH_PIPELINE_ENV/bin/python" -m tools.status.experiments index --project <root>`.

(no goals yet — project-setup writes the first ones with the researcher, below this line)
