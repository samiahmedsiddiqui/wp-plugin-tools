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

`.wordpress-org` images and screenshots only reach WordPress.org with a deploy, and a version already on WordPress.org is never deployed again, assets included. New images go live with the next release.

## If something goes wrong

* **Deploy failed before SVN**: fix it on `main` and run **Deploy** manually with the same tag.
* **A bad version is live**: release a fixed patch version. Don't move or delete the tag; release tags are protected.
