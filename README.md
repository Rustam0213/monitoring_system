# Infrastructure Monitoring & Incident Management Platform

## 📌 Overview
This project is a small DevOps-oriented platform that simulates a real-world infrastructure with multiple servers.  
It provides resource monitoring, alerting, incident tracking, and basic self-healing mechanisms.

The main goal of this project is to demonstrate practical DevOps and SRE skills using a production-like setup.

---

## 🏗 Architecture
The infrastructure consists of three virtual machines:

- **Frontend Server** – hosts the web UI
- **Backend Server** – provides API and incident logic
- **Database Server** – stores metrics metadata and incident history

Each server exposes system metrics that are collected and visualized centrally.

---

## 🔧 Tech Stack
- Linux (Ubuntu)
- Docker & Docker Compose
- Prometheus
- Grafana
- Alertmanager
- Backend API (FastAPI / Node.js / Django)
- PostgreSQL
- GitHub Actions (CI/CD)

---

## 📊 Monitoring
The following metrics are collected from each server:
- CPU usage
- Memory usage
- Disk usage
- Network traffic

Metrics are scraped by Prometheus and visualized in Grafana dashboards.

---

## 🚨 Alerting
Alerting rules are defined for:
- High CPU usage
- High memory consumption
- Low disk space

Alerts are grouped by severity levels and sent to an external notification channel (e.g. Telegram or Email).

---

## 🧯 Incident Management
- Alerts are converted into incidents
- Incidents are stored with timestamps and severity
- Recovery events automatically close incidents
- Incident history is available via the backend API

---

## ♻ Self-Healing (Basic)
Some incidents can trigger automatic actions:
- Service restart
- Temporary request limiting
- Alert suppression during maintenance windows

A **dry-run mode** is available to simulate actions without affecting the system.

---

## ⚙ Automation
- Infrastructure provisioning and configuration is automated
- Services are deployed using containerization
- CI/CD pipeline builds and deploys services automatically

---

## 🎯 Project Goals
- Demonstrate DevOps and SRE fundamentals
- Practice infrastructure monitoring and alerting
- Show automation and reliability-oriented thinking
- Build a realistic portfolio project

---

## 🚀 Future Improvements
- Horizontal scaling simulation
- Advanced anomaly detection
- Log aggregation and tracing
- Role-based access control
- Kubernetes-based deployment

---

## 📎 Notes
This project is intended for learning and portfolio purposes and does not represent a full production system.
