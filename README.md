# ichanzhar/homebrew-tap

```
brew install ichanzhar/tap/adf
```

| Formula | What it is |
|---|---|
| [adf](https://github.com/ichanzhar/adf-cli) | Read, search and write Jira and Confluence Cloud from the terminal |

## Release a new version of adf

1. In `adf-cli`: set the version in `Cargo.toml`, merge, push a tag like `v0.1.0`, then publish the draft release.
2. Here: `gh workflow run update.yml -f version=0.1.0`

The workflow checks that every file was built by the `adf-cli` release workflow before it writes the formula.
