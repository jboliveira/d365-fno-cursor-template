# D365 F&O Cursor Template

Starter template for D365 Finance and Operations X++ extension projects with Cursor agent support.

## Install the xpp-fno plugin

Install the **[xpp-fno Cursor plugin](https://github.com/jboliveira/d365-fno-cursor-plugin)** (v1.1+) for skills, rules, agents, commands, and hooks:

```text
/add-plugin xpp-fno
```

The plugin provides 12 skills, 10 rules, 4 agents, 6 commands, and lifecycle hooks.

## Project-level hooks (Cloud Agents)

This template includes [`.cursor/hooks.json`](.cursor/hooks.json) and hook scripts for **Cloud Agents** and repos without the plugin installed locally. Paths are project-relative (`.cursor/hooks/`).

If you use the xpp-fno plugin in local IDE, you may rely on plugin hooks instead — remove duplicate project hooks to avoid double-firing.

## Orchestration

1. `/xpp-fno-plan` or `/xpp-fno-planner` — plan before coding
2. `/xpp-fno-implement` or `/xpp-fno-implementer` — build extensions
3. `/xpp-fno-review` or `/xpp-fno-reviewer` — pre-merge audit
4. `/xpp-fno-debug` or `/xpp-fno-debugger` — systematic debugging
5. `/xpp-fno-verify` — evidence-based quality verification

## Project-level agent overrides

The `.cursor/agents/` folder contains optional overrides (planner, implementer, reviewer, debugger). Install the plugin first.
