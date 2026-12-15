# 🚀 CI/CD Observability Stack | Drone CI, Gitea, ELK, Prometheus & Grafana

![CI/CD](https://img.shields.io/badge/CI%2FCD-Automation-blue?style=for-the-badge&logo=drone)
![Gitea](https://img.shields.io/badge/Gitea-Self--Hosted-red?style=for-the-badge&logo=gitea)
![Elasticsearch](https://img.shields.io/badge/Elasticsearch-Logging-005571?style=for-the-badge&logo=elasticsearch)
![Logstash](https://img.shields.io/badge/Logstash-Data%20Processing-00A9E0?style=for-the-badge&logo=logstash)
![Kibana](https://img.shields.io/badge/Kibana-Visualization-E8478B?style=for-the-badge&logo=kibana)
![Prometheus](https://img.shields.io/badge/Prometheus-Monitoring-E6522C?style=for-the-badge&logo=prometheus)
![Grafana](https://img.shields.io/badge/Grafana-Dashboards-F46800?style=for-the-badge&logo=grafana)
![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?style=for-the-badge&logo=docker)

## 📌 Project Overview

This project demonstrates how to build a complete, self-hosted **CI/CD Observability and Monitoring Stack** by integrating Drone CI, Gitea, the ELK Stack, Prometheus, Grafana, and Blackbox Exporter.

The primary objective is to establish centralized logging, automated pipeline monitoring, service health checks, and infrastructure observability in a self-hosted DevOps environment.

The lab demonstrates how CI/CD events can be collected and analyzed through Elasticsearch while Prometheus and Grafana provide service availability monitoring and visualization.

## 🎯 Lab Objectives

- ⚙️ Build a self-hosted CI/CD environment using Drone CI and Gitea.
- 🔄 Integrate Git-based workflows with automated pipeline execution.
- 📊 Implement centralized logging using the ELK Stack.
- 🔍 Store and search CI/CD events through Elasticsearch.
- 📈 Configure Prometheus for monitoring and metrics collection.
- 📉 Integrate Grafana for monitoring dashboards and visualization.
- 🌐 Configure Blackbox Exporter for HTTP endpoint monitoring.
- ❤️ Monitor Drone CI availability through its `/healthz` endpoint.
- 🔗 Connect CI pipeline steps directly to log ingestion endpoints.
- 🛠️ Validate monitoring targets and troubleshoot incorrect configurations.

## 🏗️ Technology Stack

| Technology | Purpose |
|---|---|
| Drone CI | Continuous Integration and pipeline automation |
| Gitea | Self-hosted Git repository management |
| Elasticsearch | Centralized log storage and searching |
| Logstash | Log processing and data transformation |
| Kibana | Log visualization and analysis |
| Prometheus | Metrics collection and monitoring |
| Grafana | Monitoring dashboards and visualization |
| Blackbox Exporter | HTTP endpoint availability monitoring |
| Docker | Containerization and service deployment |

## 🔄 Architecture Overview

The lab integrates two major observability components:

### 1️⃣ CI/CD Pipeline and Logging

```text
        Developer
            |
            v
       Gitea Server
            |
            v
         Drone CI
            |
            v
      Pipeline Execution
            |
            v
       CI Log Event
            |
            v
    Log Ingestion Endpoint
            |
            v
      Elasticsearch
            |
            v
          Kibana
            |
            v
    Log Search & Analysis
```

### 2️⃣ Monitoring and Observability

```text
          Prometheus
               |
       +-------+--------+
       |                |
       v                v
  Node Exporter    Blackbox Exporter
       |                |
       v                v
 Host Metrics     HTTP Health Checks
                        |
                        v
                 Drone /healthz
                        |
                        v
                    Grafana
                        |
                        v
              Monitoring Dashboards
```

## 🧪 Key Lab Implementations

### ⚙️ 1. Self-Hosted CI/CD Environment
- Integrated Gitea with Drone CI.
- Configured automated pipeline execution.
- Established a self-hosted DevOps workflow.
- Connected pipeline execution with observability services.

### 📦 2. Centralized Logging with ELK
- Configured Elasticsearch for centralized event storage.
- Integrated the log ingestion endpoint with a CI pipeline step.
- Generated CI/CD log events.
- Verified successful event ingestion into Elasticsearch.
- Used Kibana for centralized log searching and analysis.

### 📊 3. Prometheus Monitoring
- Configured Prometheus monitoring targets.
- Integrated exporters for infrastructure metrics.
- Validated monitoring target availability.
- Corrected invalid monitoring endpoint configurations.

### 🌐 4. Blackbox Exporter Integration
- Configured HTTP-based service health monitoring.
- Used Drone's actual `/healthz` endpoint.
- Avoided relying on a nonexistent Drone server `/metrics` endpoint.
- Verified successful HTTP probing through Blackbox Exporter.
- Integrated probe results into Prometheus.

### 📈 5. Grafana Observability
- Integrated Grafana with Prometheus.
- Prepared monitoring and visualization capabilities.
- Used collected metrics to observe service health.
- Established a foundation for future dashboards and alerting.

## 🔍 Important Technical Achievement

One important troubleshooting lesson from this lab was understanding that the Drone server container does not expose a native Prometheus `/metrics` endpoint by default.

Instead of configuring an invalid monitoring target, the lab used:

```text
Drone Health Endpoint:

http://drone-server:80/healthz
```

Blackbox Exporter performs an HTTP health check against this endpoint, and Prometheus collects the resulting probe metrics.

This ensures that monitoring configurations target real, accessible endpoints rather than assumed metrics paths.

## ✅ Verification Checklist

The following components were validated during the lab:

- [x] Gitea server availability.
- [x] Drone CI server availability.
- [x] CI/CD pipeline execution.
- [x] CI pipeline log event generation.
- [x] Log ingestion endpoint connectivity.
- [x] Successful Elasticsearch event ingestion.
- [x] Elasticsearch service availability.
- [x] Prometheus monitoring configuration.
- [x] Blackbox Exporter HTTP probing.
- [x] Drone `/healthz` endpoint verification.
- [x] Grafana service availability.
- [x] Monitoring target validation.

## 🚀 Skills Gained

By completing this lab, I strengthened my practical knowledge of:

- 🔹 CI/CD pipeline observability.
- 🔹 Self-hosted Git and automation platforms.
- 🔹 Centralized logging and log management.
- 🔹 Elasticsearch data ingestion and searching.
- 🔹 Prometheus monitoring configuration.
- 🔹 Grafana monitoring and visualization.
- 🔹 Blackbox HTTP probing.
- 🔹 Docker-based infrastructure deployment.
- 🔹 Service health monitoring and troubleshooting.
- 🔹 DevOps monitoring architecture.

## 🔮 Future Improvements

The lab can be extended with the following improvements:

1. **Drone Metrics Exporter:** Deploy a dedicated Prometheus exporter sidecar to collect Drone build statistics.
2. **Filebeat Integration:** Replace manual `curl` log submissions with automated container log shipping through Filebeat.
3. **Grafana Alerting:** Configure alerting rules to notify a webhook whenever `probe_success` drops to zero.
4. **Advanced Dashboards:** Build dashboards for CI/CD pipeline performance, infrastructure metrics, and service availability.
5. **Automated Incident Notifications:** Integrate monitoring alerts with external notification platforms.
6. **Log Analysis Automation:** Implement automated log processing and error detection workflows.

## 🎓 Learning Outcome

This lab demonstrates how different DevOps tools can work together to create a complete observability environment for self-hosted CI/CD infrastructure.

By combining Drone CI and Gitea with Elasticsearch, Logstash, Kibana, Prometheus, Grafana, and Blackbox Exporter, I gained hands-on experience in centralized logging, pipeline monitoring, service health checks, and infrastructure observability.

Most importantly, this project reinforced the importance of validating real service endpoints and monitoring configurations before integrating them into a production-style environment.

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**

🚀 Cloud DevOps Engineer | Linux System Administrator

🔗 **GitHub:** https://github.com/msalman199

🔗 **LinkedIn:** https://www.linkedin.com/in/hafiz-muhammad-salman-519359350/

---

⭐ If you find this project useful, don't forget to star the repository!
