# martinfrancois's Homebrew tap

## Install seizurecheck

[seizurecheck](https://github.com/martinfrancois/seizurecheck) finds flashes in videos that can
trigger seizures. On macOS or Linux with [Homebrew](https://brew.sh):

```sh
brew install martinfrancois/tap/seizurecheck
```

Then check a video with `seizurecheck my-video.mp4`. `brew upgrade` installs new releases, and
`brew uninstall seizurecheck` removes the program.

The formula installs the release archive that seizurecheck publishes for your system: macOS on
Apple silicon or Intel, Linux on x86-64 or ARM64. The licence files of seizurecheck and of the
FFmpeg build inside it are in `$(brew --prefix)/share/doc/seizurecheck`.

## How the formula stays current

| What | How |
| --- | --- |
| A new release of seizurecheck | The workflow [Update the formula](.github/workflows/update.yml) runs every day at 09:17 UTC. When the newest release is not the one in the formula, it downloads that release's `checksums.txt`, checks it with `gh attestation verify` against the release workflow's signed provenance, writes the formula with `.github/scripts/write-formula.sh`, tests the update on all four systems, then opens and squash-merges a pull request for that commit. |
| Update without waiting | Actions, "Update the formula", "Run workflow". |
| A change to the formula by hand | Change `.github/scripts/write-formula.sh`, run it, and open a pull request; [Test the formula](.github/workflows/test.yml) installs and tests it on all four systems. Pull requests are merged by squashing. |
| The schedule stopped | GitHub turns off a scheduled workflow after 60 days without activity in a public repository and sends an e-mail. Turn it on again under Actions, "Update the formula". |

The updater uses the tap's GitHub Actions token. In Settings under Actions, General, enable “Allow GitHub Actions to create and approve pull requests” so it can open the update.

## Licence

The files of this repository are under the [Apache License 2.0](LICENSE), like seizurecheck.
