# SecOps Pre-Flight Gatekeeper Pipeline

An automated CI/CD and security orchestration pipeline designed to safeguard production infrastructure against accidental human error and credential exposures.

## 🚀 The Business Problem Solved
Engineers frequently compromise environments by accidentally committing active API keys, token hashes, or cloud access passwords into version control. This project introduces a **Zero-Trust automated gatekeeper pipeline** that intercepts pushes, checks code layers, and blocks downstream compilation/deployment metrics if an exposure hazard is verified.

## 🛠️ The DevOps Stack
* **CI/CD Control Engine:** Jenkins Pipelines (Infrastructure-as-Code execution model)
* **Static Security Verification:** Gitleaks CLI engine
* **Build Architecture:** Apache Maven (Java Web Application compilation)
* **Container Lifecycle Host:** Apache Tomcat
* **Core Foundation:** Enterprise Linux Environments

## 📊 Behavioral Verification Trail
1. **The Blocked Pipeline Simulation:** An artificial cloud token access key was added directly into a source file and committed. The `Security Pre-Flight Scan` successfully trapped the sequence, returned an operational halt code, and terminated processing before Maven compiled the binary or exposed Tomcat.
2. **The Secure Build Flow:** Shifting environment configurations dynamically to runtime environment lookups (`System.getenv`) allowed the pipeline to pass smoothly across all stages and drop target artifacts safely into Tomcat.