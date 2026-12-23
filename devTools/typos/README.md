# Checking game spelling

Install [uv](https://docs.astral.sh/uv/) and Git 2.41 or newer. Run the commands
below from this directory. The first run creates a local virtual environment
and installs the version of `typos` recorded in `uv.lock`. The project requires
Python 3.11 or newer. uv can install a compatible interpreter if needed.

## Check your edits

```sh
cd devTools/typos
uv run --locked python check.py --base HEAD
```

This checks staged and unstaged edits to tracked files across the repository.
Stage new files before checking them. To check a branch against Ormael's
development branch, fetch the latest changes and compare from the fork point.

```sh
git fetch origin master-wip
uv run --locked python check.py --base "$(git merge-base HEAD origin/master-wip)"
```

Replace `origin` with the name of your upstream remote if needed. Omit
`--base` to scan all tracked prose, including existing issues.

```sh
uv run --locked python check.py
```

The checker prints file names, line numbers and suggestions. It exits with
status 1 for spelling findings and never rewrites files. Review each
suggestion in context. A name, a joke or a speaker's accent can look like a
mistake.

## How the check works

The GitHub workflow checks pushes and pull requests. A manual run checks the
whole project and can fail on existing spelling issues. For a diff, the
checker subtracts occurrences of each suspect word in removed lines from
those in added lines within the same hunk. Editing a sentence can therefore
leave an existing word untouched without triggering another warning.

`check.py` extracts quoted ActionScript strings under `classes/classes` and
`classes/coc`, story XML under `content`, and Markdown. It skips common code
and markup patterns, then pipes the text to the spelling checker and maps
each finding back to a source line. Extraction is heuristic and the tool
does not check grammar.

## Preserve character voices

Add lowercase words to the exact repository path under `[voices]` in
`ignore.toml`. For example, Zenji's entry allows `someting` in his scenes.
If he speaks in another file, add just the spellings used there to that
file's entry. Each exception covers the whole file, including narration.
Reserve `common` for names and terms shared throughout the game.

Use `exact` for case-sensitive tokens that the checker would otherwise split.
For example, allowing `FoM` still catches a standalone `fo` in a sentence.

## Develop the checker

Run the regression suite and then check your changes against a real diff.

```sh
uv run --locked python -m unittest discover -v
uv run --locked python check.py --base HEAD
```

Add regression cases to `test_check.py` when changing extraction or filtering.
For a voice exception, test that the word still produces a warning in a
different file. Tests use the actual spelling engine with small sample diffs.

To upgrade the dictionary and CLI, update the exact `typos` version in
`pyproject.toml` and run `uv lock`. Run the tests and compare full scan results
before and after the upgrade. Include both `pyproject.toml` and `uv.lock` in
the change so contributors and CI use the same release.
