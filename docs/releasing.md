# Releases

1. Merge pull requests. Each becomes one commit on `main`, with the title of the pull request as its message.
2. [release-please](https://github.com/googleapis/release-please) keeps a pull request open with the next
   version, the changelog, and the version in every file that has one. `feat`, `fix` and `perf` commits and
   breaking changes lead to a release, and others wait for the next one.
3. Merge that pull request when you want to release.
4. The workflow [release.yml](../.github/workflows/release.yml) makes the tag and a draft release. It builds and
   tests the program on each platform, adds the archives, `SHA256SUMS` and attestations, and publishes.

Nothing can change in a release after it's published, and nobody can move or delete its tag.

The workflow needs a GitHub App, which [hemocyte/.github](https://github.com/hemocyte/.github/blob/main/docs/releasing.md)
explains. Without one it does nothing.

## When a job fails

- **Before the tag exists**, fix the cause in a pull request. The next push to `main` tries again.
- **When GitHub had no machine free**, wait. [restart.yml](../.github/workflows/restart.yml) starts the job again,
  up to five times.
- **After the tag exists, and the code is fine**, open the run and choose "Re-run failed jobs".
- **After the tag exists, and the code is wrong**, delete the draft release and fix it in a pull request. The
  fix gets the next patch version, because the tag has to stay.

## Where the version is

`scripts/check-version` looks at every place. release-please finds them by the comment `x-release-please-version`,
or in the README by the comments around a block. It changes every version number in such a block.
