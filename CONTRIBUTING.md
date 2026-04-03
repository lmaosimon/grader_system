# Contributing

This repository mixes one primary Rails application with archived coursework prototypes. Contributions should stay focused on the flagship application in [`FinalProject`](./FinalProject).

## Workflow

1. Describe the bug, regression, or improvement in an issue or pull request summary.
2. Keep changes scoped to the relevant module or controller flow.
3. Run the Rails test suite from [`FinalProject`](./FinalProject) before opening a pull request.

```bash
cd FinalProject
bundle exec rails db:setup
bundle exec rails test
```

## Scope Guidance

- Prefer improvements that increase maintainability, setup reliability, or documentation quality.
- Treat `Lab3`, `Lab4`, and `Lab5` as archived reference work unless a change clearly belongs there.
