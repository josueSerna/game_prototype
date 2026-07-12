# Contributing Guide

This document defines the workflow for contributing to the project.

Every contributor should follow these guidelines.

---

# Branch Strategy

Never work directly on the main branch.

Create a branch for every new task.

Examples

feature/player-movement

feature/enemy-ai

feature/inventory

fix/player-collision

fix/save-system

refactor/player-controller

docs/update-style-guide

---

# Branch Types

feature/

New features.

fix/

Bug fixes.

refactor/

Code improvements without changing behavior.

docs/

Documentation changes.

chore/

Project maintenance.

---

# Commit Convention

Use Conventional Commits.

Examples

feat: add player movement

feat: implement inventory system

fix: correct enemy collision

refactor: split player controller into components

docs: update architecture guide

chore: update project settings

---

# Commit Rules

Keep commits focused.

One commit = One logical change.

Good

feat: add jump mechanic

Bad

feat: jump, inventory, save system, ui

---

# Pull Requests

Before merging:

- Project builds successfully.
- No warnings.
- No unused variables.
- Documentation updated if necessary.
- Code follows Style Guide.
- Code follows Architecture Guide.

---

# Code Review Checklist

Before approving code, verify:

✔ Naming follows Style Guide.

✔ Variables are typed.

✔ No magic numbers.

✔ No duplicated code.

✔ Functions remain short.

✔ Scene organization is respected.

✔ Components have one responsibility.

✔ Signals are used when appropriate.

✔ No unnecessary dependencies.

✔ No commented-out code.

---

# General Rules

Prefer readable code.

Keep functions simple.

Avoid premature optimization.

Do not commit temporary files.

Do not commit debugging code.

Remove TODOs before releasing.

---

# Git Ignore

Never commit:

.godot/

.import/

export/

Temporary files.

Logs.

---

# Communication

Discuss architectural changes before implementing them.

Small improvements may be committed directly.

Large systems should be reviewed first.

---

# Goal

Maintain a clean, scalable and maintainable codebase.

Every contribution should improve the project.
