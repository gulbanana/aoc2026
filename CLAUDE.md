# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Purpose

Advent of Code 2026 solutions. The user is learning **Roc 0.1.0** (released 2026-11-30, the new Zig-based compiler) through these puzzles, so the goal is idiomatic, modern Roc rather than just working code. 

## Layout

- `day/N/` holds one puzzle: `input` (the puzzle input) plus one or more `.roc` apps.
- Each app's filename is a word from the puzzle story (`shed.roc`, `robot.roc`, `forest.roc`), not `main.roc`.
- When parts 1 and 2 share code, it goes in a module beside the apps (e.g. `day/2/Farm.roc`) and each app imports it with `import Farm exposing [...]`. Day 2's `rewrite.roc` (part 2) prints a rewritten program that is meant to be piped into `robot.roc` (part 1).
- Puzzle text (`day/N/puzzle.txt`) is not in the working copy - Claude isn't meant to solve the puzzles, just consult on Roc.

## Commands

Run these from inside the day's directory: imports are resolved relative to the app, and some apps open `input` by relative path.

```sh
roc robot.roc < input        # run (day 2+ read stdin; day 1 opens ./input itself)
roc --opt=speed robot.roc < input
roc test Farm.roc            # run top-level `expect`s in a module and everything it imports
roc check robot.roc          # type-check only
roc fmt .                    # format (tabs for indentation)
```

Tests are top-level `expect` lines placed next to the code they check, often using the puzzle's worked example as a small inline fixture.

## Version control

The repo uses **jj** (colocated with git), not git directly. `master` is the main bookmark; work in progress sits on top of it as undescribed or "wip" changes.

## Roc 0.1.0 notes

Most Roc material online, and most prior knowledge, describes the old compiler and syntax and is wrong for 0.1.0. Check claims against the real thing before suggesting them:

- Builtins (`List`, `Dict`, `Str`, `Iter`, `Stream`, numbers) are embedded as text in `/opt/homebrew/Cellar/roc/0.1.0/libexec/roc`. Extract them with `strings -n 1` and search for `Builtin :: [].{`.
- The basic-cli 0.28.1 platform source is in `~/.cache/roc/packages/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr/`.
- Write a small scratch program and run it to test a behaviour before recommending it.

Features of the language as used here: `snake_case` names, `|args|` lambdas, method-call syntax (`list.map(f)`) alongside `|>` pipes, `?` and `??` for `Try`, `for` loops with `var $name` mutable locals, `match`, string interpolation `"${x}"`, and `Name :: [].{ ... }` to define a namespace of functions in a module.
