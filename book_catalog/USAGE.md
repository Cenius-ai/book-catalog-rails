# Usage

Once the application is running, open your browser to http://localhost:3000 (or the `PORT` you configured).

## Pages & Navigation

### Home Page

**`/`**

Displays a welcome message. No authentication required.

### Books List

**`/books`**

Shows a table of all books with title, author, and year. Click any book title to see details.

```bash
curl http://localhost:3000/books
```

### Book Detail

**`/books/:id`**

Example for book with ID 1:

```bash
curl http://localhost:3000/books/1
```

Shows full book information as stored in the database.

## API (informal)

The pages return HTML rendered from ERB templates. No JSON API is exposed; all interactions are browser-based.

## Changing the Port

Set the `PORT` environment variable before starting the server:

```bash
PORT=8080 bin/rails server
```