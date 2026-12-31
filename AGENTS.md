# Instructions for agents

Read [README.md](README.md) first.

## What you may do on GitHub

You may push branches and open pull requests. Only the maintainer does these, also when your login could:

- approve workflow runs of outside contributors
- merge pull requests, and turn on auto-merge
- make tags and releases, and merge the pull request of a release
- change the settings of the repository. They're in [hemocyte/.github](https://github.com/hemocyte/.github).

Never push to `main`.

## Rules

- Run `blood guide` for the syntax of Blood, and `blood guide std` for its standard library.
- `caps` in `package.blood` lists what a package may use. Don't add one that it can do without.
- [docs/site](docs/site) has the pages for users. Change them together with an option or anything else they describe.
- Run `scripts/check` before you open a pull request, and give it a title that's a conventional commit. The title
  becomes the commit message and the line in the changelog.
- Keep the version in all files as it is, and don't write in `CHANGELOG.md`. Birgus changes both.
- Give actions in workflows as a full commit with the version in a comment. Pass titles, branch names and
  other outside text to shell commands in environment variables.
- Never write a private email address or a secret in a file. This repository is public.
