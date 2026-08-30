# Installation

## 1. Prerequisites

- **Ruby** 3.3.11 (use `rbenv` or `rvm`)
- **Bundler** (`gem install bundler`)
- **SQLite3** (included in development; for production see Dockerfile)
- **Docker** (optional, for containerised deployment)

## 2. Get the Code

```bash
git clone <repository-url>
cd book_catalog
```

## 3. Install Dependencies

```bash
bundle install
```

## 4. Database Setup

Create and migrate the database, then load seed data:

```bash
rails db:migrate
rails db:seed
```

## 5. Environment Variables

Copy the example environment file and adjust values if needed:

```bash
cp .env.example .env
```

The app uses these variables:

- `PORT` (default 3000)
- `RAILS_ENV` (default `development`)
- `RAILS_MASTER_KEY` (needed in production; for development the credentials are decrypted with `config/master.key` if present)

## 6. Running the Development Server

```bash
bin/rails server
```

Visit http://localhost:3000.

## 7. Running Tests

```bash
bin/rails test
```

## 8. Production Build (Docker)

Build the image and run it:

```bash
docker build -t book_catalog .
docker run -d -p 80:80 -e RAILS_MASTER_KEY=<value> --name book_catalog book_catalog
```

The container runs `./bin/thrust ./bin/rails server` on port 80.

## 9. Troubleshooting

- **SQLite3 native extension fails**: Ensure `sqlite3` development headers are installed (`libsqlite3-dev` on Debian/Ubuntu).
- **Port already in use**: Kill existing Puma process or set `PORT` in `.env`.
- **Missing master key**: If you see "Missing encryption key to decrypt file" in production, provide `RAILS_MASTER_KEY` from `config/master.key` (not committed).