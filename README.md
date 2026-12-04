# Homebrew tap for Paper

[Paper](https://github.com/c4pt0r/paper): a text editor as plain as a blank
sheet of paper, with vim keys.

```sh
brew install --cask c4pt0r/paper/paper
```

This installs `Paper.app` into `/Applications` and the `paper` command
(`paper notes.md` opens files in Paper). Upgrade with `brew upgrade --cask paper`.

Paper is not notarized: if macOS refuses to open it the first time,
right-click it in Applications and choose **Open**.

The cask follows Paper's GitHub releases automatically (a daily workflow
updates the version and checksum).
