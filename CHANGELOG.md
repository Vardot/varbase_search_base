# Changelog

All notable changes to the Varbase Search Base recipe are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.12] - 2027-01-02
### Added
- Add a short search result for Canvas pages. A site template switches it on
  ([#3638966](https://git.drupalcode.org/project/varbase_search_base/-/work_items/3638966)).

### Fixed
- Fix the search for words of two letters, such as "AI", that listed the whole site. This is for new sites
  ([#3638965](https://git.drupalcode.org/project/varbase_search_base/-/work_items/3638965)).

### Changed
- Explain in the README why the excerpt stays off when the search lists Canvas pages
  ([#3638967](https://git.drupalcode.org/project/varbase_search_base/-/work_items/3638967)).

## [1.0.11] - 2026-12-09
### Fixed
- Publishing the Search page in Canvas fails with "Items per block must be a number" ([#3638960](https://git.drupalcode.org/project/varbase_search_base/-/work_items/3638960)).

## [1.0.10] - 2026-11-26
### Fixed
- Install logs a warning: the Content Type facet is saved before its search results display exists ([#3638958](https://git.drupalcode.org/project/varbase_search_base/-/work_items/3638958)).

## [1.0.9] - 2026-11-25
### Changed
- Use caret constraints and allow Drupal 11.4 and later and Drupal 12 in Varbase Search Base recipe ([#3638956](https://git.drupalcode.org/project/varbase_search_base/-/work_items/3638956)).

## [1.0.8] - 2026-11-22
### Removed
- Stop installing the core Search module beside Search API, with the
  `search content` grants that came with it: nothing used it, and it left the
  Tools menu "Search" link pointing at the missing `search.view` route
  ([#3638952](https://git.drupalcode.org/project/varbase_search_base/-/work_items/3638952)).

### Fixed
- Run the functional tests on one copy of Cucumber: require `@cucumber/cucumber`
  `^12.9.0`, the range `@vardot/varbase-e2e` 2.0.8 uses, and update
  `@vardot/varbase-e2e` to `^2.0.8`. npm installed a second, newer Cucumber for
  `@cucumber/pretty-formatter`, so the suite stopped before the first step
  ([#3638953](https://git.drupalcode.org/project/varbase_search_base/-/work_items/3638953)).

## [1.0.7] - 2026-11-12
### Changed
- Update Node.js to `>= 24.0` in `package.json` and the GitLab CI, and run CI
  on Drupal core 11.4.11 ([#3635667](https://www.drupal.org/i/3635667)).

## [1.0.6] - 2026-10-29
### Changed
- Disable Drupal CMS telemetry in CI, and keep the CI recipe require working by removing the copy of the recipe that Varbase Project already ships ([#3633841](https://www.drupal.org/i/3633841)).
- Update the search tests to the Varbase Starter wording: Any time, Past 24 hours, Past week, Past month, Past year, and No results match your search. Open a result by its row when a card link is named by more than its title ([#3633841](https://www.drupal.org/i/3633841)).

## [1.0.5] - 2026-10-18
### Changed
- The Content Type facet shows its first 8 items, with Show more and Show less
  ([#3630922](https://www.drupal.org/i/3630922)).

### Fixed
- Keep a site template's own keys on the search results and date filter
  displays when a later recipe applies this one again: the two displays are
  now written one value at a time instead of as whole maps
  ([#3630922](https://www.drupal.org/i/3630922)).
- Update the search view and the content index with `setProperties` instead of
  `simpleConfigUpdate`, which Drupal 11.2 deprecates on config entities and
  Drupal 12 refuses. The view is saved as an entity, so Views calculates the
  cache metadata of each display, facets included, instead of the recipe
  writing a fixed list that left out the facet cache context and tags
  ([#3630922](https://www.drupal.org/i/3630922)).

## [1.0.4] - 2026-10-11
### Changed
- Remove the temporary CI-only `twig/twig:<3.30` pin. Drupal core 11.4.8,
  11.3.18 and 10.6.18 fixed the Twig 3.30 render error, so CI builds on the
  current Twig again ([#3629829](https://www.drupal.org/i/3629829)).
- Fix `yarn install` in CI now that Varbase Project 11.0.x-dev ships no
  `yarn.lock`: CI creates an empty one first, so Yarn does not take this
  recipe's `package.json` as the project root
  ([#3630031](https://www.drupal.org/i/3630031)).

## [1.0.3] - 2026-09-27
### Changed
- Update varbase-e2e to 2.0.7 and add accessibility scenarios. Label the
  search keyword field and render node results as text cards
  ([#3625610](https://www.drupal.org/i/3625610)).
- Make the functional tests readable with a selector registry
  ([#3625654](https://www.drupal.org/i/3625654)).

## [1.0.2] - 2026-09-21
### Fixed
- Do not ship the Canvas search page from a base recipe; the site template
  ships it. The page's components exist only once a theme is installed, and
  this recipe installs none, so a fresh install failed
  ([#3624848](https://www.drupal.org/i/3624848)).

## [1.0.1] - 2026-09-21
### Added
- Ship the search results Canvas page at `/search`, the Content Type facet, the
  Date Published grouped exposed filter, the Search result view mode, and the
  automated functional testing suite
  ([#3624824](https://www.drupal.org/i/3624824)).
- Depend on `drupal_cms_search`, which owns the search view and the content
  index this recipe acts on, plus `facets` and `better_exposed_filters`
  ([#3624824](https://www.drupal.org/i/3624824)).

## [1.0.0] - 2026-09-08
### Added
- First release of the Varbase Search Base recipe.
- Ship the `node.search_index` view mode
  ([#3617240](https://www.drupal.org/i/3617240)).
### Fixed
- Temporarily remove Ultimate Cron until it has a stable release
  ([#3621494](https://www.drupal.org/i/3621494)).

[Unreleased]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.12...1.0.x
[1.0.12]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.11...1.0.12
[1.0.11]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.10...1.0.11
[1.0.10]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.9...1.0.10
[1.0.9]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.8...1.0.9
[1.0.8]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.7...1.0.8
[1.0.7]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.6...1.0.7
[1.0.6]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.5...1.0.6
[1.0.5]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.4...1.0.5
[1.0.4]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.3...1.0.4
[1.0.3]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.2...1.0.3
[1.0.2]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.1...1.0.2
[1.0.1]: https://git.drupalcode.org/project/varbase_search_base/-/compare/1.0.0...1.0.1
[1.0.0]: https://git.drupalcode.org/project/varbase_search_base/-/commits/1.0.0
