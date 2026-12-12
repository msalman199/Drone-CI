# 🚀 Drone CI – Lab 1: Installation and Configuration

![Drone CI](https://img.shields.io/badge/Drone%20CI-Continuous%20Integration-blue?style=for-the-badge&logo=drone)
![Docker](https://img.shields.io/badge/Docker-Containerization-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-OAuth%20Integration-181717?style=for-the-badge&logo=github)
![DevOps](https://img.shields.io/badge/DevOps-Automation-orange?style=for-the-badge&logo=devops)
![Linux](https://img.shields.io/badge/Linux-System%20Administration-black?style=for-the-badge&logo=linux)

## 📌 Lab Overview

Welcome to **Lab 1: Installing Drone CI**!

In this lab, we explore the installation and configuration of **Drone CI**, a lightweight, container-native continuous integration platform designed to automate software development workflows.

The primary objective is to establish a functional Drone CI environment using Docker containers on a single Linux machine, integrate it with GitHub through OAuth authentication, configure Drone agents, and execute a test pipeline.

This lab provides a practical foundation for understanding CI/CD infrastructure and automated software delivery.

---

## 🎯 Learning Objectives

By completing this lab, you will gain practical experience in:

- 🚀 Installing and configuring Drone CI Server.
- 🐳 Deploying Drone CI using Docker containers.
- ⚙️ Configuring Drone agents for pipeline execution.
- 🔗 Integrating GitHub repositories with Drone CI.
- 🔐 Implementing OAuth authentication.
- 🔑 Managing authentication credentials and CI/CD secrets.
- 📄 Creating YAML-based CI/CD pipeline configurations.
- 🧪 Executing and validating automated test pipelines.
- 🛠️ Troubleshooting common Drone CI installation issues.

---

## 🏗️ Lab Architecture

The lab implements a container-based CI/CD architecture consisting of:

```text
                 ┌──────────────────────┐
                 │      Developer       │
                 └──────────┬───────────┘
                            │
                            ▼
                 ┌──────────────────────┐
                 │       GitHub         │
                 │  Source Repository   │
                 └──────────┬───────────┘
                            │
                     OAuth Authentication
                            │
                            ▼
                 ┌──────────────────────┐
                 │     Drone CI Server  │
                 │  Pipeline Management│
                 └──────────┬───────────┘
                            │
                      Pipeline Trigger
                            │
                            ▼
                 ┌──────────────────────┐
                 │     Drone Agent      │
                 │   Pipeline Executor  │
                 └──────────┬───────────┘
                            │
                            ▼
                 ┌──────────────────────┐
                 │    Docker Containers │
                 │   Build and Testing  │
                 └──────────────────────┘
```

---

## 🛠️ Technologies & Tools

| Technology | Purpose |
|---|---|
| 🐧 Linux | Host operating system |
| 🐳 Docker | Container deployment |
| 🚀 Drone CI | Continuous integration |
| 🔗 GitHub | Source code management |
| 🔐 OAuth | Authentication and authorization |
| 📄 YAML | Pipeline configuration |
| ⚙️ Drone Agent | Pipeline execution |

---

## 🔬 Key Lab Tasks

### 1️⃣ Drone CI Server Installation
- Installed Drone CI Server using Docker containers.
- Configured the server on a single Linux machine.
- Established the required container networking.

### 2️⃣ Drone Agent Configuration
- Configured Drone agents to execute CI/CD pipelines.
- Established communication between the server and agents.
- Verified pipeline execution capabilities.

### 3️⃣ GitHub OAuth Integration
- Integrated Drone CI with GitHub.
- Configured OAuth authentication.
- Established secure repository access.
- Enabled GitHub repository integration.

### 4️⃣ Test Pipeline Creation
- Created a test pipeline using YAML configuration.
- Connected the pipeline with a GitHub repository.
- Triggered pipeline execution.
- Verified successful execution.

### 5️⃣ Troubleshooting & Validation
- Explored common Drone CI installation issues.
- Investigated Docker networking problems.
- Reviewed authentication and configuration issues.
- Validated the complete CI/CD environment.

---

## 💡 Key Achievements

By completing this lab, the following milestones were achieved:

- ✅ Successfully installed Drone CI Server.
- ✅ Configured Drone agents for automated execution.
- ✅ Integrated GitHub using OAuth authentication.
- ✅ Established Docker-based CI/CD infrastructure.
- ✅ Created and executed a functional test pipeline.
- ✅ Practiced troubleshooting common CI/CD issues.

---

## 📚 Skills Developed

| Skill | Practical Experience |
|---|---|
| DevOps Engineering | CI/CD infrastructure and automation |
| Containerization | Docker containers and networking |
| CI/CD Administration | Drone CI installation and configuration |
| Cloud-Native Integration | GitHub repository connectivity |
| Security | OAuth authentication and secrets management |
| Pipeline as Code | YAML-based pipeline definitions |
| Troubleshooting | CI/CD infrastructure diagnostics |

---

## 🚀 Next Steps – Advanced Drone CI

After completing the installation, the next stage is exploring advanced Drone CI capabilities.

Planned learning areas include:

- 🔹 Designing complex multi-stage pipelines.
- 🔹 Implementing automated testing workflows.
- 🔹 Building automated deployment pipelines.
- 🔹 Configuring different runners and executors.
- 🔹 Managing CI/CD secrets securely.
- 🔹 Integrating notification systems.
- 🔹 Connecting Drone CI with additional DevOps tools.
- 🔹 Implementing production-oriented CI/CD workflows.

---

## 🎓 Conclusion

Congratulations! You have successfully completed **Lab 1: Installing Drone CI**.

Throughout this hands-on lab, you installed Drone CI Server using Docker, configured agents, integrated GitHub through OAuth authentication, and successfully created and executed a test pipeline.

This practical experience establishes a strong foundation in DevOps automation, containerization, CI/CD infrastructure management, authentication, and pipeline as code.

Drone CI provides a lightweight and powerful platform for automating software delivery workflows. The knowledge gained from this lab will help you progress toward designing, implementing, and maintaining reliable CI/CD pipelines in professional DevOps environments.

**Keep Learning, Keep Automating, and Keep Building!** 🚀

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**

Cloud DevOps Engineer | Linux Administrator

🔗 GitHub: [msalman199](https://github.com/msalman199)

🔗 LinkedIn: [Muhammad Salman](https://www.linkedin.com/in/muhammad-salman-519359350/)

---

⭐ **If you find this repository helpful, don't forget to give it a star!**

#DroneCI #DevOps #CICD #Docker #GitHub #Linux #Automation #PipelineAsCode #CloudDevOps #ContinuousIntegration
