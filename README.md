# Gator
simple blog aggregator in Go

## Requirements
- Go 1.24.4 (or later)
- Postgres

## Installation
```bash
go install github.com/Asfolny/gator
psql -c "CREATE DATABASE gator;"
```

## Config
To use gator, you must first create a `.gatorconfig.json` within your home directory with the following minimal config (url needs tweaking to work with your configuration of postgres)
```json
{
    "db_url": "postgres://<user>:<password>@localhost:5432/gator?sslmode=disable"
}
```