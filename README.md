# STAGE Playbook

Developer environment setup + Claude Code skills for STAGE projects.

## Quick start

```bash
# 1. Clone
git clone https://github.com/Ankit-Saxena8800/Ankit-Saxena.git stage-playbook
cd stage-playbook

# 2. Run setup — pick your project
./setup.sh
```

```
[A] All Projects
[1] Mobile App
[2] Express Backend
[3] Nest Backend
[4] STAGE Web App
```

The script installs everything you need for your chosen project and drops the GSTACK skills into your repo.

## Skills

Run these inside any STAGE project (after `./setup.sh` has been run there):

| Skill | What it does |
|-------|-------------|
| `/review` | Adversarial code review — finds correctness, security, and perf issues |
| `/qa` | Pre-merge QA checklist — lint, types, tests, manual checks |
| `/ship` | Pre-ship validation + creates the PR |

## What gets installed

| Project | Tools |
|---------|-------|
| Mobile App | JDK 17, Android Studio, React Native CLI |
| Express Backend | Node.js, pnpm |
| Nest Backend | Node.js, pnpm, NestJS CLI |
| STAGE Web App | Node.js, pnpm |
| All | Claude Code, Homebrew, Git |
