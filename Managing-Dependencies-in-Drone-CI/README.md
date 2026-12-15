# 🚀 Drone CI Pipeline Dependency Analyzer | Python & CI/CD Automation

![Drone CI](https://img.shields.io/badge/Drone_CI-Pipeline_Automation-blue?style=for-the-badge&logo=drone)
![Python](https://img.shields.io/badge/Python-Dependency_Analyzer-3776AB?style=for-the-badge&logo=python)
![Docker](https://img.shields.io/badge/Docker-Containerization-2496ED?style=for-the-badge&logo=docker)
![YAML](https://img.shields.io/badge/YAML-Pipeline_Configuration-CB171E?style=for-the-badge&logo=yaml)
![DevOps](https://img.shields.io/badge/DevOps-CI%2FCD-orange?style=for-the-badge)
![Automation](https://img.shields.io/badge/Automation-Enabled-success?style=for-the-badge)

## 📌 Project Overview

This project demonstrates how to design, analyze, and validate dependency relationships in Drone CI pipelines using Python.

The lab focuses on realistic CI/CD workflows where setup, build, testing, and deployment stages depend on one another.

A custom Python dependency analyzer was developed to parse Drone pipeline configurations, identify dependency relationships, detect circular dependencies, and calculate safe parallel execution schedules.

By combining Drone CI pipeline configuration with graph theory algorithms, this project demonstrates how to troubleshoot pipeline ordering issues and identify execution problems before they affect real CI/CD deployments.

## 🎯 Lab Objectives

- ⚙️ Build a structured Drone CI pipeline.
- 🔗 Configure pipeline dependencies using `depends_on`.
- 🔄 Implement sequential and parallel pipeline execution.
- 🐍 Develop a Python-based dependency analyzer.
- 📊 Parse Drone CI YAML configuration files.
- 🔍 Generate dependency summaries.
- 🔄 Detect circular dependencies using Depth-First Search (DFS).
- 📈 Calculate parallel execution schedules using Kahn's algorithm.
- 🧪 Validate correct and incorrect pipeline configurations.
- 🛠️ Identify dependency-related pipeline execution problems.

## 🏗️ Technology Stack

| Technology | Purpose |
|---|---|
| Drone CI | CI/CD pipeline automation |
| Python | Dependency analysis and automation |
| YAML | Pipeline configuration |
| Docker | Containerized execution |
| DFS Algorithm | Circular dependency detection |
| Kahn's Algorithm | Topological sorting and execution scheduling |
| Graph Theory | Dependency relationship analysis |

## 🔄 Pipeline Architecture

The lab models a realistic CI/CD pipeline with four major stages:

```text
             Drone CI Pipeline
                    |
                    v
              Setup Stage
                    |
                    v
              Build Stage
                    |
             +------+------+
             |             |
             v             v
         Test Stage    Additional
                       Parallel Task
             |             |
             +------+------+
                    |
                    v
             Deployment Stage
```

The `depends_on` configuration controls which pipeline steps must finish before another step can execute.

This allows independent tasks to run in parallel while maintaining the correct execution order for dependent tasks.

## 🧪 Key Lab Implementations

### ⚙️ 1. Drone CI Pipeline Configuration

Designed a structured CI/CD pipeline with realistic dependencies.

Key activities:

- Created setup, build, test, and deployment stages.
- Configured `depends_on` relationships.
- Implemented sequential execution.
- Identified opportunities for safe parallel execution.
- Organized pipeline steps according to their dependencies.

### 🔗 2. Dependency Relationship Analysis

Implemented dependency analysis to understand how pipeline steps interact.

The analyzer:

- Reads the Drone CI pipeline configuration.
- Extracts pipeline step names.
- Identifies dependency relationships.
- Displays a dependency summary.
- Determines which steps can execute independently.

### 🐍 3. Python Dependency Analyzer

Developed a custom Python tool to automatically inspect Drone CI pipeline dependencies.

Main capabilities:

- Parse Drone pipeline YAML files.
- Extract step names and dependencies.
- Display dependency relationships.
- Detect circular dependencies.
- Generate valid parallel execution schedules.
- Identify invalid dependency graphs.

### 🔍 4. Circular Dependency Detection Using DFS

Implemented the **Depth-First Search (DFS)** algorithm to identify circular dependencies.

A circular dependency occurs when pipeline steps depend on one another in a way that creates an execution loop.

For example:

```text
Step A → Step B
   ↑       |
   |       v
   +--- Step C
```

The DFS algorithm helps identify cycles that prevent a valid execution order.

### 📊 5. Parallel Execution Scheduling Using Kahn's Algorithm

Implemented Kahn's topological sorting algorithm to calculate a valid execution schedule.

The algorithm:

1. Calculates the in-degree of each pipeline step.
2. Identifies steps with zero dependencies.
3. Adds executable steps to the processing queue.
4. Processes completed dependencies.
5. Identifies newly available steps.
6. Groups independent steps into parallel execution levels.
7. Detects cycles when not all nodes can be processed.

Example execution schedule:

```text
Level 1: Setup

Level 2: Build

Level 3: Test-A + Test-B

Level 4: Deployment
```

This approach helps identify opportunities to improve pipeline execution efficiency.

## 🧠 Algorithms Implemented

| Algorithm | Function | Benefit |
|---|---|---|
| Depth-First Search (DFS) | Cycle detection | Identifies circular dependencies |
| Kahn's Algorithm | Topological sorting | Determines valid execution order |
| Graph Traversal | Dependency analysis | Explores pipeline relationships |
| In-Degree Calculation | Dependency tracking | Identifies executable steps |

## 🧪 Testing and Validation

The dependency analyzer was tested against two different pipeline configurations.

### ✅ Test 1: Valid Drone CI Pipeline

- Loaded a correctly configured pipeline.
- Parsed all pipeline steps.
- Generated the dependency summary.
- Verified dependency relationships.
- Calculated a valid parallel execution schedule.
- Confirmed that no circular dependencies existed.

### ❌ Test 2: Invalid Drone CI Pipeline

- Introduced deliberately broken dependency relationships.
- Created a circular dependency.
- Executed the Python analyzer.
- Verified that DFS detected the cycle.
- Confirmed that Kahn's algorithm could not process every pipeline step.
- Validated that the analyzer identified the pipeline as unrunnable.

## 📋 Verification Checklist

- [x] Drone CI pipeline created.
- [x] Setup stage configured.
- [x] Build stage configured.
- [x] Test stage configured.
- [x] Deployment stage configured.
- [x] `depends_on` relationships implemented.
- [x] Sequential execution validated.
- [x] Parallel execution relationships analyzed.
- [x] Python YAML dependency analyzer developed.
- [x] Dependency summary generated.
- [x] DFS circular dependency detection implemented.
- [x] Kahn's topological sorting implemented.
- [x] Valid pipeline tested successfully.
- [x] Invalid cyclic pipeline tested successfully.
- [x] Parallel execution schedule calculated.

## 💡 Skills Gained

Through this hands-on lab, I strengthened my practical knowledge of:

- 🔹 Drone CI pipeline development.
- 🔹 CI/CD workflow automation.
- 🔹 YAML configuration management.
- 🔹 Python scripting and automation.
- 🔹 Dependency graph analysis.
- 🔹 Depth-First Search (DFS).
- 🔹 Kahn's topological sorting algorithm.
- 🔹 Circular dependency detection.
- 🔹 Parallel execution optimization.
- 🔹 CI/CD pipeline troubleshooting.
- 🔹 Software build and deployment workflows.

## 🌟 Real-World Applications

These techniques are useful in production DevOps environments for:

- Diagnosing stuck CI/CD pipelines.
- Identifying circular pipeline dependencies.
- Optimizing pipeline execution time.
- Improving build and test parallelism.
- Validating complex CI/CD workflows.
- Preventing deployment ordering problems.
- Automating pipeline dependency verification.

## 🎓 Learning Outcome

This lab demonstrates how graph theory and Python automation can improve CI/CD pipeline reliability and efficiency.

By building a Drone CI pipeline and developing a custom dependency analyzer, I gained hands-on experience with dependency management, circular dependency detection, and parallel execution scheduling.

The combination of DFS and Kahn's topological sorting provides a practical approach to identifying invalid pipeline configurations and calculating safe execution sequences.

These skills are directly applicable to troubleshooting and optimizing real-world Drone CI deployments.

---

## 👨‍💻 Author

**Hafiz Muhammad Salman**

🚀 Cloud DevOps Engineer | Linux System Administrator

🔗 **GitHub:** https://github.com/msalman199

🔗 **LinkedIn:** https://www.linkedin.com/in/hafiz-muhammad-salman-519359350/

---

⭐ If you find this project useful, don't forget to star the repository!

**#DroneCI #Python #DevOps #CICD #Automation #Docker #PipelineOptimization #GraphTheory #DFS #KahnsAlgorithm**
