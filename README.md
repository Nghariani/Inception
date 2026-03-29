# Inception Resume Project (Dockerized WordPress Stack)

## 🎯 Project Summary
A practical DevOps capstone project showcasing a full Docker Compose stack for a WordPress site:
- WordPress (PHP-FPM app)
- MariaDB (database)
- Nginx (reverse proxy)

---

## 🧩 Why this project matters for hiring
- Real-world infrastructure build from scratch
- Strong containerization skills with multi-service orchestration
- Best practices: persistent volumes, environment config, service dependencies
- Demonstrates an end-to-end web deployment workflow

---

## 📁 Repository structure
- `Makefile`: convenient commands (`build`, `start`, `stop`, `fclean`, `re`)
- `srcs/docker-compose.yml`: service definitions and network volumes
- `srcs/requirements/mariadb/`: MariaDB Dockerfile and custom config (`mariadb.cnf`)
- `srcs/requirements/wordpress/`: WordPress Dockerfile and PHP-FPM config (`www.conf`)
- `srcs/requirements/nginx/`: Nginx Dockerfile and reverse proxy config (`nginx.conf`)
- `*/*/tools/*.sh`: setup scripts used in image initialization (`mysql_setup.sh`, `wordpress_setup.sh`)

---

## ▶️ Quick start (local)
1. Clone the repository:
```bash
git clone https://github.com/<your-username>/CV.git
cd inception_resume
```
2. Build Docker images:
```bash
make build
```
3. Start services:
```bash
make start
```
4. Open in browser:
- `http://localhost`

5. Stop + clean:
```bash
make fclean
```

---

## 🔧 Technical details
- Docker Compose handles networking and startup order (`depends_on`)
- MariaDB persists data in host volume (`/home/ngharian/data/mariadb`)
- WP files persist in host volume (`/home/ngharian/data/wordpress`)
- Nginx routes public traffic to WordPress via proxy

---

## 💼 Recruiter highlights
- Full-stack deployment + infrastructure as code
- Ability to build maintainable, shareable environments
- Project structure supports CI/CD (future scale)
- Focused on reliability, repeatability, and security-ready patterns

---

## 📌 Notes
- Customize `docker-compose.yml` and `.env` values for production
- Run `sudo chown -R $(whoami):$(whoami) /home/ngharian/data` if permission issues exist

---
