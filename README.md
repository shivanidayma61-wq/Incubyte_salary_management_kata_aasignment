# Incubyte SM Kata — Employee CRUD

Lightweight Rails application implementing an Employee resource and a few
reporting endpoints used for the coding kata.

## Features

- Employee CRUD (index, show, create, update, destroy)
- Employee salary endpoint (`GET /employees/:id/salary`) to calculate deductions
- Metrics endpoints by country and job title (`/metrics/country/:country`, `/metrics/job_title/:job_title`)

## Prerequisites

- Ruby (compatible with Rails ~> 8.0)
- Bundler
- SQLite3 (used for development and test by default)

## Setup (local)

1. Install gems:

```bash
bundle install
```

2. Prepare the development database and run migrations:

```bash
bin/rails db:create db:migrate
```



## Running the app

Start the Rails server:

```bash
bin/rails server
```

Then open http://localhost:3000

## API Endpoints

- `GET /employees` — list employees
- `GET /employees/:id` — show employee
- `POST /employees` — create employee
- `PUT/PATCH /employees/:id` — update employee
- `DELETE /employees/:id` — delete employee
- `GET /employees/:id/salary` — calculate deductions / net salary
- `GET /metrics/country/:country` — aggregated metrics by country
- `GET /metrics/job_title/:job_title` — aggregated metrics by job title

## Running tests

Run the full test suite with:

```bash
bundle exec rspec
```

Run a single spec file:

```bash
bundle exec rspec spec/models/employee_spec.rb
```

If you see database errors during tests, ensure test DB is migrated:

```bash
RAILS_ENV=test bin/rails db:create db:migrate
```

## Notes

- This project uses SQLite by default so it is easy to run locally. For
	production you should configure a persistent DB and appropriate credentials.
- If you want a Docker-based workflow, there is a `Dockerfile` in the repo.

## Next steps

- Expand request specs for `Employees` endpoints
- Add authentication and authorization if required
