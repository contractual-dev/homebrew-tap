# Contractual Homebrew tap

This tap distributes the standalone [Contractual](https://contractual.dev) CLI for macOS and Linux (ARM64 and AMD64). Installation requires a release listed in `distribution.tsv`. No formula is available until a verified native release has been promoted and its formula PR has passed CI.

After promotion, Homebrew users can install, upgrade or remove Contractual using the following commands.

```sh
brew install contractual-dev/tap/contractual
contractual --version
contractual --help
brew upgrade contractual
brew uninstall contractual
```

The default formula tracks the promoted beta until a stable version is available, then follows stable. With a promoted beta, use `brew install contractual-dev/tap/contractual-beta` to select that channel explicitly. To switch channels, uninstall the currently installed formula before installing the other. Both formulas provide the same `contractual` executable. For exact version installation, use the [native installation guide](https://github.com/contractual-dev/contractual/blob/next/native/version/README.md) after that version is promoted.

Homebrew verifies the platform-specific archive's SHA-256 against the formula before extraction. The executable and license bundle come from Contractual's immutable GitHub Release. If `contractual --version` reports an unexpected version, run `type -a contractual` to inspect PATH for older installations, including the historical npm CLI.

## Maintainers

`distribution.tsv` is the canonical index of promoted native releases. It records the stable and beta channel heads, full approved source commits, and the six platform archive SHA-256 values. The generated formulas use the published archives for the current channels. The website serves a copy of this index so the shell installer and download links use identical metadata.

Run Contractual's **Promote Native Distribution** workflow after its published release is independently verified. The workflow opens a PR here with the updated manifest and formulas. Review the exact source tag, checksums and changes, and merge only after the tap's four-platform installation tests pass. Then run promotion for the website. Future retries preserve previous release entries and never replace an existing checksum.

The source repository owns the release pipeline and formula generator. Do not edit formula hashes or release rows manually. See the [native release workflow](https://github.com/contractual-dev/contractual/blob/next/native/version/RELEASING.md).
