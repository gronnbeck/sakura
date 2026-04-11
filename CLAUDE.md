# Sakura

Wine club management app. Handles meetings, blind tastings, wine ratings, and a shared club cellar.

## Design Principles

- Mobile-first: all UI work starts from a small-screen layout and scales up. Use min-width media queries for larger breakpoints, never max-width.

## Stack

- Rails 8.1, Ruby 4.0
- Phlex for views and components (`app/views/`, `app/components/`)
- Hotwire (Turbo + Stimulus)
- SQLite
