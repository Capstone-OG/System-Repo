# System Architecture Acceptance Report: Continuous Deployment Infrastructure

## 1. Executive Summary
This report formalizes the architectural acceptance of the automated Continuous Deployment (CD) pipeline implemented for the V-Eval ecosystem on the production Ubuntu Docker server hosting `veval.io.vn` and `api.veval.io.vn`.

The core objective was to eliminate manual deployment overhead while ensuring that updates to any of the 6 independent microservices or the system orchestration repo are deployed deterministically with zero downtime and strict resource protection.

---

## 2. Architectural Design & Strategy

### 2.1 Organization-Wide Self-Hosted Runner
Rather than configuring individual deployment agents or opening inbound SSH attack vectors, an outbound-only GitHub Actions Self-Hosted Runner was deployed at the `Capstone-OG` organization level.

```mermaid
sequenceDiagram
    participant Dev as "Developer"
    participant GH as "GitHub (Capstone-OG)"
    participant Runner as "Self-Hosted Runner (veval-prod)"
    participant Script as "deploy_service.sh"
    participant Docker as "Docker Engine"

    Dev->>GH: Merge Pull Request into main
    GH->>GH: Execute ci-verify on Cloud Runner
    GH->>Runner: Dispatch deploy job via persistent outbound HTTPS
    Runner->>Script: Execute deploy_service.sh with target argument
    Script->>Script: Acquire lock (/tmp/veval-deploy.lock)
    Script->>Docker: docker compose up -d --build --no-deps <service>
    Docker-->>Script: Service recreated and healthy
    Script->>Docker: docker image prune -f
    Script-->>Runner: Release lock and report exit code 0
    Runner-->>GH: Report deployment success
```

### 2.2 Fault Tolerance and Concurrency Guard
- **Concurrency Control**: Concurrency conflicts from simultaneous PR merges across multiple repositories are resolved via `flock /tmp/veval-deploy.lock`, serializing deployments safely.
- **Selective Rebuild (`--no-deps`)**: The Cloudflare Tunnel (`veval-tunnel`) maintains persistent WebSocket tunnels to Cloudflare Edge. By isolating container rebuilds with `--no-deps`, the tunnel connection remains uninterrupted, guaranteeing uninterrupted domain routing.
- **Persistent Process Management**: The runner operates under `systemd --user` with Linux system linger enabled (`Linger=yes`), guaranteeing continuous service availability across system reboots without requiring elevated root privileges during runtime.

---

## 3. Verification & Acceptance Results

| Criterion | Target Requirement | Measured Result | Status |
| --- | --- | --- | --- |
| **Inbound Security** | No public SSH port exposure | Runner uses outbound HTTPS exclusively | **Passed** |
| **Routing Uptime** | `veval-tunnel` must not restart on service redeploy | Tunnel uptime persisted uninterrupted (22+ hours) | **Passed** |
| **Build Integrity** | Web client serves newly built assets | Static volume bind-mount eliminated from Docker Compose | **Passed** |
| **Secret Management** | Database credentials abstracted | `DATABASE_URL` extracted to host-level `.env` | **Passed** |
| **Rebuild Latency** | Service deployment under 60 seconds | `web-client` full build and restart completed in ~26s | **Passed** |
| **Resource Hygiene** | Prevention of dangling image buildup | Automated post-deployment image pruning verified | **Passed** |

---

## 4. Conclusion
The Continuous Deployment system meets all architectural specifications, operational criteria, and security requirements.



## [03/12/2026] End-to-End 3-Part Teacher Textbook Revision Studio Acceptance
- Aligned [SQL.sql](./docs/SQL/SQL.sql), live Supabase `v_eval_content."TextbookRevisionDrafts"`, `V-Eval-Content_Service`, and `V-Eval-Web_Client` so Teachers/Lecturers can propose edits to Theory, Examples/Methods, and Exercises/Questions using the full visual Studio editor while keeping official textbook content isolated until Academic Director approval.

## [09/12/2026] End-to-End Per-Item IRT Discrimination (`item_discrimination_a`) Architecture Acceptance (Phase 1–4)
- **Unified Psychometric Scale**: Standardized on Baker's Logistic metric with 4 AI/UI anchor tiers (`0.65` LOW / `1.20` STANDARD / `1.55` HIGH / `1.85` VERY_HIGH) and manual director overrides bounded in `[0.35, 2.50]` (preserving `< 5s` rapid-guess discount to `a = 0.1` in `diagnostic_engine.py`), removing the prior `1.7` vs `1.0` metric mismatch between Practice ZPD and Python MAP estimation.
- **Cross-Service Verification**: Content (`54/54`), AI Engine .NET (`76/76`), AI Engine Python (`52/52`), Practice (`108/108`), and Web Client (`236/236` + `vite build` `1.93s`) all passed after final edits.

## [10/12/2026] Diagnostic UI Percentage Consistency (`DiagnosticSkillProfile` vs `DiagnosticSkillOverviewCard`)
- **UI-Only Alignment**: Updated `V-Eval-Web_Client` (`resolveProfileSkillMetrics` & `resolveProfileGroupAveragePct` in `diagnosticDisplay.js` + `DiagnosticSkillProfile.jsx`) so measured skills report empirical `accuracyPercentage` (`0%` / `100%`) and section summaries compute `correctCount / totalQuestions` (`18/24 = 75%`), matching `Tổng quan` while preserving Backend BKT `[0.05, 0.98]` clamping for adaptive routing.
- **Verification**: `node --test` **241/241** (`0` failed, `0` skipped), targeted `npx oxlint --quiet` **0 errors**, `npm run build` (`vite build`) **3.12s**.
