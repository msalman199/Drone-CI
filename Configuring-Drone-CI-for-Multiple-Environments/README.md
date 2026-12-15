# 🚀 Drone CI Multi-Environment Deployment & Automated Rollback

![Drone CI](https://img.shields.io/badge/Drone_CI-Automation-blue?style=for-the-badge&logo=drone)
![Docker](https://img.shields.io/badge/Docker-Containerization-2496ED?style=for-the-badge&logo=docker)
![Docker Compose](https://img.shields.io/badge/Docker_Compose-Multi--Environment-2496ED?style=for-the-badge&logo=docker)
![CI/CD](https://img.shields.io/badge/CI%2FCD-Deployment-success?style=for-the-badge)
![Rollback](https://img.shields.io/badge/Rollback-Automated-orange?style=for-the-badge)
![DevOps](https://img.shields.io/badge/DevOps-Self--Healing-red?style=for-the-badge)

## 📌 Project Overview

This project demonstrates how to build a multi-environment CI/CD deployment and automated rollback system using Drone CI, Docker, and Docker Compose.

The lab focuses on deploying applications across three separate environments:

- 🔧 Development (Dev)
- 🧪 Staging
- 🚀 Production

A major objective was to implement automated rollback functionality so that failed deployments could recover without requiring manual intervention.

Before every new deployment, the existing Docker image is automatically tagged as `<env>-previous`. This ensures that a valid previous image is available whenever a deployment fails.

The pipeline automatically triggers the rollback stage after a failure and restores the previous working version of the application.

## 🎯 Lab Objectives

- ⚙️ Install and configure Drone CI.
- 🐳 Deploy Drone CI using Docker Compose.
- 🔄 Build a multi-environment CI/CD pipeline.
- 🔧 Configure Dev, Staging, and Production environments.
- 📦 Manage Docker images and environment-specific tags.
- 🏷️ Implement automatic previous-image tagging.
- 🔐 Manage environment-specific deployment variables.
- 🚨 Configure failure-triggered rollback automation.
- ♻️ Restore previous application versions automatically.
- 🌐 Verify deployments using actual HTTP responses.
- 🛠️ Test deployment failures and recovery workflows.

## 🏗️ Technology Stack

| Technology | Purpose |
|---|---|
| Drone CI | CI/CD pipeline automation |
| Docker | Application containerization |
| Docker Compose | Service and environment management |
| Bash Scripting | Deployment and rollback automation |
| YAML | Drone pipeline configuration |
| HTTP | Application health verification |
| Linux | Deployment environment and administration |

## 🏛️ Architecture Overview

The lab implements a deployment architecture with three independent environments and a shared CI/CD automation workflow.

```text
                 Developer
                     |
                     v
                  Drone CI
                     |
                     v
             CI/CD Pipeline
                     |
          +----------+----------+
          |          |          |
          v          v          v
        DEV       STAGING   PRODUCTION
          |          |          |
          v          v          v
       Docker     Docker     Docker
       Container  Container  Container
          |          |          |
          v          v          v
       HTTP       HTTP       HTTP
       Testing    Testing    Testing
          |          |          |
          +----------+----------+
                     |
                     v
              Deployment Status
                     |
              +------+------+
              |             |
              v             v
           SUCCESS        FAILURE
              |             |
              v             v
           Complete      Rollback
          Deployment     Triggered
                            |
                            v
                     Previous Image
                         Restored
                            |
                            v
                     HTTP Verification
```

## 🧪 Key Lab Implementations

### ⚙️ 1. Drone CI Server Installation

Installed and configured a self-hosted Drone CI server using Docker Compose.

Key activities:

- Configured Docker and Docker Compose.
- Deployed the Drone CI server.
- Configured the required service settings.
- Verified Drone CI server availability.
- Prepared the environment for automated deployment pipelines.

### 🔧 2. Multi-Environment Deployment Pipeline

Designed a complete deployment pipeline supporting three environments.

**Development Environment**
- Configured application deployment for development.
- Managed development-specific environment variables.
- Verified application availability.

**Staging Environment**
- Implemented staging deployment automation.
- Managed staging-specific configuration.
- Validated application functionality before production.

**Production Environment**
- Configured production deployment.
- Managed production-specific deployment variables.
- Implemented automated recovery mechanisms.

### 🐳 3. Docker Image Version Management

Implemented automatic Docker image version management to support reliable deployments and recovery.

Before building a new image, the deployment scripts automatically preserve the outgoing image using an environment-specific tag.

**Image Tagging Convention:**

```text
dev-previous
staging-previous
production-previous
```

This approach ensures that each environment maintains its own previous working image.

### 🔄 4. Automated Deployment Process

Implemented deployment scripts to automate the application release workflow.

The deployment process includes:

1. Identify the target environment.
2. Preserve the currently deployed image.
3. Tag the outgoing image as `<env>-previous`.
4. Build the new application image.
5. Deploy the updated container.
6. Verify application availability.
7. Report deployment success or failure.

### 🚨 5. Automated Rollback Mechanism

Designed rollback scripts to restore the previous working Docker image whenever a deployment fails.

The rollback mechanism:

- Identifies the affected environment.
- Locates the `<env>-previous` image.
- Stops the failed application deployment.
- Restores the previous image.
- Restarts the application container.
- Verifies application recovery.

### ♻️ 6. Pipeline-Driven Rollback Automation

Integrated rollback functionality directly into the Drone CI pipeline.

The rollback stage uses failure-based execution conditions so that recovery can happen automatically when deployment steps fail.

This eliminates the need for manual rollback commands during the tested failure scenarios.

## 🔄 Deployment and Rollback Workflow

```text
       Start Deployment
              |
              v
      Identify Environment
              |
              v
       Tag Previous Image
              |
              v
        Build New Image
              |
              v
       Deploy New Version
              |
              v
        HTTP Verification
              |
        +-----+-----+
        |           |
        v           v
      SUCCESS     FAILURE
        |           |
        v           v
     Complete    Trigger Rollback
     Deployment       |
                      v
              Restore Previous Image
                      |
                      v
               Restart Container
                      |
                      v
               HTTP Verification
                      |
                      v
                Recovery Confirmed
```

## 🧪 Testing and Validation

The lab included real deployment failure and recovery scenarios across all three environments.

### ✅ Development Environment
- Deployed the application.
- Preserved the previous Docker image.
- Intentionally introduced a deployment failure.
- Triggered automated rollback.
- Verified application recovery through HTTP responses.

### ✅ Staging Environment
- Executed the staging deployment pipeline.
- Validated environment-specific configuration.
- Tested deployment failure handling.
- Restored the previous working image.
- Confirmed successful recovery.

### ✅ Production Environment
- Executed the production deployment workflow.
- Verified automatic image preservation.
- Simulated an unsuccessful deployment.
- Triggered the rollback stage.
- Confirmed application availability through HTTP testing.

## 📋 Verification Checklist

- [x] Docker installed and configured.
- [x] Docker Compose configured.
- [x] Drone CI server deployed.
- [x] Drone CI server availability verified.
- [x] Development environment configured.
- [x] Staging environment configured.
- [x] Production environment configured.
- [x] Multi-environment deployment pipeline created.
- [x] Environment-specific variables configured.
- [x] Previous Docker image tagging implemented.
- [x] Automated deployment scripts developed.
- [x] Automated rollback scripts implemented.
- [x] Failure-triggered rollback stage configured.
- [x] Deployment failures intentionally tested.
- [x] Previous application versions restored.
- [x] HTTP responses used to verify recovery.

## 💡 Skills Gained

Through this hands-on lab, I strengthened my practical knowledge of:

- 🔹 Drone CI administration.
- 🔹 Docker and Docker Compose.
- 🔹 Multi-environment CI/CD architecture.
- 🔹 Automated application deployment.
- 🔹 Environment variable management.
- 🔹 Docker image tagging and version management.
- 🔹 Bash scripting and automation.
- 🔹 Failure handling and recovery.
- 🔹 Automated rollback strategies.
- 🔹 HTTP-based application health verification.
- 🔹 Self-healing deployment workflows.
- 🔹 Production deployment reliability.

## 🌟 Real-World Applications

The techniques demonstrated in this lab are useful in production DevOps environments for:

- Automating application releases across multiple environments.
- Reducing deployment-related downtime.
- Maintaining previous working application versions.
- Recovering from unsuccessful deployments.
- Improving release management processes.
- Building reliable CI/CD pipelines.
- Implementing automated failure recovery.
- Supporting safer production deployments.

## 🔮 Future Improvements

Potential enhancements for this project include:

1. **Git Integration:** Connect Drone CI directly with GitHub or Gitea to trigger deployments automatically on code pushes.
2. **Automated Health Checks:** Introduce dedicated application health-check endpoints before marking deployments successful.
3. **Docker Registry Integration:** Store and manage versioned application images in a centralized container registry.
4. **Deployment Notifications:** Integrate Slack, email, or webhook notifications for deployment and rollback events.
5. **Blue-Green Deployment:** Introduce blue-green deployment strategies to reduce production downtime.
6. **Kubernetes Integration:** Extend the deployment and rollback workflow to Kubernetes environments.
7. **Deployment Auditing:** Maintain detailed logs of deployment versions, failures, and recovery operations.

## 🎓 Learning Outcome

This lab demonstrates how to build a reliable, multi-environment CI/CD deployment system with automated rollback capabilities.

By combining Drone CI, Docker Compose, environment-specific deployment scripts, and failure-triggered recovery stages, I gained practical experience in managing application releases across development, staging, and production environments.

The most important achievement was implementing automatic previous-image preservation before every deployment, ensuring that rollback scripts always have a valid recovery target.

This project provides a reusable foundation for building safer, more reliable, and self-healing CI/CD deployment workflows in real-world DevOps environments.

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**

🚀 Cloud DevOps Engineer | Linux System Administrator

🔗 **GitHub:** https://github.com/msalman199

🔗 **LinkedIn:** https://www.linkedin.com/in/hafiz-muhammad-salman-519359350/

---

⭐ If you find this project useful, don't forget to star the repository!

**#DroneCI #Docker #DockerCompose #DevOps #CICD #Automation #Rollback #Linux #DeploymentAutomation #SelfHealingSystems**
