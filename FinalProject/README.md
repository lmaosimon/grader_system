# Academic Hiring Workflow Platform

This Rails application manages a lightweight academic hiring flow: course demand intake, student applications, qualification review, and section-level assignment tracking.

## Modernization Notes

The original class project assumed a custom Postgres setup. This version simplifies local validation:

- development and test now use SQLite for easier local setup
- production remains configured for Postgres
- the repo keeps the original Rails 5.2 application structure and test suite

## Local Setup

```bash
bundle install
rails db:setup
bin/test
rails server
```

## Container Setup

```bash
docker compose up --build
```

In a separate shell, initialize the demo database once:

```bash
docker compose run --rm web bundle exec rails db:setup
```

## Demo Accounts

The application ships with generic seeded demo users in [`db/seeds.rb`](./db/seeds.rb). Review that file for the current sample identities and password.

## Main Modules

- course demand intake
- student applications
- qualified student tracking
- section scheduling and assignment workflows

## Environment Notes

- local development and test use SQLite for a low-friction setup
- the included `Dockerfile` and `docker-compose.yml` provide a reproducible review environment
- `bin/test` runs the controller and model suite that backs the CI workflow
