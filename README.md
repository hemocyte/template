<!-- template -->
> **This is the template for new projects of [Hemocyte](https://github.com/hemocyte).** It has a small program in
> [Blood](https://blood-lang.org), CI on three platforms, and releases with checksums and attestations.
>
> 1. Choose "Use this template" on GitHub, and clone the new repository.
> 2. Run `scripts/rename NAME "What it does"`. It changes the name everywhere and removes this part.
> 3. Run `scripts/check`, commit, and push it.
> 4. Follow ["To add a repository"](https://github.com/hemocyte/.github#settings), which sets up the rules on GitHub
>    and the releases.
>
> The new repository starts with the MIT license.

<!-- /template -->
# Mytool

What the program does.

## Install

There are programs for Linux on x86-64 and arm64, and for Macs with Apple silicon and macOS 15 or newer. Set
`platform` to `linux-x64`, `linux-arm64` or `macos-arm64`:

<!-- x-release-please-start-version -->

```sh
version=0.1.0
platform=linux-x64
curl -fLO "https://github.com/hemocyte/mytool/releases/download/v$version/mytool-$version-$platform.tar.gz"
curl -fLO "https://github.com/hemocyte/mytool/releases/download/v$version/SHA256SUMS"
```

<!-- x-release-please-end -->

Check the download, and then unpack it. The second command needs the [GitHub CLI](https://cli.github.com), and
checks that a workflow of this repository built it:

```sh
sha256sum --check --ignore-missing SHA256SUMS   # on a Mac: shasum -a 256 --check --ignore-missing SHA256SUMS
gh attestation verify "mytool-$version-$platform.tar.gz" --repo hemocyte/mytool
tar -xzf "mytool-$version-$platform.tar.gz"
mkdir -p ~/.local/bin
install -m 755 "mytool-$version-$platform/mytool" ~/.local/bin/
```

## Work on it

You need the version of Blood that [workspace.blood](workspace.blood) names, `clang` and Python 3.11 or newer.

| Command | What it does |
| --- | --- |
| `scripts/build` | Builds the program into `build/mytool` |
| `scripts/check` | Runs every check, as CI does |
| `scripts/package` | Packs the program for a release, in `dist/` |

[docs/releasing.md](docs/releasing.md) explains the releases.

## License

Mytool is under the [MIT license](LICENSE). The released programs contain parts of Blood, whose licenses are in the
folder `licenses` of each archive. Those for Linux also contain the
[GNU C library](https://www.gnu.org/software/libc/), under the LGPL, version 2.1 or newer.
