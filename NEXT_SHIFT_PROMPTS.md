# Next Shift Prompts - Yoda Master Development

> 10 prompts to advance the Yoda Master system in the next session.

---

## 1. Cron Job Scheduler
> "Create a cron-based scheduler that runs `yoda_master.sh full` nightly at 2 AM. Include a log rotation system that keeps the last 30 days of run logs."

## 2. Interactive Menu System
> "Add an interactive TUI (terminal UI) menu to yoda_master.sh using `dialog` or `whiptail` so users can select operations visually instead of remembering commands."

## 3. Repo Health Dashboard
> "Build a `yoda_master.sh dashboard` command that generates a markdown report showing: repo count, total disk usage, last sync date per repo, unpushed commits, and stale branches."

## 4. Notification System
> "Add Termux notification support (`termux-notification`) to alert when sync fails, backup completes, or disk usage exceeds threshold. Include optional webhook support for Discord/Slack."

## 5. Selective Sync
> "Add a `.yoda-ignore` file that lists repos to skip during sync/backup/clean operations. Support glob patterns like `ELECTRICIAN-*` to skip groups."

## 6. Diff Report Generator
> "Create a `yoda_master.sh changelog` command that generates a combined changelog across all repos for the past N days, showing commits grouped by repo."

## 7. Dependency Auditor
> "Build a script that scans all repos for `package.json`, `requirements.txt`, and `Cargo.toml`, then reports outdated dependencies and known vulnerabilities."

## 8. Template Generator
> "Create a `yoda_master.sh new [project-name] [template]` command that scaffolds new projects from templates stored in `__TEMPLATES__/` with pre-configured git, README, and CI."

## 9. Remote Fleet Sync
> "Add SSH-based remote sync so Yoda can manage repos across multiple machines. Store remote configs in `~/.yoda/remotes.json` and support `yoda_master.sh sync --remote [name]`."

## 10. Self-Update Mechanism
> "Implement `yoda_master.sh update` that pulls the latest toolbox scripts from a GitHub repo, verifies checksums, and replaces local copies. Include rollback if verification fails."

---

## Bonus: Integration Ideas

- Wire Yoda into Claude Code as a custom MCP tool
- Create a `yoda_master.sh ai [question]` that pipes repo context to an LLM
- Build a web dashboard using simple Python HTTP server
