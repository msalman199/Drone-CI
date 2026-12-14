# 🚀 Drone CI – Lab 2: Configuring Drone with GitHub

![Drone CI](https://img.shields.io/badge/Drone%20CI-Continuous%20Integration-blue?style=for-the-badge&logo=drone)
![GitHub](https://img.shields.io/badge/GitHub-OAuth%20Integration-181717?style=for-the-badge&logo=github)
![Python](https://img.shields.io/badge/Python-Application%20Testing-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Containerization-2496ED?style=for-the-badge&logo=docker)
![Linux](https://img.shields.io/badge/Linux-System%20Administration-black?style=for-the-badge&logo=linux)
![DevOps](https://img.shields.io/badge/DevOps-CI%2FCD%20Automation-orange?style=for-the-badge)

## 📌 Lab Overview

Welcome to **Lab 2: Configuring Drone with GitHub!**

In this hands-on lab, we explore the integration of **Drone CI with GitHub** to build an automated Continuous Integration and Continuous Delivery (CI/CD) workflow.

The primary objective is to configure Drone CI to monitor GitHub repositories, automatically trigger pipelines whenever code changes are pushed, execute Python unit tests, and monitor build results through the Drone dashboard.

This lab demonstrates how modern DevOps teams automate software testing, improve code quality, and accelerate development workflows using open-source CI/CD technologies.

---

## 🎯 Learning Objectives

By completing this lab, you will gain practical experience in:

- 🚀 Installing and configuring Drone CI Server on Linux.
- 🔗 Integrating Drone CI with GitHub using OAuth authentication.
- 🐍 Developing a sample Python application.
- 🧪 Writing and executing Python unit tests.
- 📄 Creating CI/CD pipeline configurations using `.drone.yml`.
- ⚙️ Configuring automated pipeline triggers.
- 🔄 Automating builds on GitHub push events.
- 🌿 Implementing branch-based pipeline execution.
- 📊 Monitoring pipeline execution through the Drone dashboard.
- 🛠️ Troubleshooting common CI/CD integration issues.

---

## 🏗️ Lab Architecture

The following architecture demonstrates the automated workflow between GitHub, Drone CI, Docker, and Python testing.

```text
                  ┌──────────────────────┐
                  │      Developer       │
                  └──────────┬───────────┘
                             │
                       Push Code Changes
                             │
                             ▼
                  ┌──────────────────────┐
                  │       GitHub         │
                  │   Source Repository  │
                  └──────────┬───────────┘
                             │
                        Webhook Event
                             │
                             ▼
                  ┌──────────────────────┐
                  │      Drone CI        │
                  │    CI/CD Server      │
                  └──────────┬───────────┘
                             │
                      Pipeline Trigger
                             │
                             ▼
                  ┌──────────────────────┐
                  │    Docker Runtime    │
                  │  Build Environment   │
                  └──────────┬───────────┘
                             │
                             ▼
                  ┌──────────────────────┐
                  │    Python Testing    │
                  │   Unit Test Suite    │
                  └──────────┬───────────┘
                             │
                             ▼
                  ┌──────────────────────┐
                  │   Pipeline Results   │
                  │   Drone Dashboard    │
                  └──────────────────────┘
```

---

## 🛠️ Technologies & Tools

| Technology | Purpose |
|---|---|
| 🚀 Drone CI | Continuous Integration automation |
| 🔗 GitHub | Source code management |
| 🔐 OAuth | Secure authentication |
| 🐧 Linux | CI/CD server environment |
| 🐳 Docker | Containerized build environment |
| 🐍 Python | Sample application development |
| 🧪 Unit Testing | Automated application testing |
| 📄 YAML | Pipeline as Code |
| 🔔 Webhooks | Automated pipeline triggers |

---

## 🔬 Key Lab Tasks

### 1️⃣ Drone CI Server Configuration

- Installed and configured Drone CI Server on a Linux machine.
- Verified server functionality.
- Prepared the environment for GitHub integration.
- Configured the required CI/CD infrastructure.

### 2️⃣ GitHub OAuth Integration

- Connected Drone CI with GitHub.
- Configured OAuth authentication.
- Authorized Drone to access GitHub repositories.
- Verified repository synchronization and integration.

### 3️⃣ Python Application Development

- Created a sample Python application.
- Organized application source files.
- Developed comprehensive unit tests.
- Prepared the application for automated testing.

### 4️⃣ CI/CD Pipeline Configuration

- Created a `.drone.yml` pipeline configuration file.
- Defined automated pipeline execution steps.
- Configured the Python testing environment.
- Integrated automated testing into the CI workflow.

### 5️⃣ Automated Pipeline Triggers

- Configured automatic pipeline execution on GitHub push events.
- Tested automated build triggers.
- Explored branch-based pipeline execution.
- Verified pipeline behavior under different trigger scenarios.

### 6️⃣ Pipeline Monitoring & Troubleshooting

- Monitored pipeline execution through the Drone dashboard.
- Analyzed build logs and execution results.
- Investigated common pipeline failures.
- Practiced troubleshooting authentication, configuration, and execution issues.

---

## ⚙️ CI/CD Workflow

The automated CI/CD workflow follows these steps:

1. **Code Development:** A developer creates or modifies application code.
2. **GitHub Push:** Changes are pushed to the GitHub repository.
3. **Webhook Notification:** GitHub sends an event notification to Drone CI.
4. **Pipeline Execution:** Drone CI automatically triggers the configured pipeline.
5. **Docker Environment:** The pipeline executes inside its configured container environment.
6. **Automated Testing:** Python unit tests are executed.
7. **Build Validation:** Drone evaluates the pipeline execution results.
8. **Dashboard Monitoring:** Developers review build status, logs, and execution details.

---

## 📂 Important Configuration File

### `.drone.yml`

The `.drone.yml` file is the central configuration file used to define Drone CI pipelines.

It describes the automated workflow, including:

- Pipeline execution environment.
- Build and testing commands.
- Automated testing stages.
- Trigger conditions.
- Container-based execution steps.

**Why `.drone.yml` Matters:**

It enables Infrastructure and Pipeline as Code practices by keeping CI/CD workflow definitions alongside application source code in GitHub.

---

## 💡 Key Achievements

By successfully completing this lab, you have:

- ✅ Installed and configured Drone CI Server on Linux.
- ✅ Integrated Drone CI with GitHub through OAuth.
- ✅ Developed a sample Python application.
- ✅ Created comprehensive unit tests.
- ✅ Configured automated CI/CD pipelines.
- ✅ Implemented `.drone.yml` pipeline configuration.
- ✅ Automated pipeline triggers for GitHub push events.
- ✅ Tested branch-based build scenarios.
- ✅ Monitored pipeline execution through the Drone dashboard.
- ✅ Practiced troubleshooting common Drone CI issues.

---

## 🌟 Real-World Applications

The skills developed in this lab are directly applicable to professional DevOps environments.

| Application | Business Benefit |
|---|---|
| Automated Quality Assurance | Detects software defects early |
| Continuous Integration | Automates code integration |
| Faster Development Cycles | Provides immediate feedback |
| Consistent Build Environments | Improves build reproducibility |
| Team Collaboration | Provides visibility into build status |
| Risk Reduction | Identifies problems before deployment |
| Automated Testing | Reduces repetitive manual testing |

---

## 📚 Skills Developed

| Skill | Practical Experience |
|---|---|
| DevOps Engineering | CI/CD workflow implementation |
| Drone CI | Server configuration and pipeline management |
| GitHub Integration | OAuth and repository integration |
| Python Development | Application development and testing |
| Docker | Containerized pipeline execution |
| YAML | Pipeline as Code |
| Webhooks | Event-driven automation |
| Troubleshooting | CI/CD pipeline diagnostics |
| Software Testing | Automated unit testing |

---

## 🚀 Next Steps – Advanced Drone CI

After completing this lab, you are ready to explore more advanced Drone CI capabilities.

Future learning objectives include:

- 🔹 Designing multi-stage CI/CD pipelines.
- 🔹 Implementing matrix builds for multiple environments.
- 🔹 Integrating Docker Hub and other container registries.
- 🔹 Automating application deployments.
- 🔹 Deploying applications to cloud platforms.
- 🔹 Implementing advanced security configurations.
- 🔹 Managing environment-specific secrets.
- 🔹 Building production-ready CI/CD workflows.
- 🔹 Integrating monitoring and notification systems.

---

## 🎓 Conclusion

Congratulations! You have successfully completed **Lab 2: Configuring Drone with GitHub**.

Throughout this hands-on lab, you established a complete integration between Drone CI and GitHub using OAuth authentication. You developed a Python application, implemented automated unit testing, configured a CI/CD pipeline through `.drone.yml`, and enabled automatic pipeline execution through GitHub push events.

You also gained practical experience with branch-based builds, pipeline monitoring, execution analysis, and troubleshooting.

This lab demonstrates how CI/CD automation improves software quality, accelerates development cycles, strengthens collaboration, and reduces deployment risks.

The automated pipeline you configured provides continuous feedback whenever new code changes are pushed to your repository, establishing an important foundation for advanced DevOps engineering.

**Keep Learning, Keep Automating, and Keep Building!** 🚀

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**

Cloud DevOps Engineer | Linux Administrator

- 🐙 GitHub: [msalman199](https://github.com/msalman199)
- 💼 LinkedIn: [Muhammad Salman](https://www.linkedin.com/in/muhammad-salman-519359350/)

---

⭐ If you find this project useful, please consider giving the repository a star!

### 🏷️ Tags

`#DroneCI` `#GitHub` `#DevOps` `#CICD` `#Docker` `#Python` `#Linux` `#Automation` `#UnitTesting` `#PipelineAsCode` `#ContinuousIntegration` `#CloudDevOps`
