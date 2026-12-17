# Homebrew tap for Ferry

[Install Ferry](https://github.com/kulichevskiy/ferry) on macOS or Linux, on ARM64 or x86-64. The formula installs a prebuilt binary from GitHub Releases. Go is optional.

```sh
brew install kulichevskiy/tap/ferry
ferry version
ferry help start
```

For SSH use `ferry help ssh`. To update, see the [service and upgrade instructions](https://github.com/kulichevskiy/ferry/blob/main/docs/guide.md#update) before `brew update && brew upgrade kulichevskiy/tap/ferry`.

The [update workflow](https://github.com/kulichevskiy/homebrew-tap/actions/workflows/update.yml) checks the latest stable release every 15 minutes. GitHub may delay scheduled runs. Maintainers can run it manually. It verifies the signed checksums with the pinned Ferry public key, rejects older versions and updates only `Formula/ferry.rb` using the job's temporary GitHub token. The check runs on pull requests without write access.
