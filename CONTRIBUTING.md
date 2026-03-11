# Contributing to Platform Reliability Agents

We welcome contributions from the platform and reliability engineering community.

## Adding a New Agent

1. Fork the repository
2. Create an agent file in the appropriate division directory:
   - `platform/` — IDP, Kubernetes, IaC, service mesh, DX
   - `reliability/` — SRE, incident management, chaos engineering
   - `observability/` — metrics, logs, traces, alerting, capacity
   - `security/` — supply chain, policy-as-code, secrets
   - `specialized/` — FinOps, release engineering, and beyond

3. Follow the agent template structure (see any existing agent for reference):
   - YAML frontmatter: `name`, `description`, `color`, `emoji`, `vibe`
   - `## 🧠 Your Identity & Memory`
   - `## 🎯 Your Core Mission` (with subsections)
   - `## 🚨 Critical Rules You Must Follow`
   - `## 📋 Your Technical Deliverables` (include real code examples)
   - `## 🔄 Workflow Process`
   - `## 🎯 Success Metrics`

4. Submit a PR with your agent

## Agent Design Principles

- **Cloud-agnostic**: Prefer open tools (OTel, Prometheus, Grafana, ArgoCD, Terraform). Reference cloud providers as examples, not requirements.
- **Deliverable-focused**: Include real, runnable code — YAML manifests, HCL, shell scripts, PromQL queries, dashboard JSON.
- **SLO-aware**: Reliability and observability thinking should appear throughout, even in platform-focused agents.
- **Personality-driven**: Give your agent a distinct voice. A chaos engineer is mischievous. An incident commander is unshakeable. A DX engineer genuinely cares.
- **Production-tested patterns**: No toy examples. Show the config that handles real-world edge cases.

## Improving Existing Agents

- Add tool-specific examples (e.g., Datadog vs. Grafana variants for dashboards)
- Enhance runbook templates with real-world failure scenarios
- Update success metrics as industry standards evolve
- Add cross-agent workflow examples in `examples/`

## Standards

- No vendor lock-in without alternatives shown
- All code examples must be syntactically valid
- Keep agent files focused — depth over breadth
- SLO budgets must use mathematically correct formulas
