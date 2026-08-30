# Book Catalog

A minimal Ruby on Rails web application for browsing a curated book catalog.
Server-rendered ERB views, SQLite database, three pages.

## Prerequisites

- Ruby >= 3.2
- Bundler (`gem install bundler`)

## Quick start

```bash
sh install.sh
ruby bin/rails server -b 0.0.0.0 -p 3000
```

`install.sh` installs dependencies, creates the database, and seeds 10 demo books.
Then start the server and visit http://localhost:3000.

## Manual setup

```bash
bundle install
ruby bin/rails db:prepare
ruby bin/rails db:seed
ruby bin/rails server -b 0.0.0.0 -p 3000
```

## Pages

| Route          | Description                   |
|----------------|-------------------------------|
| `/`            | Home page with welcome hero   |
| `/books`       | List of all books             |
| `/books/:id`   | Detail page for a single book |

## Demo accounts

This application has no authentication. All pages are publicly browsable.
