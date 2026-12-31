<!-- template -->
> **This is the template for new projects of [Hemocyte](https://github.com/hemocyte).** It has a small program in
> [Blood](https://blood-lang.org), CI on three platforms, releases with checksums and attestations, and the first
> pages of its documentation.
>
> 1. Choose "Use this template" on GitHub, and clone the new repository.
> 2. Run `scripts/rename NAME "What it does"`. It changes the name everywhere and removes this part.
> 3. Choose the two colors in `docs/site/site.toml`, and replace the logo in `docs/site/mark.svg`.
> 4. Run `scripts/check`, commit, and push it.
> 5. Follow ["To add a repository"](https://github.com/hemocyte/.github#settings), which sets up the rules on GitHub,
>    the releases, and the pages on [hemocyte.github.io](https://hemocyte.github.io).
>
> The new repository starts with the MIT license.

<!-- /template -->
# Mytool

What the program does.

**[The documentation](https://hemocyte.github.io/mytool/)** explains how to use it.

## Install

There are programs for Linux on x86-64 and arm64, and for Macs with Apple silicon and macOS 15 or newer. Set
`platform` to `linux-x64`, `linux-arm64` or `macos-arm64`:

```sh
version=0.1.0
platform=linux-x64
curl -fLO "https://github.com/hemocyte/mytool/releases/download/v$version/mytool-$version-$platform.tar.gz"
curl -fLO "https://github.com/hemocyte/mytool/releases/download/v$version/SHA256SUMS"
sha256sum --check --ignore-missing SHA256SUMS   # on a Mac: shasum -a 256 --check --ignore-missing SHA256SUMS

tar -xzf "mytool-$version-$platform.tar.gz"
mkdir -p ~/.local/bin
install -m 755 "mytool-$version-$platform/mytool" ~/.local/bin/
```

[Install](https://hemocyte.github.io/mytool/install/) also explains how to check where a program was built, and how
to build it yourself.

## Work on it

You need the version of Blood that [workspace.blood](workspace.blood) names, `clang` and Python 3.11 or newer.

| Command | What it does |
| --- | --- |
| `scripts/build` | Builds the program into `build/mytool` |
| `scripts/check` | Runs every check, except for those of the documentation and the shared rules, which only CI has |
| `scripts/package` | Packs the program for a release, in `dist/` |

[docs/site](docs/site) has the pages of the documentation. A change to them is on the site after the next release. To
look at it before, [run the site](https://github.com/hemocyte/hemocyte.github.io#look-at-it) with your copy.

[docs/releasing.md](docs/releasing.md) explains the releases.

All repositories of Hemocyte share the lower part of [AGENTS.md](AGENTS.md) and the skills in `.claude/skills`. They
come from [hemocyte/.github](https://github.com/hemocyte/.github), so change them there. CI fails if they're changed
here.

## License

Mytool is under the [MIT license](LICENSE). The released programs contain parts of Blood, whose licenses are in the
folder `licenses` of each archive. Those for Linux also contain the
[GNU C library](https://www.gnu.org/software/libc/), under the LGPL, version 2.1 or newer.
