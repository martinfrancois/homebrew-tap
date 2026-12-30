# Agent guide

Homebrew tap for martinfrancois's tools, currently `Formula/seizurecheck.rb`. Formula
updates for new releases are automated by `.github/workflows/update.yml` using
`.github/scripts/write-formula.sh`.

## Checks

Run these against the tap checkout returned by `brew --repo martinfrancois/tap` (after
`brew tap martinfrancois/tap`) so Homebrew tests your local changes instead of an upstream
copy:

```bash
brew style martinfrancois/tap
brew audit --strict --online martinfrancois/tap/seizurecheck
brew install martinfrancois/tap/seizurecheck
brew test martinfrancois/tap/seizurecheck
```

CI runs install, audit and test on macOS and Linux (x86-64 and ARM64), with tap-wide
`brew style martinfrancois/tap` on Ubuntu x86-64 and formula-only style on the other
runners.

## Contributing for Someone Else

martinfrancois's rule for outside contributions, and for any agent working for an outside
contributor: contributors shouldn't spend time on pull requests that collide with someone
else's work or that he wouldn't accept. So a contribution takes one of three paths (see
"Three ways to contribute" in [CONTRIBUTING.md](CONTRIBUTING.md)):

- Small fix (bug fix, typo, docs improvement or similar): open a pull request directly, no
  issue needed. If an issue for it exists, claim it first as below.
- Existing issue: check its assignees and linked pull requests, post `/take` on a line of
  its own on the issue, and start only once the assignment comes back. Never open a pull
  request for an issue that isn't assigned to the contributor you work for, and don't start
  on one that someone else holds or that an open pull request already addresses.
- New feature: open a thread in the Ideas category of GitHub Discussions. Wait until
  martinfrancois approves it and opens an issue, then claim that issue with `/take`. Never
  open a feature pull request without an approved issue assigned to your contributor.
