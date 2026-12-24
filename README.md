# meroving/tap

Homebrew casks for:

- [Dostoevsky](https://dostoevsky.app), a writing app for macOS that keeps every version of a
  word, sentence or paragraph in place.
- [hedit](https://github.com/meroving/hedit), for fixing AI-generated HTML documents in place,
  saving each edit back as a minimal patch.

```sh
brew install meroving/tap/dostoevsky
brew install --cask meroving/tap/hedit
```

`brew upgrade` brings each new version. Each cask installs the signed and notarized `.dmg` from
the app's GitHub Releases ([Dostoevsky](https://github.com/meroving/dostoevsky/releases),
[hedit](https://github.com/meroving/hedit/releases)); their sources are
[packaging/homebrew/dostoevsky.rb](https://github.com/meroving/dostoevsky/blob/main/packaging/homebrew/dostoevsky.rb) and
[packaging/homebrew/hedit.rb](https://github.com/meroving/hedit/blob/main/packaging/homebrew/hedit.rb),
filled in by each app's `scripts/cask.sh` for each release.
