# readme.txt

The plugin's page on WordPress.org is built from `readme.txt`. Keep it for users; the README on GitHub covers contributors too.

## Header

```text
=== Plugin Name ===
Contributors: wordpressorg-username
Tags: up to five, lowercase, tags
Requires at least: 6.0
Tested up to: 7.1
Requires PHP: 7.4
Stable tag: 1.2.0
License: GPLv3
License URI: https://www.gnu.org/licenses/gpl-3.0.html

One sentence on what the plugin does, under 150 characters.
```

* **Short description**: the line after the header. Use the `description` from `.brand-kit.json`, so WordPress.org, GitHub and the social preview say the same thing.
* **Stable tag**: the released version. The deploy checks it matches the release tag.
* **Tested up to**: the latest WordPress version you tested, major and minor only.

## Sections

In this order, with `== Section ==` headings and `= Subheading =` inside them. `=== ... ===` is only for the plugin name on the first line.

1. **Description**: what it does and who it's for, then a short `= Features =` list.
2. **Installation**: from within WordPress, manually, and what to do after activating.
3. **Frequently Asked Questions**: where the settings are, how to turn it off if locked out, and one entry for every constant and filter, with an example.
4. **Screenshots**: one numbered line per `.wordpress-org/screenshot-N.png`, describing what it shows.
5. **Changelog**: newest first.
6. **Upgrade Notice**: one short entry per release that users should read before updating.

## Changelog

```text
= 1.2.0 - Dec 9, 2026 =

* Added a setting for ...
* Fixed ... never matching.
```

* Version and date in every heading.
* One line per user-visible change, starting with what changed.
* No leading tabs or spaces: indented lines show as code.
* Keep about the last few releases; move older ones to `changelog.txt`.

## Formatting

* WordPress.org supports a subset of Markdown: `**bold**`, `*italic*`, `` `code` ``, links and lists. Single-line code only; put longer code on separate lines, each in backticks.
* Follow brand-kit's [writing conventions](https://github.com/trunkcode/brand-kit/blob/main/docs/writing.md).
* Check the result with the [readme validator](https://wordpress.org/plugins/developers/readme-validator/) before releasing.
