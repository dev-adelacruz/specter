# specter

A Claude Code skill for product managers and technical leads. Specter handles the full upstream workflow — from a raw product idea to a structured PRD to an ordered Jira backlog — directly inside Claude Code.

---

## Modes

| Command | What it does |
|---|---|
| `/specter configure` | Collect and save workspace settings (GitHub repo, Slack channel, Jira project) |
| `/specter prd [prompt]` | Generate a full, structured Product Requirements Document for any product idea |
| `/specter pm [PRD link or content]` | Scan the codebase, create ordered Jira tickets from the PRD, notify Slack per ticket |

---

## Mode Details

### `configure` — Workspace Setup

Run once before using `pm` mode. Collects three settings:

| Setting | Example |
|---|---|
| GitHub Repository | `myorg/myapp` |
| Slack Channel | `#dev-notifications` |
| Jira Project Code | `AT` |

Saved to `specter/config.md` in your skills directory. Also checks whether Jira, Slack, and Google Drive integrations are connected.

---

### `prd` — PRD Generator

Generates a comprehensive, structured PRD from a plain-language prompt. All design decisions — tech stack, architecture, platform — are derived from your prompt. Nothing is assumed.

**PRD sections produced:**
1. Executive Summary
2. Problem Statement
3. User Personas
4. Goals & Success Metrics
5. Scope (In / Out)
6. Epics & Features with MoSCoW prioritization and acceptance criteria
7. Technical Constraints & Assumptions
8. Open Questions
9. Appendix

Each epic is labeled Must Have / Should Have / Could Have / Won't Have. Every feature includes a user story and acceptance criteria formatted for direct use in Jira.

**Output:** saved to Google Drive (if connected) or as a downloadable `.docx`.

---

### `pm` — Codebase-Aware Ticket Creator

Reads a PRD, scans the current codebase to detect which features are already implemented, and creates only the remaining Jira tickets — with embedded execution order and dependency chains.

**Safe to run at any stage** — kickoff, mid-development, or on a template codebase. Specter detects and skips features that are already built.

**Detection confidence levels:**

| Level | Meaning |
|---|---|
| ✅ Implemented | Routes + models + UI + (ideally) tests all present |
| ⚠️ Partial | Some files exist but logic is incomplete or unverified |
| ❌ Not Found | No matching files detected |

**Ticket status mapping:** Implemented → Done · Partial → In Progress · Not Found → To Do

Each ticket description includes:
- User story and acceptance criteria
- Codebase detection evidence
- Developer execution sequence number
- Dependency chain (depends on / blocks)

After creating all tickets, Specter sends one Slack notification per ticket to the configured channel.

---

## Requirements

- [Claude Code](https://claude.ai/code) installed and authenticated
- **`pm` mode:** Atlassian MCP configured (Jira access)
- **`pm` mode:** Slack MCP configured (ticket notifications)
- **`prd` mode:** Google Drive MCP configured (auto-save — optional, falls back to `.docx`)

---

## Install

### Option 1 — Script (recommended)

```sh
bash <(curl -fsSL https://raw.githubusercontent.com/dev-adelacruz/specter/main/install.sh)
```

Or if you've already cloned the repo:

```sh
bash ~/.claude/skills/specter/install.sh
```

The script prompts you to choose between a global install (available in all projects) or a project-local install (this project only).

### Option 2 — Manual

**Global** (available in all Claude Code projects):

```sh
git clone https://github.com/dev-adelacruz/specter.git ~/.claude/skills/specter
```

**Project-local** (this project only — run from the project root):

```sh
git clone https://github.com/dev-adelacruz/specter.git .claude/skills/specter
# Optionally exclude from git:
echo '.claude/skills/' >> .gitignore
```

Restart Claude Code after installing. The skill is picked up automatically on next launch.

---

## Setup

After installing, run configure mode once to save your workspace settings:

```
/specter configure
```

Specter will prompt for your GitHub repo, Slack channel, and Jira project key, then confirm your MCP integrations.

---

## Update

```sh
git -C ~/.claude/skills/specter pull
```

---

## Typical Workflow

```sh
# 1. Configure once per workspace
/specter configure

# 2. Generate a PRD from your product idea
/specter prd "A SaaS platform for managing software licenses across enterprise teams"

# 3. Turn the approved PRD into an ordered Jira backlog
/specter pm [paste PRD or provide Drive link]
```

Or use [orc](https://github.com/dev-adelacruz/orc) to run this entire workflow — plus implementation — as a single automated pipeline.

---

## Uninstall

```sh
rm -rf ~/.claude/skills/specter
```
