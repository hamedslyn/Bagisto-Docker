Bagisto Docker Environment
==========================

A complete Docker-based development and production environment for Bagisto.

This repository provides all required services to run Bagisto locally or on a server with minimal setup.

Features
--------

Included services:

-   PHP 8.3 FPM

-   Nginx

-   MySQL 8

-   Redis

-   Elasticsearch 7.17

-   Kibana 7.17

-   Mailpit

-   Supervisor (Production)

-   Cron Worker (Production)

-   Composer

-   Node.js

-   Xdebug (Development)

Supported Versions
------------------

-   Bagisto 2.x and later

-   PHP 8.3

-   MySQL 8.0

Prerequisites
-------------

Before starting, ensure the following are installed:

-   Docker

-   Docker Compose (plugin or standalone)

Verify installation:

```
docker --version
docker compose version

```

or

```
docker-compose --version

```

Project Structure
-----------------

```
.
├── workspace/
│   └── bagisto/
├── .configs/
│   ├── nginx/
│   ├── php/
│   ├── data/
│   └── .env*
├── Dockerfile
├── DockerfileProduction
├── docker-compose.yml
├── docker-compose.production.yml
├── setup.sh
└── setenv.sh

```

Quick Start
-----------

### 1\. Clone Repository

```
git clone <repository-url>
cd <repository-name>

```

### 2\. Download Bagisto

Copy or clone Bagisto into:

```
workspace/bagisto

```

Example:

```
git clone https://github.com/bagisto/bagisto.git workspace/bagisto

```

### 3\. Run Setup Script

```
chmod +x setup.sh
./setup.sh

```

The script will automatically:

-   Start Docker containers

-   Wait for MySQL to become available

-   Create databases

-   Install Composer dependencies

-   Copy environment files

-   Install Bagisto

-   Seed demo products

Access URLs
-----------

### Storefront

```
http://localhost

```

### Admin Panel

```
http://localhost/admin

```

Default credentials:

```
Email: admin@example.com
Password: admin123

```

### Mailpit

```
http://localhost:8025

```

### Kibana

```
http://localhost:5601

```

### Elasticsearch

```
http://localhost:9200

```

Development Environment
-----------------------

Start services:

```
docker compose up -d

```

Stop services:

```
docker compose down

```

Remove containers and volumes:

```
docker compose down -v

```

Access PHP container:

```
docker exec -it app bash

```

Run Artisan commands:

```
docker exec -it app php artisan migrate

```

Install Composer packages:

```
docker exec -it app composer install

```

Install NPM packages:

```
docker exec -it app npm install

```

Production Environment
----------------------

Use the production compose file:

```
docker compose -f docker-compose.production.yml up -d

```

Production stack includes:

-   Application Container

-   Supervisor Container

-   Worker Container

-   Nginx

-   MySQL

-   Redis

-   Elasticsearch

-   Kibana

-   Mailpit

### Supervisor

Processes are managed using Supervisor.

### Worker

Scheduled tasks are executed through Cron.

Environment Configuration
-------------------------

Configuration files are stored inside:

```
.configs/

```

Important files:

```
.configs/.env.setup
.configs/.env.development
.configs/.env.testing

```

Adjust them according to your environment.

Services
--------

| Service | Port |
| --- | --- |
| Nginx | 80 |
| HTTPS | 443 |
| MySQL | 3306 |
| Redis | 6379 |
| Elasticsearch | 9200 |
| Elasticsearch Transport | 9300 |
| Kibana | 5601 |
| Mailpit UI | 8025 |
| Mailpit SMTP | 1025 |

Troubleshooting
---------------

### Nginx shows 502 Bad Gateway

Verify PHP-FPM is running:

```
docker logs app

```

Verify Nginx configuration:

```
docker logs webserver

```

### MySQL Connection Issues

Check MySQL logs:

```
docker logs mysql

```

### Rebuild Containers

```
docker compose down -v
docker compose build --no-cache
docker compose up -d

```

Useful Commands
---------------

View running containers:

```
docker ps

```

View logs:

```
docker compose logs -f

```

Restart services:

```
docker compose restart

```

Contributing
------------

Pull requests and improvements are welcome.

License
-------

MIT License