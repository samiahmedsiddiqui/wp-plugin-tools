# Contributing to wp-plugin-tools

Thanks for helping improve wp-plugin-tools!

* **Bugs and feature requests:** open an [issue](https://github.com/samiahmedsiddiqui/wp-plugin-tools/issues/new/choose).
* **Security issues:** don't open an issue; see [SECURITY.md](SECURITY.md).
* **Pull requests:** keep them focused on one change.

Everyone taking part is expected to follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## How it fits together

* `.github/workflows/` holds the shared workflows plugins call at `@v1`. `test.yml` tests this repository itself.
* `templates/managed/` holds files the sync replaces in every plugin, and `templates/seed/` files it creates only where a plugin has none.
* `bin/sync.mjs` applies the tooling to a plugin; `bin/setup-repo.sh` applies the GitHub settings.
* `package.json` and `composer.json` pin the tool versions the sync installs into plugins, and the npm `overrides` it merges.

## Testing a change

CI lints the workflows with [actionlint](https://github.com/rhysd/actionlint) and `bin/*.sh` with [ShellCheck](https://www.shellcheck.net/), then syncs the tooling into `tests/fixture-plugin` and runs its lint, analysis and build. To try a change on a real plugin before it's released:

```bash
node bin/sync.mjs path/to/my-plugin --dry-run
```

A plugin can also call a shared workflow from your branch, e.g. `@my-branch` instead of `@v1`, in a test pull request.

## Compatibility

Plugins pick up changes to `@v1` without doing anything, so a change must not break them. Renamed inputs or check names, new required config, or removed features go in a new major version, `v2`. See [Releasing wp-plugin-tools](README.md#releasing-wp-plugin-tools).
