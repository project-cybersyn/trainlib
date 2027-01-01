# Agent guidance

This project is a monorepo for one or more Factorio mod(s). The primary programming language is Lua. Node.js is used for tooling.

## Agent-specific files

Store all files intended for coding agents inside the root-level `.agents/` directory or one of its subdirectories. This includes, but is not limited to, agent guidance and documentation, repository memory, plans, notes, state, and handoff files. Files should be formatted in an agent-agnostic manner that ensures multiple distinct coding agents can operate simultaneously or with seamless handoff.

Use `.agents/AGENTS.md` as the base guidance document. Put any additional agent-specific material in `.agents/` (or an appropriate subdirectory), rather than adding agent-only files elsewhere in the repository. Keep ordinary project documentation and source files in their normal locations.

## Project Structure

- `/.agents` - Directory for agent instructions and data.
- `/mods/**` - Individual Factorio mods; each subdirectory is the root of a mod.
- `/site` - Docusaurus docsite.
- `/tests` - All tests for all mods in the repo go here.
