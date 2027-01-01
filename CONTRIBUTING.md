Contributing
============

You can contribute a new skill, a correction to a skill, an eval task or
a test run. You contribute with a pull request on GitHub.

This repo uses its own `eng-workflow` skill. Use the same skill to plan
and do your contribution.

# Make A Pull Request
1. Fork the repo on GitHub.
2. Clone your fork.
3. Check out the `development` branch.
4. Install the skills in your harness. Refer to
   [Install](.engomagic/doco/user-manual/introduction/install.md).
5. Start a session in your harness and run `/eng`. If the skills are
   installed as a plugin, run `/engomagic:eng`.
6. Tell the workflow to make a milestone of your own and the tasks for
   your change.
7. Do the tasks with the workflow. The workflow makes the branches and
   the commits, and merges each task into your milestone branch.
8. Push your milestone branch to your fork.
9. Open a pull request on GitHub. Set the base branch to `development`.
   Set the compare branch to your milestone branch.
10. A maintainer reviews the pull request and merges it.

Do not open a pull request into `staging` or `master`. The maintainers
make the releases.

If your pull request conflicts with other work, a maintainer corrects
the conflict.

# Rules For A Skill
The structure of a skill and the rules for its name are in
[Structure](README.md#structure). A new skill must also have these items:

- Its path in the `skills` list in `.claude-plugin/marketplace.json`.
- A row in the table in the README of its category.
- A row in the Skills table in the [README](README.md).
- One eval task or more in `evals/<skill>/`. Refer to
  [evals/README.md](evals/README.md).
- A page in the user manual.
- Each setting of the skill in the default settings block of
  `eng-workflow` and in the settings reference of the user manual.

# Rules For A Test Run
- A test run of an eval task in a new harness or with a new model is a
  contribution.
- Record the run as [evals/README.md](evals/README.md) tells you.
- A test run uses tokens. Run only the tasks that your change affects.

# Rules For Content
This repo is public. Do not put secrets, private names or paths outside
the repo in files, commit messages or branch names.

# Licence
Your contribution is published under the [MIT licence](LICENSE) of this
repo.
