# Varbase Search Base

A recipe to manage default installed modules, configs and permissions for Varbase search functionality using Search API.

This recipe provides a complete search setup including:
- Search API for advanced search capabilities
- Database-based search server configuration

## Features

### Search API Integration
- **Search API**: Provides a framework for building custom search solutions
- **Search API DB**: Database-based search backend for sites without Solr or Elasticsearch
- **Database Server**: Pre-configured database server that finds words by their beginning, with autocomplete support

### Search Configuration
- Minimum 2 characters for search, so "AI" and "UN" are found
- Words are found by their beginning: "educ" finds "education"
- Short words like "of" and "the" are left out, in English and Arabic. For
  another language, add its short words to the processor "Ignore characters" of
  the index "Content"
- Autocomplete support with suffix and word suggestions

### Search Results
A site template can list Canvas pages too, with their title and description:

```yaml
views.view.search:
  setProperties:
    'display.default.display_options.filters.search_api_datasource.value.entity:canvas_page': 'entity:canvas_page'
    'display.results_block.display_options.row.type': fields
```

- Keep "Create excerpt" off in the processor "Highlight" of the index, as new sites
  have it. With it the Search page is rendered inside its own results, and the
  search does not load
- Pages have no content type, tag or date, so such a filter leaves them out
- Content then shows in its view mode "Search result". For a content type of your
  own, choose the view mode in the field "Rendered item" of the display
  "Search results"

## Permissions

The recipe grants no permissions of its own. Search runs on Search API, so
anyone who can view published content (the `access content` permission) can
search. The core Search module is not installed: Search API replaces it.

## Installation

Add the recipe using composer:
```
composer require drupal/varbase_search_base:~1.0.0
```

Change directory to `/web` or `/docroot`

Run the Drupal recipe bash script:
```
bash core/scripts/drupal recipe recipes/contrib/varbase_search_base
```

or

Run the Drush recipe command:
```
drush recipe recipes/contrib/varbase_search_base
```

## Maintainers

- [Vardot](https://www.drupal.org/vardot)

## License

GPL-2.0-or-later
