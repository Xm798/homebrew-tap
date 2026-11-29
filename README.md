# Xm798 Tap

```bash
brew tap xm798/tap
brew trust xm798/tap   # Homebrew loads formulae and casks from third-party taps only after trusting them
brew install beanfmt
brew install wallos-cli
brew install --cask hanlinyue-lite
```

| Name | Type | Description |
|---|---|---|
| [beanfmt](https://github.com/Xm798/beanfmt) | formula | Fast beancount file formatter with CJK support |
| [hanlinyue-lite](https://github.com/Xm798/hanlinyue-lite) | cask | Native configuration tool for the Hanlinyue Free 3 page turner |
| [wallos-cli](https://github.com/Xm798/wallos-cli) | formula | CLI for the Wallos subscription tracker v2 API |

New upstream releases are picked up daily by the `brew bump` workflow, which opens a PR per update.
