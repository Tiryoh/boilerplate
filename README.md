# boilerplate

Initial files for a new repository.
It includes agent instructions (`AGENTS.md`), the ADR directory, contribution guidelines, issue and PR templates, a license, and the commit provenance hook.

## After Creating a Repository

Run `setup.sh` once in the root of the new repository.

### From the GitHub Template

```console
gh repo create <owner>/<repo> --template Tiryoh/boilerplate --private --clone
cd <repo>
./setup.sh
```

The "Use this template" button on GitHub gives the same result.

### From `git init`

Copy the template files without their history, then run `setup.sh`.

```console
mkdir <repo> && cd <repo>
git init
curl -sSL https://github.com/Tiryoh/boilerplate/archive/refs/heads/main.tar.gz | tar xz --strip-components=1
./setup.sh <owner>/<repo>
```

### Arguments and Checks

`<owner>/<repo>` is read from the `origin` URL.
If there is no `origin`, pass it as an argument: `./setup.sh <owner>/<repo>`.
If the repository has commits and the working tree has uncommitted changes, the script exits without changing anything.

setup.sh makes the following changes and then removes itself.

| Target | Change |
|---|---|
| All tracked text files | Replaces `Tiryoh/boilerplate` with the new `<owner>/<repo>`, and `cd boilerplate` with `cd <repo>` |
| `LICENSE` | Sets the copyright year to the current year |
| `README.md` | Replaces this README with one that has only the repository name as its heading |
| `commit-msg` hook | Runs `prek install` (or `pre-commit install` if prek is not installed) |

Fill in the following by hand. The script also prints them when it finishes.

- The TODO comments in `CONTRIBUTING.md` (development setup steps, in both the English and Japanese sections)
- The copyright holder in `LICENSE`

Then review the changes and commit.

## Not Replaced

`Tiryoh/commit-provenance` in `.pre-commit-config.yaml` and `AGENTS.md` refers to the shared hook and rules, and stays as is.

## Adding Template-Specific Values

When you add a file that contains template-specific values, update the replacements in setup.sh and the table in this README.
