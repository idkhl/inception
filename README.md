# Inception

A containerized multi-service web infrastructure built from scratch with **Docker** and **Docker Compose** (42 School DevOps project). Every container image is built locally from a minimal base image using custom `Dockerfile`s and initialization scripts — no pre-built application images.

## Architecture

```text
                  HTTPS (443, TLSv1.2/1.3)
                            │
                     ┌──────▼──────┐
                     │    NGINX    │
                     └──────┬──────┘
                            │ FastCGI (9000)
                     ┌──────▼──────┐
                     │  WordPress  │◄── Volume: wordpress_data
                     │  (PHP-FPM)  │
                     └──────┬──────┘
                            │ MySQL (3306)
                     ┌──────▼──────┐
                     │   MariaDB   │◄── Volume: mariadb_data
                     └─────────────┘
```

- **NGINX** — Reverse proxy and sole entry point into the infrastructure, serving HTTPS on port `443` with TLSv1.2 / TLSv1.3 and self-signed SSL certificates.
- **WordPress + PHP-FPM** — Configured automatically via WP-CLI on startup, connected to MariaDB over the isolated Docker bridge network.
- **MariaDB** — Relational database service initialized via shell bootstrap script with dedicated database, user, and root credentials from environment variables.
- **Persistence & Networking** — Bind-mounted Docker volumes (`wordpress_data`, `mariadb_data`) and a dedicated bridge network (`inception`).

## Prerequisites

- Docker & Docker Compose
- `make`

## Configuration

Copy the environment template and fill in your credentials and domain name:

```bash
cp srcs/.env.example srcs/.env
```

> Never commit `srcs/.env` — it is ignored by `.gitignore`.

## Usage

```bash
# Create data directories, build images, and start all containers
make

# Stop containers and remove volumes
make down

# Rebuild and restart the full stack
make re

# Full cleanup (containers, images, volumes, and local data)
make fclean
```

## Project Structure

```text
inception/
├── Makefile
└── srcs/
    ├── .env.example
    ├── docker-compose.yml
    └── requirements/
        ├── mariadb/     # Dockerfile, 50-server.cnf, init script
        ├── nginx/       # Dockerfile, nginx.conf, TLS setup script
        └── wordpress/   # Dockerfile, www.conf, WP-CLI setup script
```
