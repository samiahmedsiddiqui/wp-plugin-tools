# Releasing a plugin

brand-kit's [releasing steps](https://github.com/trunkcode/brand-kit/blob/main/docs/releasing.md), with the WordPress details.

1. **Release pull request**, the only place the version changes:
   * The version in the main file's `Version:` header, `Stable tag:` in `readme.txt`, `package.json`, and every entry in `versionFiles`. The deploy checks they all match the tag.
   * `Tested up to:` if you tested a newer WordPress.
   * A changelog entry and, if users should read it before updating, an upgrade notice (see [readme.txt](readme-txt.md)).
   * `npm run build`, so the minified files match.
2. **Test the zip**: build it the way the deploy does (`git archive`, so `export-ignore` applies), install it on a clean site, and check the main flows. The Playground preview on the pull request is a quick first check.
3. **Merge**, then **publish a GitHub release** with the tag `vX.Y.Z`, named after the version, with the changelog entry as notes.
4. **Deploy** runs on publish: it checks the versions, deploys to SVN `trunk` and `tags/X.Y.Z`, copies `.wordpress-org` to `assets/`, and attaches the zip to the release.
5. **Check WordPress.org**: the version, the readme, the icon, banners and screenshots, and Packagist if the plugin is on it.

## Without a new version

A normal deploy never deploys a version already on WordPress.org. To update only `readme.txt` (for example `Tested up to`) or the `.wordpress-org` images and screenshots, run **Deploy** manually with **readme-assets-only**:

1. Merge the readme or image change to the default branch.
2. Run **Deploy** with **readme-assets-only** and **dry-run** ticked. It shows the readme diff against the live version and the assets it would sync.
3. Run it again without **dry-run**.

It copies only `readme.txt` (to `trunk` and the stable tag) and `.wordpress-org` (to `assets/`); code changes wait for the next release. It refuses to run if the readme's `Stable tag` isn't already on WordPress.org, so a release in preparation can't go live by accident. Don't run it while the readme holds the next release's changelog.

## If something goes wrong

* **Deploy failed before SVN**: fix it on `main` and run **Deploy** manually with the same tag.
* **A bad version is live**: release a fixed patch version. Don't move or delete the tag; release tags are protected.
