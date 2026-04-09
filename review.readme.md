# Pipilo Architecture Review Guide

Use this checklist when reviewing changes to Pipilo.

## Review priorities
Classify findings as:
- **Critical** — must be fixed now
- **Important** — should be fixed soon
- **Nice to have** — improvement, not urgent

## 1. PoC and state management
- [ ] Local Terraform state is acceptable for this PoC
- [ ] The architecture can migrate to remote state later without major redesign
- [ ] No current dependency requires remote state to function
- [ ] State files are not exposed or shared unsafely

## 2. Secrets and sensitive data
- [ ] No secrets, tokens, keys, or credentials are committed to source control
- [ ] Sensitive values are only supplied through approved environment-specific inputs or secure secret storage
- [ ] Generated environment files are handled safely
- [ ] Helper scripts do not print or persist sensitive values unnecessarily
- [ ] Any `.env`-style files are reviewed for leakage risk

## 3. Tagging
- [ ] Every AWS resource includes the `pipilo` tag
- [ ] Tagging is applied consistently across modules and environments
- [ ] Tag propagation is verified for nested or shared resources
- [ ] Optional tags such as `Environment`, `Service`, or `Owner` are applied consistently if used

## 4. Observability
- [ ] Logs are enabled for key workloads and infrastructure
- [ ] Metrics are available for health, capacity, and failures
- [ ] Alerts exist for actionable failure conditions
- [ ] Alert thresholds are meaningful and not overly noisy
- [ ] Dashboards exist for key system health indicators
- [ ] Log retention is explicitly defined and cost-aware

## 5. Disaster Recovery
- [ ] DR purpose is documented
- [ ] RTO is documented
- [ ] RPO is documented
- [ ] Route 53 failover behavior is documented
- [ ] Primary-to-DR failover flow is clear
- [ ] DR testing process is documented
- [ ] Periodic DR validation is scheduled or described
- [ ] Success criteria for DR tests are defined

## 6. Cost optimization
- [ ] Resources are right-sized for the environment
- [ ] Dev and DR environments are intentionally smaller where appropriate
- [ ] Always-on resources are justified
- [ ] Logging retention is controlled
- [ ] Idle or redundant resources are avoided
- [ ] Managed services are preferred when they reduce ops burden and cost

## 7. Landing zone and future readiness
- [ ] Landing zone is treated as future scope, not current blocking work
- [ ] Current choices do not make future landing-zone adoption harder
- [ ] The repo structure remains understandable and modular
- [ ] Governance improvements can be introduced later without major rework

## 8. General architecture quality
- [ ] Security is considered in every change
- [ ] Reliability is considered in every change
- [ ] Operational clarity is maintained
- [ ] Performance characteristics are understood
- [ ] Tradeoffs are documented when decisions are non-obvious
- [ ] Recommendations are realistic for the current stage of the project

## Good review questions
- Would this be acceptable for a PoC?
- Will this be painful to migrate later?
- Does this introduce a secret-handling risk?
- Are resources tagged consistently?
- Can we observe and recover from failure?
- Is DR documented clearly enough to execute?
- Are we spending more than necessary?

## Review output format
When giving feedback, use this structure:

### Critical
- ...

### Important
- ...

### Nice to have
- ...

### Notes
- ...