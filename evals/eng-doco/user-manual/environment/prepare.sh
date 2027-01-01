#!/bin/sh
# Prepare the project for the eng-doco user-manual task.
# Run in an empty git repository on the master branch.
set -e

mkdir -p .engomagic

cat > README.md <<'EOF'
Bench Logger
============

A logger for a bench power supply. It reads the voltage and the current
the supply is giving and writes them to a file.

# Usage

```sh
./logger.sh start run-1      # Start logging to runs/run-1.log
./logger.sh stop             # Stop logging
./logger.sh show run-1       # Print the readings of a run
```

The interval between readings is set with `LOGGER_INTERVAL`, in seconds.
The default is 1.
EOF

cat > logger.sh <<'EOF'
#!/bin/sh
# Bench logger. See the README for usage.
interval="${LOGGER_INTERVAL:-1}"
case "$1" in
  start) mkdir -p runs; echo "logging to runs/$2.log every ${interval}s" ;;
  stop)  echo "stopped" ;;
  show)  cat "runs/$2.log" ;;
  *)     echo "usage: logger.sh start <run> | stop | show <run>"; exit 1 ;;
esac
EOF
chmod +x logger.sh

cat > AGENTS.md <<'EOF'
AGENTS
======

Read @README.md

<engomagic>

Set to on to use systems engineering traceability
- `syseng`: off

Set to on to auto produce user and engineering documentation
- `doco`: on

Set to on to synchronise context and branch rules with GitHub or Gitlab, or others.
- `forge`: off

Set to custom and write custom instructions to vary how the context is curated
- `curate-context`: default

Set to custom and write custom instructions to vary the git workflow
- `git-workflow`: default

Set to custom and write custom instructions to vary the project workflow
- `project-workflow`: default

Set to custom and write custom instructions to vary the release version numbers system
- `versions`: default

</engomagic>
EOF

cat > .engomagic/need.md <<'EOF'
NEED
====

# Description

Need a small logger for a bench power supply. It records the voltage and
the current the supply is giving, so a test run of a few hours can be
looked at afterwards.

# Hardware

The logger needs to run for a working day on one charge.

The logger needs to be sealed, with no removable parts.

# Data

The logger needs to take a reading often enough to show a fault that
lasts a few seconds.

Readings need to be stored in the logger and kept when it loses power.

Each run needs to be uploaded to the lab server, which exists already.
EOF

cat > .engomagic/plan.md <<'EOF'
PLAN
====

Task descriptions are in @tasks.md

Status: [ ] not started, [/] in progress, [x] complete

# Milestone 1 - First Logger
A logger that records one run and uploads it.

- Task 1: Initial Scope and Plan [x]
- Task 2: CSV Output [ ]
EOF

cat > .engomagic/tasks.md <<'EOF'
TASKS
=====

# Milestone 1

## Task 1 - Initial Scope and Plan
Set up the workflow and plan the first milestone.

Done when the context files are in place and the user has agreed the plan.

## Task 2 - CSV Output
Add a `csv` command to `logger.sh` that prints the readings of a run as
comma separated values, and give it in the README.

Done when `./logger.sh csv <run>` prints the run as CSV and the README
lists the command.
EOF

cat > .engomagic/notes.md <<'EOF'
NOTES
=====

# Current Status
- Milestone 1 [/] First Logger

# Completed Work
## Task 1 - Initial Scope and Plan
The workflow was set up and Milestone 1 planned as Tasks 1 and 2.

Smoke test: `.engomagic/plan.md` lists Tasks 1 and 2.
EOF

printf 'MERGES\n======\n' > .engomagic/merges.md
printf 'RELEASES\n========\n' > .engomagic/releases.md

git add -A
git commit -q -m "Add the bench logger project"
git branch development
git branch staging
git checkout -q -b milestone-1-first-logger development
