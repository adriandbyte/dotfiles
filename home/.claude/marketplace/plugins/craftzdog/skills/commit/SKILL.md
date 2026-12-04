---
name: commit
description: Write a Conventional Commits message for the current changes and create the commit. Used by the claude_commit fish function (lazygit "C" key).
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git log:*), Bash(git add:*), Bash(git commit:*)
disable-model-invocation: true
---

# Commit the current changes

## Context

- Status: !`git status --short`
- Staged diff: !`git diff --cached`
- Unstaged diff: !`git diff`
- Recent commits (match their style): !`git log --oneline -10`

## Steps

1. If nothing is staged, stage the changes with `git add -A`. If something is already staged, commit only what is staged.
2. Write the message in Conventional Commits format, the same format cz-git produces:
   - Subject: `<type>(<optional scope>): <summary>`, imperative mood, lowercase, no trailing period, at most 72 characters.
   - Types: feat, fix, docs, style, refactor, perf, test, build, ci, chore, revert.
   - Add a body only when the "why" is not obvious from the subject. Wrap at 72 characters.
   - Follow the language and conventions of the recent commits.
3. Do not add `Co-Authored-By` lines or any mention of Claude or AI tooling.
4. Run `git commit` once with the message (use a heredoc for multi-line messages). Do not push, amend, or use `--no-verify`.
5. If a hook fails, report the error and stop.
