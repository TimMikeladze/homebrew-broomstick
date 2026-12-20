# homebrew-broomstick

Homebrew tap for [Broomstick](https://github.com/TimMikeladze/broomstick). Broomstick shows what's taking up space on your Mac. Compare scans in the terminal or ask your agents to find files to delete and queue them for your approval.

```sh
brew install timmikeladze/broomstick/broomstick
```

Requires macOS 13 or newer. Homebrew picks the Apple silicon or Intel build. Run `broomstick` to browse your disk, or install the bundled skill for Claude Code and Codex.

```sh
broomstick skill install
```

Update with `brew upgrade broomstick`.

If you installed from `timmikeladze/tap`, `brew update` moves Broomstick to this tap through the tap migration there. Nothing else to do.

`Formula/broomstick.rb` points at the release archives in [TimMikeladze/broomstick](https://github.com/TimMikeladze/broomstick/releases). See [Releasing](https://github.com/TimMikeladze/broomstick/blob/main/docs/releasing.md) for how a version gets here.
