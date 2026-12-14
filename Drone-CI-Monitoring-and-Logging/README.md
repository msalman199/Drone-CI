# 🚀 Drone CI/CD – Complete Observability Stack with ELK, Prometheus & Grafana

![Drone CI](https://img.shields.io/badge/Drone-CI%2FCD-blue?style=for-the-badge&logo=drone&logoColor=white)
![Gitea](https://img.shields.io/badge/Gitea-Git%20Server-609926?style=for-the-badge&logo=gitea&logoColor=white)
![Elasticsearch](https://img.shields.io/badge/Elasticsearch-Log%20Storage-yellow?style=for-the-badge&logo=elasticsearch&logoColor=white)
![Logstash](https://img.shields.io/badge/Logstash-Log%20Processing-black?style=for-the-badge&logo=logstash&logoColor=white)
![Kibana](https://img.shields.io/badge/Kibana-Log%20Visualization-E8478B?style=for-the-badge&logo=kibana&logoColor=white)
![Prometheus](https://img.shields.io/badge/Prometheus-Monitoring-orange?style=for-the-badge&logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-Dashboards-orange?style=for-the-badge&logo=grafana&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Containerization-blue?style=for-the-badge&logo=docker&logoColor=white)

## 📌 Overview

This project demonstrates the implementation of a complete, self-hosted CI/CD observability stack by integrating Drone CI, Gitea, the ELK Stack, Prometheus, Grafana, and Blackbox Exporter.

The environment combines automated pipeline execution, centralized log management, service availability monitoring, and infrastructure observability within a unified monitoring architecture.

Drone CI and Gitea provide the CI/CD foundation, while Elasticsearch, Logstash, and Kibana handle centralized log storage, processing, and visualization.

Prometheus collects monitoring metrics, Grafana provides interactive dashboards, and Blackbox Exporter performs HTTP health checks against application endpoints.

The lab also demonstrates how CI pipeline events can be forwarded directly to a log ingestion endpoint and verified in Elasticsearch.

## 🎯 Lab Objectives

- 🚀 Deploy a self-hosted Drone CI server.
- 🗂️ Configure Gitea for Git repository management.
- 🔗 Integrate Drone CI with Gitea.
- 📊 Deploy the ELK Stack for centralized logging.
- 🔍 Configure Elasticsearch for log storage and searching.
- ⚙️ Implement log ingestion and processing.
- 📈 Deploy Prometheus for monitoring.
- 📉 Configure Grafana dashboards.
- 🌐 Integrate Blackbox Exporter for HTTP monitoring.
- ❤️ Monitor Drone CI using its actual `/healthz` endpoint.
- 📥 Forward CI pipeline events to a log ingestion endpoint.
- 🔎 Verify log ingestion through Elasticsearch.
- 🛠️ Validate service health using a documented verification checklist.

## 🏗️ Architecture Overview

The observability environment consists of three primary layers.

### 1. CI/CD Layer

- Drone CI Server
- Gitea Git Server
- Automated pipeline execution
- Git-based webhook integration

### 2. Centralized Logging Layer

- Elasticsearch
- Logstash
- Kibana
- CI pipeline log ingestion

### 3. Monitoring & Visualization Layer

- Prometheus
- Grafana
- Blackbox Exporter
- HTTP service health monitoring
- Host metrics monitoring

### 🔄 Monitoring Workflow

```text
                 DEVELOPER
                     |
                     |
                Git Push
                     |
                     v
              +-------------+
              |    Gitea    |
              | Git Server  |
              +-------------+
                     |
                  Webhook
                     |
                     v
              +-------------+
              |  Drone CI   |
              | CI/CD Server|
              +-------------+
                     |
                Pipeline Jobs
                     |
             +-------+--------+
             |                |
             v                v
        Log Ingestion     Build Execution
             |
             v
       +-------------+
       | Elasticsearch|
       | Log Storage  |
       +-------------+
             |
             v
       +-------------+
       |   Kibana    |
       | Visualization|
       +-------------+


       MONITORING ARCHITECTURE

       +------------------+
       | Blackbox Exporter|
       +------------------+
                |
          HTTP Probes
                |
                v
       +------------------+
       |    Prometheus    |
       | Metrics Collection|
       +------------------+
                |
                v
       +------------------+
       |     Grafana      |
       | Monitoring       |
       | Dashboards       |
       +------------------+
```

## 🛠️ Technologies & Tools

| Technology | Purpose |
|---|---|
| Drone CI | CI/CD pipeline automation |
| Gitea | Self-hosted Git repository management |
| Elasticsearch | Centralized log storage and search |
| Logstash | Log processing and ingestion |
| Kibana | Log visualization and analysis |
| Prometheus | Metrics collection and monitoring |
| Grafana | Monitoring dashboards and visualization |
| Blackbox Exporter | HTTP endpoint health monitoring |
| Docker | Containerization |
| Docker Compose | Multi-container orchestration |
| Linux | Infrastructure and service management |
| HTTP | Service communication and health checks |

## 📂 Project Structure

```text
Drone-CI-CD-Observability/
│
├── docker-compose.yml
│
├── drone/
│   └── drone.env
│
├── gitea/
│   └── configuration/
│
├── elk/
│   ├── elasticsearch/
│   │   └── elasticsearch.yml
│   │
│   ├── logstash/
│   │   ├── logstash.yml
│   │   └── pipeline/
│   │       └── logstash.conf
│   │
│   └── kibana/
│       └── kibana.yml
│
├── prometheus/
│   └── prometheus.yml
│
├── blackbox/
│   └── blackbox.yml
│
├── grafana/
│   └── provisioning/
│
├── scripts/
│   └── verify-services.sh
│
└── README.md
```

*Note: This is a recommended directory structure representing the components covered in the lab.*

## ⚙️ Key Implementation Areas

### 1. Drone CI and Gitea Integration

Established a self-hosted CI/CD environment using Drone CI and Gitea.

Key activities:

- Deployed the Drone CI server.
- Configured the Gitea Git server.
- Integrated Drone with Gitea.
- Established webhook-based pipeline triggering.
- Verified repository integration.
- Executed automated CI/CD workflows.

### 2. ELK Stack Deployment

Implemented centralized logging using the ELK Stack.

**Elasticsearch**
- Stores centralized application and pipeline logs.
- Supports searching and analyzing ingested events.
- Provides an indexed log storage backend.

**Logstash**
- Processes incoming log events.
- Supports log ingestion and transformation.
- Forwards processed events to Elasticsearch.

**Kibana**
- Provides log visualization.
- Enables centralized log searching.
- Helps investigate pipeline execution events.

### 3. CI Pipeline Log Ingestion

Connected a Drone CI pipeline step directly to a log ingestion endpoint.

This implementation demonstrated how CI pipeline events can be forwarded to the centralized logging infrastructure.

Key activities:

- Generated pipeline log events.
- Forwarded events to the ingestion endpoint.
- Verified successful event delivery.
- Confirmed that events were indexed in Elasticsearch.
- Validated log availability through Elasticsearch searches.

### 4. Prometheus Monitoring Configuration

Deployed Prometheus to collect monitoring metrics from configured targets.

Monitoring activities included:

- Configuring Prometheus scrape jobs.
- Defining monitoring targets.
- Integrating Blackbox Exporter.
- Collecting HTTP probe metrics.
- Monitoring host-level metrics.
- Validating target availability.

### 5. Blackbox Exporter Integration

Configured Blackbox Exporter to monitor the availability of services through HTTP health checks.

An important troubleshooting lesson from this lab was identifying an incorrect monitoring assumption.

**Important:**

The Drone server container does not expose a native Prometheus `/metrics` endpoint by default.

Instead of configuring a nonexistent metrics endpoint, the monitoring environment was corrected to probe Drone's actual health endpoint:

```text
/healthz
```

This ensures that the configured monitoring target represents a real endpoint that can return valid health-check responses.

### 6. Grafana Dashboard Integration

Integrated Grafana with Prometheus as its metrics data source.

The monitoring environment provides visibility into:

- Service availability.
- HTTP probe success.
- Endpoint response behavior.
- Host-level metrics.
- Monitoring target health.
- Infrastructure performance.

### 7. Service Health Verification

Created and followed a documented verification checklist to validate the observability environment.

The verification process covered:

- Drone CI availability.
- Gitea service health.
- Elasticsearch accessibility.
- Logstash ingestion.
- Kibana availability.
- Prometheus target status.
- Blackbox HTTP probe results.
- Grafana dashboard accessibility.
- Successful CI event ingestion.

## ❤️ Important Monitoring Configuration

### Drone Health Check

The correct Drone health endpoint used in this lab is:

```text
http://drone-server:80/healthz
```

The actual hostname and port depend on the Docker network and service configuration.

### Blackbox Exporter Metrics

Blackbox Exporter provides useful probe metrics, including:

| Metric | Description |
|---|---|
| `probe_success` | Indicates whether a probe succeeded |
| `probe_duration_seconds` | Measures probe execution duration |
| `probe_http_status_code` | Reports the HTTP response status |
| `probe_dns_lookup_time_seconds` | Measures DNS lookup time |

### Prometheus Monitoring

Example Prometheus scrape configuration:

```yaml
scrape_configs:

  - job_name: 'prometheus'
    static_configs:
      - targets:
          - 'prometheus:9090'

  - job_name: 'blackbox'
    static_configs:
      - targets:
          - 'blackbox-exporter:9115'

  - job_name: 'drone-health'
    metrics_path: /probe
    params:
      module: [http_2xx]
    static_configs:
      - targets:
          - 'http://drone-server:80/healthz'
    relabel_configs:
      - source_labels: [__address__]
        target_label: __param_target

      - source_labels: [__param_target]
        target_label: instance

      - target_label: __address__
        replacement: 'blackbox-exporter:9115'
```

*Note: Adjust service names, ports, and network settings to match your Docker Compose configuration.*

## 🔍 Verification Checklist

| Component | Verification |
|---|---|
| Drone CI | Verify server accessibility |
| Gitea | Verify Git server availability |
| Webhook | Confirm pipeline triggering |
| Elasticsearch | Verify indexed log events |
| Logstash | Check log ingestion |
| Kibana | Verify log searching and visualization |
| Prometheus | Check scrape targets |
| Blackbox Exporter | Verify HTTP probe results |
| Grafana | Confirm Prometheus data source |
| Health Endpoint | Verify Drone `/healthz` response |

## 🔐 Security & Monitoring Best Practices

- Use secure credentials for Drone and Gitea integration.
- Store sensitive values using environment variables or secrets.
- Avoid exposing Elasticsearch and monitoring interfaces publicly.
- Restrict access to Grafana and Kibana.
- Use appropriate Docker network isolation.
- Monitor actual service endpoints.
- Validate monitoring targets before deployment.
- Maintain centralized logs for troubleshooting.
- Configure appropriate log retention policies.
- Implement alerting for critical service failures.

## 📚 Key Learning Outcomes

After completing this lab, the following technical skills were developed:

- Building a self-hosted CI/CD environment.
- Integrating Drone CI with Gitea.
- Deploying centralized logging using ELK.
- Managing logs through Elasticsearch.
- Processing log events with Logstash.
- Searching and visualizing logs through Kibana.
- Configuring Prometheus monitoring.
- Integrating Grafana dashboards.
- Implementing Blackbox HTTP health probes.
- Monitoring service health through real endpoints.
- Forwarding CI pipeline events to centralized logging.
- Troubleshooting incorrect monitoring configurations.
- Verifying service health across a multi-container environment.

## 🚀 Future Improvements

The observability environment can be extended with the following enhancements:

**1. Drone Metrics Exporter**

Implement a dedicated Prometheus exporter or sidecar integration to expose Drone build statistics and additional CI/CD metrics.

**2. Filebeat Integration**

Replace manual `curl`-based log forwarding with Filebeat to automatically collect and ship container logs.

**3. Grafana Alerting**

Configure alerting rules to notify a webhook when service availability drops.

Example Prometheus alert condition:

```promql
probe_success == 0
```

**4. Advanced CI/CD Monitoring**

Monitor build duration, pipeline failures, deployment status, and job execution trends.

**5. Centralized Infrastructure Observability**

Extend monitoring to additional Docker containers, Linux servers, and application services.

## 🏆 Conclusion

In this lab, a complete self-hosted CI/CD observability stack was successfully built by integrating Drone CI and Gitea for pipeline execution, the ELK Stack for centralized logging, and Prometheus with Grafana and Blackbox Exporter for service health and infrastructure monitoring.

A key troubleshooting achievement was identifying that the Drone server container does not expose a native Prometheus `/metrics` endpoint by default. Instead, Blackbox Exporter was correctly configured to monitor Drone through its actual `/healthz` endpoint, ensuring that every configured monitoring target represented a genuine and valid service endpoint.

Additionally, a Drone CI pipeline step was connected directly to a log ingestion endpoint. The generated event was successfully forwarded and verified in Elasticsearch. A documented verification checklist was also used to confirm the health and accessibility of the integrated services.

This lab provided practical experience in **CI/CD observability, centralized logging, metrics collection, service health monitoring, infrastructure troubleshooting, and DevOps automation.**

The completed architecture provides a strong foundation for extending observability through dedicated Drone metrics exporters, automated container log collection using Filebeat, and Grafana alerting rules that trigger webhook notifications when critical services become unavailable.

## 👨‍💻 Author

**Hafiz Muhammad Salman**

Cloud DevOps Engineer | Linux Administrator

🔗 **GitHub:** https://github.com/msalman199

🔗 **LinkedIn:** https://www.linkedin.com/in/muhammad-salman-519359350/

---

⭐ If you find this project useful, don't forget to give the repository a star!

### 🏷️ Tags

#DroneCI #Gitea #DevOps #CICD #ELKStack #Elasticsearch #Logstash #Kibana #Prometheus #Grafana #BlackboxExporter #Docker #Monitoring #Observability #CentralizedLogging #Automation #CloudDevOps #InfrastructureMonitoring
