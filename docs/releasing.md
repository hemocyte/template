# Releases

1. Merge pull requests. Each becomes one commit on `main`, with the title of the pull request as its message.
2. [Birgus](https://github.com/hemocyte/birgus) keeps a pull request open with the next
   version, the changelog, and the version in every file that has one. `feat`, `fix` and `perf` commits and
   breaking changes lead to a release, and others wait for the next one.
3. Merge that pull request when you want to release.
4. The workflow [release.yml](../.github/workflows/release.yml) makes the tag and a draft release. It builds and
   tests the program on each platform, adds the archives, `SHA256SUMS` and attestations, and publishes. Then it
   starts the build of [the documentation](https://hemocyte.github.io/mytool/), which shows the pages of the newest
   release.

Nothing can change in a release after it's published, and nobody can move or delete its tag.

The workflow needs a GitHub App, which [hemocyte/.github](https://github.com/hemocyte/.github/blob/main/docs/releasing.md)
explains. Without one it does nothing.

## When a job fails

- **Before the tag exists**, fix the cause in a pull request. The next push to `main` tries again.
- **When GitHub had no machine free**, wait. [restart.yml](../.github/workflows/restart.yml) starts the job again,
  up to five times.
- **After the tag exists, and the code is fine**, open the run and choose "Re-run failed jobs".
- **After the tag exists, and the code is wrong**, delete the draft release and fix it in a pull request. The
  fix gets the next patch version, because the tag has to stay. Don't start the old run again after you deleted
  the draft, and don't start the workflow by hand either. Both make the draft again.
- **When only the job for the documentation failed**, the release is fine. The site is also built once a day.

## Where the version is

[birgus.toml](../birgus.toml) names every place, and `scripts/check-version` fails if they disagree. The README and
the install page keep the last stable version during a prerelease.
[Birgus](https://github.com/hemocyte/birgus#install) can also run on your own computer, where `birgus preview` shows
the next version and every line that would change.
