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
rails test
rails server
```

## Demo Accounts

The application ships with generic seeded demo users in [`db/seeds.rb`](./db/seeds.rb). Review that file for the current sample identities and password.

## Main Modules

- course demand intake
- student applications
- qualified student tracking
- section scheduling and assignment workflows
