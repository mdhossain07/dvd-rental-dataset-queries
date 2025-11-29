# DVD Rental Database - SQL Practice Queries

A comprehensive collection of SQL practice problems using the PostgreSQL DVD Rental sample database. This repository contains queries organized by difficulty level, from basic SELECT statements to advanced window functions and stored procedures.

## 📋 Prerequisites

- Docker installed on your system
- Basic understanding of SQL
- A web browser for accessing pgAdmin

## 🚀 Getting Started

### Running PostgreSQL with Docker

Run the PostgreSQL database with the DVD Rental sample database:

```bash
docker run -d \
  --name postgres-dvdrental \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_DB=dvdrental \
  -p 5432:5432 \
  postgres:latest
```

**Parameters explained:**

- `-d`: Run container in detached mode (background)
- `--name postgres-dvdrental`: Name the container for easy reference
- `-e POSTGRES_PASSWORD=postgres`: Set the database password
- `-e POSTGRES_USER=postgres`: Set the database username
- `-e POSTGRES_DB=dvdrental`: Create a database named "dvdrental"
- `-p 5432:5432`: Map port 5432 from container to host
- `postgres:latest`: Use the latest PostgreSQL image

### Running pgAdmin with Docker

Run pgAdmin to manage your PostgreSQL database through a web interface:

```bash
docker run -d \
  --name pgadmin \
  -e PGADMIN_DEFAULT_EMAIL=admin@admin.com \
  -e PGADMIN_DEFAULT_PASSWORD=admin \
  -p 5050:80 \
  dpage/pgadmin4:latest
```

**Parameters explained:**

- `-d`: Run container in detached mode (background)
- `--name pgadmin`: Name the container for easy reference
- `-e PGADMIN_DEFAULT_EMAIL=admin@admin.com`: Set the login email
- `-e PGADMIN_DEFAULT_PASSWORD=admin`: Set the login password
- `-p 5050:80`: Map port 80 from container to port 5050 on host
- `dpage/pgadmin4:latest`: Use the latest pgAdmin 4 image

### Accessing pgAdmin

1. Open your browser and navigate to: `http://localhost:5050`
2. Login with:
   - **Email:** `admin@admin.com`
   - **Password:** `admin`

### Connecting pgAdmin to PostgreSQL

1. In pgAdmin, right-click on "Servers" and select "Register" → "Server"
2. In the "General" tab:
   - **Name:** DVD Rental (or any name you prefer)
3. In the "Connection" tab:
   - **Host:** `host.docker.internal` (on Mac/Windows) or `172.17.0.1` (on Linux)
   - **Port:** `5432`
   - **Username:** `postgres`
   - **Password:** `postgres`
   - **Save password:** Check this box
4. Click "Save"

> **Note:** If you're running both containers on the same Docker network, you can use the container name `postgres-dvdrental` as the host instead.

### Alternative: Using Docker Compose

For easier management, you can use Docker Compose. Create a `docker-compose.yml` file:

```yaml
version: "3.8"

services:
  postgres:
    image: postgres:latest
    container_name: postgres-dvdrental
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: postgres
      POSTGRES_DB: dvdrental
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
    networks:
      - dvdrental-network

  pgadmin:
    image: dpage/pgadmin4:latest
    container_name: pgadmin
    environment:
      PGADMIN_DEFAULT_EMAIL: admin@admin.com
      PGADMIN_DEFAULT_PASSWORD: admin
    ports:
      - "5050:80"
    networks:
      - dvdrental-network
    depends_on:
      - postgres

volumes:
  postgres_data:

networks:
  dvdrental-network:
    driver: bridge
```

Then run:

```bash
# Start both containers
docker-compose up -d

# Stop both containers
docker-compose down

# Stop and remove volumes (deletes data)
docker-compose down -v
```

When using Docker Compose, connect pgAdmin to PostgreSQL using:

- **Host:** `postgres` (the service name)
- **Port:** `5432`
- **Username:** `postgres`
- **Password:** `postgres`

## 📚 Loading the DVD Rental Database

After starting PostgreSQL, you need to load the DVD Rental sample database:

1. Download the DVD Rental database from [PostgreSQL Tutorial](https://www.postgresqltutorial.com/postgresql-getting-started/postgresql-sample-database/)
2. Extract the `dvdrental.tar` file
3. Restore the database using one of these methods:

**Method 1: Using pgAdmin**

1. Right-click on the `dvdrental` database
2. Select "Restore"
3. Choose the `dvdrental.tar` file
4. Click "Restore"

**Method 2: Using command line**

```bash
# Copy the tar file into the container
docker cp dvdrental.tar postgres-dvdrental:/tmp/

# Restore the database
docker exec -it postgres-dvdrental pg_restore -U postgres -d dvdrental /tmp/dvdrental.tar
```

## 📁 Repository Structure

```
dvd-rental-queries/
├── Easy/           # Basic SELECT, filtering, simple JOINs
├── Intermediate/   # JOINs, aggregations, GROUP BY, subqueries
├── Advanced/       # Complex queries, CTEs, window functions
├── Challenging/    # PL/pgSQL, views, triggers, stored procedures
├── problems.md     # Complete list of practice problems
└── Readme.md       # This file
```

## 🎯 Practice Problems

See [problems.md](problems.md) for a comprehensive list of SQL practice problems organized by difficulty level.

## 🛠️ Useful Docker Commands

```bash
# View running containers
docker ps

# View all containers (including stopped)
docker ps -a

# Stop a container
docker stop postgres-dvdrental
docker stop pgadmin

# Start a stopped container
docker start postgres-dvdrental
docker start pgadmin

# Remove a container
docker rm postgres-dvdrental
docker rm pgadmin

# View container logs
docker logs postgres-dvdrental
docker logs pgadmin

# Access PostgreSQL CLI directly
docker exec -it postgres-dvdrental psql -U postgres -d dvdrental
```

## 📖 Database Schema

The DVD Rental database contains the following tables:

- `actor` - Stores actor data
- `film` - Stores film data
- `film_actor` - Links films and actors
- `category` - Stores film categories
- `film_category` - Links films and categories
- `store` - Contains store data
- `inventory` - Stores inventory data
- `rental` - Stores rental data
- `payment` - Stores payment data
- `staff` - Stores staff data
- `customer` - Stores customer data
- `address` - Stores address data
- `city` - Stores city data
- `country` - Stores country data

## 🤝 Contributing

Feel free to add your own solutions or suggest new practice problems!

## 📝 License

This project is open source and available for educational purposes.

---

**Happy Querying! 🎬**
