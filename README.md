# D365 F&O Cursor Template

Starter repository for **Dynamics 365 Finance and Operations** X++ extension projects with Cursor agent support.

**Platform scope:** D365 F&O only — not AX 2012 or Business Central.

## Quick start

1. Use this repo as a template or clone it for your F&O extension project.
2. Install the **[xpp-fno Cursor plugin](https://github.com/jboliveira/d365-fno-cursor-plugin)** (v1.1+):

   ```text
   /add-plugin xpp-fno
   ```

3. Replace placeholder folders with your ISV model metadata (`AxClass/`, `AxTable/`, etc.) using your **publisher prefix** on all new artifacts.
4. Open the project in Cursor and start an agent session — hooks detect Ax* folders and inject F&O context.

## What's included

| Component | Location | Purpose |
|-----------|----------|---------|
| Project hooks | [`.cursor/hooks.json`](.cursor/hooks.json) | Cloud Agent support — session context, write hints, implementer→reviewer chain |
| Agent overrides | [`.cursor/agents/`](.cursor/agents/) | Optional project-level planner, implementer, reviewer, debugger |
| Placeholder layout | `AxClass/` | Helps hooks recognize an F&O workspace (replace with real metadata) |

The plugin provides **12 skills**, **10 rules**, **4 agents**, **6 commands**, and lifecycle hooks for local IDE sessions.

## Plugin hooks vs project hooks

| | Plugin hooks | Project hooks (this template) |
|---|--------------|-------------------------------|
| Scope | All projects when plugin installed | This repo only |
| Runs in | Local IDE | Cloud Agents + local |
| Paths | `${CURSOR_PLUGIN_ROOT}` | `.cursor/hooks/` (project-relative) |

If you use the xpp-fno plugin locally, **do not** run both plugin hooks and project hooks — remove one set to avoid double context injection. See [AGENTS.md](AGENTS.md).

## Orchestration

1. `/xpp-fno-plan` or `/xpp-fno-planner` — plan before coding
2. `/xpp-fno-implement` or `/xpp-fno-implementer` — build extensions
3. `/xpp-fno-review` or `/xpp-fno-reviewer` — pre-merge audit
4. `/xpp-fno-debug` or `/xpp-fno-debugger` — systematic debugging
5. `/xpp-fno-verify` — evidence-based quality verification

## Maintainer: sync hooks from plugin

When the [xpp-fno plugin](https://github.com/jboliveira/d365-fno-cursor-plugin) hook scripts change, refresh this template:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/sync-hooks-from-plugin.ps1
```

Point `-PluginRoot` at your local plugin clone if not a sibling directory.

## See also

- [xpp-fno plugin](https://github.com/jboliveira/d365-fno-cursor-plugin) — skills, rules, agents, commands
- [AGENTS.md](AGENTS.md) — component inventory and orchestration

## License

MIT — see [LICENSE](LICENSE).
