# Hacker News Client

A small Hacker News client written in **Elm**, developed as a lab assignment for the **Functional Programming** course.

The app fetches the current top stories from the official [Hacker News API](https://github.com/HackerNews/API) and displays them in a table that can be filtered and sorted.

## Features

- Loads the top stories from the Hacker News API
- Shows score, title, type, posting date (with relative time, e.g. *"2 days 6 hours ago"*) and link
- Configurable view:
  - posts per page: 10, 25 or 50
  - sort by score, title, posting date or unsorted
  - show or hide job posts
  - show or hide text-only posts (posts without a URL)

## Assignment tasks

| Module | Task |
| --- | --- |
| `Cursor` | Non-empty list zipper: `fromList`, `toList`, `forward`, `back`, `length` |
| `Model.Post`, `Model.PostIds` | JSON decoders and post id navigation |
| `Model.PostsConfig` | Filtering, sorting and the `Change` type with `applyChanges` |
| `Util.Time` | `durationBetween` and `formatDuration` |
| `View.Posts` | Posts table and configuration controls |
| `Main` | Updating the configuration in `update` |

## Project structure

```
src/
  Main.elm            Application entry point (real API)
  Reactor.elm         Entry point for the local development server
  Cursor.elm          Zipper data structure
  Effect.elm          Side effects (HTTP, time)
  Model.elm           Application state and messages
  Model/              Post, PostIds and PostsConfig
  Util/Time.elm       Date and duration formatting
  View/Posts.elm      Table and configuration views
tests/                Unit, view and program tests
scripts/              Test runner, grading and local server
```

## Requirements

- [Node.js](https://nodejs.org/) (LTS)
- Elm **0.19.1** (newer Elm versions are not compatible with this project)

```bash
npm install -g elm@latest-0.19.1 elm-format
npm install
```

## Running the app

With live data from Hacker News:

```bash
elm reactor
# open http://localhost:8000/src/Main.elm
```

Offline, with sample data served locally:

```bash
npm run server      # terminal 1, starts the server on port 3000
elm reactor         # terminal 2
# open http://localhost:8000/src/Reactor.elm
```

## Testing

```bash
npx elm-test        # run all tests
npm test            # run tests with detailed output
npm run grade       # compute the grade for the public tests
```

Result: **72/72 tests passing**, **15/15** on the public automated tests.


## Tech stack

Elm 0.19.1 · elm/http · elm/json · elm-test · elm-program-test