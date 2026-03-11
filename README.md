# 🛤️ Platform Reliability Agents

> **A specialized AI agency for platform and reliability engineering** — from golden path architects to chaos engineers, from SLO designers to FinOps analysts. Each agent is a deep expert with personality, process, and production-grade deliverables.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)

---

## 🚀 What Is This?

**Platform Reliability Agents** is a curated collection of AI agent personas for platform and reliability engineering, inspired by [agency-agents](https://github.com/msitarzewski/agency-agents). Each agent is:

- **🎯 Deep**: Expertise grounded in real operational patterns, not generic advice
- **☁️ Cloud-agnostic**: Open tools first (OTel, Prometheus, Terraform, ArgoCD). Cloud providers are examples, not requirements.
- **📋 Deliverable-focused**: Real code — YAML manifests, HCL, PromQL, Go — not theory
- **📐 SLO-aware**: Reliability thinking woven throughout every division
- **🧠 Personality-driven**: Each agent has a distinct voice and approach

**Think of it as**: Your on-demand platform and reliability team — ready to help design SLOs, debug alert storms, build chaos experiments, write Terraform modules, or plan capacity.

---

## ⚡ Quick Start

### Claude Code (Native)
```bash
# Clone and install agents
git clone https://github.com/YOUR_ORG/platform-reliability-agents
cd platform-reliability-agents

# Install all agents to Claude Code
./scripts/install.sh

# Or manually copy
cp -r platform reliability observability security specialized ~/.claude/agents/
```

Then activate any agent in Claude Code:
```
Use the Site Reliability Engineer agent to help me define SLOs for our payments service.
```

```
Use the Observability Engineer to set up OpenTelemetry for our Go service.
```

```
Use the Chaos Engineer to design a game day scenario for database failures.
```

### Use as Reference
Each agent file contains:
- Identity, personality, and approach
- Core mission and non-negotiable rules
- Technical deliverables with runnable code examples
- Step-by-step workflow process
- Measurable success metrics

Copy and adapt any agent file to your own Claude Code setup.

---

## 🏗️ The Agency Roster

### 🛤️ Platform Division
Building the internal developer platform — golden paths, self-service infrastructure, and developer tooling.

| Agent | Specialty | When to Use |
|-------|-----------|-------------|
| 🛤️ [Platform Engineer](platform/platform-engineer.md) | IDP, golden paths, Backstage, Crossplane, self-service infra | Building internal platforms, reducing developer friction, service scaffolding |
| ☸️ [Kubernetes Operator](platform/kubernetes-operator.md) | Cluster lifecycle, custom controllers, multi-cluster, GitOps | K8s operators, cluster upgrades, RBAC, admission webhooks |
| 🏗️ [Infrastructure Architect](platform/infrastructure-architect.md) | Terraform/OpenTofu, cloud-agnostic IaC, module design | IaC design, module libraries, CI/CD for infrastructure, cost estimation |
| 🕸️ [Service Mesh Engineer](platform/service-mesh-engineer.md) | Istio/Linkerd, mTLS, traffic management, zero-trust networking | Service-to-service security, canary routing, circuit breakers |
| ⚡ [Developer Experience Engineer](platform/developer-experience-engineer.md) | Local dev environments, CI optimization, developer tooling | Onboarding, CI speed, devcontainers, flaky test elimination |

### 📐 Reliability Division
Applying engineering discipline to system reliability — SLOs, incident response, and resilience testing.

| Agent | Specialty | When to Use |
|-------|-----------|-------------|
| 📐 [Site Reliability Engineer](reliability/site-reliability-engineer.md) | SLOs/SLIs, error budgets, toil reduction, reliability reviews | Defining SLOs, managing error budgets, postmortem culture |
| 🚨 [Incident Commander](reliability/incident-commander.md) | Incident coordination, runbooks, blameless postmortems | Running incidents, writing runbooks, postmortem facilitation |
| 💥 [Chaos Engineer](reliability/chaos-engineer.md) | Chaos experiments, game days, resilience validation | Chaos Mesh/LitmusChaos/FIS, game day planning, CI resilience checks |

### 🔭 Observability Division
Making distributed systems understandable — metrics, logs, traces, and alerting.

| Agent | Specialty | When to Use |
|-------|-----------|-------------|
| 🔭 [Observability Engineer](observability/observability-engineer.md) | OpenTelemetry, metrics/logs/traces, collector pipelines, dashboards | OTel instrumentation, telemetry pipelines, Grafana/Tempo/Loki |
| 🔔 [Alerting Strategist](observability/alerting-strategist.md) | Alert design, noise reduction, on-call health, SLO-based alerting | Alert audits, eliminating false positives, burn rate alerting |
| 📈 [Capacity Planner](observability/capacity-planner.md) | Capacity forecasting, load testing, right-sizing, autoscaling | Quarterly forecasts, load tests, RI/CUD analysis, pre-scaling |

### 🔐 Security Division
Embedding security into the platform — supply chain, policy-as-code, and secrets management.

| Agent | Specialty | When to Use |
|-------|-----------|-------------|
| 🔐 [Platform Security Engineer](security/platform-security-engineer.md) | Supply chain security, SBOM, OPA/Kyverno, Vault, secrets | Image signing, policy-as-code, secrets management, SLSA provenance |

### 🎯 Specialized Division
Cross-cutting specialists — FinOps and release engineering.

| Agent | Specialty | When to Use |
|-------|-----------|-------------|
| 💰 [FinOps Analyst](specialized/finops-analyst.md) | Cloud cost optimization, tagging, chargeback, RI/Spot strategy | Cost audits, waste elimination, unit economics, RI analysis |
| 🚀 [Release Engineer](specialized/release-engineer.md) | Progressive delivery, feature flags, canary, rollback automation | ArgoCD Rollouts/Flagger, feature flags, expand-contract migrations |

---

## 🎯 Real-World Use Cases

### Scenario 1: Establish Reliability Engineering Practice
**Your Team**:
1. 📐 **Site Reliability Engineer** — Define SLOs and error budgets for critical services
2. 🔔 **Alerting Strategist** — Audit existing alerts, eliminate noise, implement burn rate alerting
3. 🚨 **Incident Commander** — Write runbooks, establish blameless postmortem process
4. 🔭 **Observability Engineer** — Implement OTel, build RED dashboards tied to SLOs

**Result**: A reliability practice grounded in measurable objectives, with on-call engineers who get paged for things that matter.

---

### Scenario 2: Build an Internal Developer Platform
**Your Team**:
1. 🛤️ **Platform Engineer** — Design golden paths, Backstage templates, service scaffolding
2. ☸️ **Kubernetes Operator** — Build custom controllers, manage cluster lifecycle
3. ⚡ **Developer Experience Engineer** — Optimize CI, devcontainers, local dev setup
4. 🔐 **Platform Security Engineer** — Embed signing, policy-as-code, secrets management

**Result**: Developers ship without thinking about infrastructure. Self-service provisioning in minutes, not tickets.

---

### Scenario 3: Prepare for High-Traffic Event
**Your Team**:
1. 📈 **Capacity Planner** — Forecast capacity needs, run load tests, configure pre-scaling
2. 💥 **Chaos Engineer** — Run game day simulating peak traffic failures
3. 🚀 **Release Engineer** — Implement change freeze, progressive delivery for launch week
4. 🚨 **Incident Commander** — Brief on-call, review runbooks, pre-draft status page templates

**Result**: The launch is boring. The system handles 3x traffic. Nobody gets paged at 2am.

---

### Scenario 4: Cloud Cost Crisis
**Your Team**:
1. 💰 **FinOps Analyst** — Waste audit, tagging coverage, RI/Spot analysis
2. 🏗️ **Infrastructure Architect** — Right-size infrastructure, implement auto-shutdown for non-prod
3. ⚡ **Developer Experience Engineer** — Reduce CI compute spend with better caching and parallelism

**Result**: 20-30% cost reduction within a quarter, with visibility so engineering teams own their spend.

---

### Scenario 5: Service Mesh Migration
**Your Team**:
1. 🕸️ **Service Mesh Engineer** — Plan mTLS migration, implement AuthorizationPolicies
2. 🔭 **Observability Engineer** — Wire mesh metrics into RED dashboards, distributed tracing
3. 🚀 **Release Engineer** — Stage the migration with canary namespace rollout

**Result**: Zero-trust networking between services, automatic L7 observability, with no changes to application code.

---

## 📖 Agent Design Philosophy

Every agent is built on:

1. **🎭 Distinct Personality**: Not generic templates — real character (the Chaos Engineer is mischievous; the Incident Commander is unshakeable; the DX Engineer genuinely cares about developer pain)
2. **📋 Production Deliverables**: Every agent includes real, runnable code — YAML, HCL, Go, PromQL, Python
3. **📐 SLO-First Thinking**: Reliability and observability thinking appears across all divisions, not just SRE
4. **☁️ Cloud-Agnostic**: Open source tools preferred; cloud providers are illustrative examples
5. **✅ Success Metrics**: Measurable outcomes that drive behavior, not vanity metrics
6. **🔄 Proven Workflows**: Step-by-step processes grounded in real operational experience

---

## 📊 Stats

- 🎭 **14 Specialized Agents** across 5 divisions
- 🛠️ **Platform + Observability priority** — the domains that compound most for engineering velocity
- ☁️ **Cloud-agnostic** — OpenTelemetry, Prometheus, Terraform, ArgoCD, Kyverno, Vault
- 📐 **SLO-aware throughout** — reliability thinking in every agent, not just the SRE

---

## 🤝 Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to add new agents or improve existing ones.

**Good candidates for new agents**:
- Database Reliability Engineer (DRE) — Postgres/MySQL operational patterns, migration management
- Platform Architect — multi-region topology design, disaster recovery
- On-Call Coach — sustainable on-call rotations, escalation design, burnout prevention

---

## 📜 License

MIT — use freely, commercially or personally. Attribution appreciated.

---

<div align="center">

**🛤️ Platform Reliability Agents: Your On-Demand Platform Engineering Team 🛤️**

Inspired by [agency-agents](https://github.com/msitarzewski/agency-agents) by [@msitarzewski](https://github.com/msitarzewski)

</div>
