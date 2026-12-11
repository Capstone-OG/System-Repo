# V-Eval — AI-Powered Adaptive Learning & V-ACT Exam Preparation Platform

> **V-Eval** is an adaptive assessment and personalized learning ecosystem engineered for the Vietnam National University Ho Chi Minh City Competency Assessment Exam (**V-ACT 2026**). Designed on a distributed microservices architecture using **.NET 9 Clean Architecture**, **YARP API Gateway**, **gRPC HTTP/2**, **Database-per-Service PostgreSQL (`pgvector`)**, **Python FastAPI GraphRAG**, **React 19**, and **Expo React Native**.

---

## Business Domain & Core Workflows

V-Eval addresses the structural limitations of traditional V-ACT test preparation—untargeted drilling, lack of skill-level diagnostics, and homogeneous classroom instruction—through **6 integrated business flows**:

1. **Diagnostic Assessment & Psychometric Profiling**:
   - Students take a calibrated 30-question diagnostic exam covering all V-ACT domains (*Mathematics & Quantitative Logic*, *Language Usage*, *Natural Sciences*, *Social Sciences*).
   - Responses are evaluated via **Item Response Theory (IRT 2PL)** to estimate latent ability ($\theta$) and map initial skill mastery across the curriculum.
2. **Personalized DAG Roadmap Planning & Governance**:
   - Diagnosed skill gaps are projected onto the national high school curriculum **Directed Acyclic Graph (DAG)** (`962` textbook leaf skills with prerequisite edges).
   - The planner unlocks foundational entry chapters, prioritizes weak skills plus adjacent prerequisite/successor nodes, and routes roadmaps through a **Teacher / Branch Manager approval workflow**.
3. **4-Phase P-L-A-R Adaptive Practice & Score Prescription**:
   - Every roadmap node is studied through **P-L-A-R**: *Preview (diagnostic warm-up) → Learn (textbook theory, worked examples, common traps) → Adaptive Practice (ZPD-calibrated items with live BKT updates) → Reflect (metacognitive summary)*.
   - A **0/1 Knapsack Score Prescription** engine selects high-ROI remediation topics within a student's available study hours and promotes them directly into priority P-L-A-R stages without duplicating roadmap nodes or re-triggering approval.
4. **Socratic AI Tutoring & Knowledge Graph Grounding**:
   - Students receive real-time, step-by-step **Socratic guidance** streamed via SSE, grounded in ingested textbook chunks and prerequisite graphs (`GraphRAG`) without spoiling final answers.
5. **Classroom Differentiation & Analytics**:
   - Teachers and Branch Managers monitor class-wide competency via **Class Skill Heatmaps**, pre-aggregated **Heatmap Summaries**, **K-Means Micro-Clustering** (grouping 3–5 students with shared weaknesses), and automated **Early Warnings**.
   - Parents track progress, exam history, alerts, and tuition records via dedicated web and mobile companion views.
6. **Mistake Notebook & Spaced Repetition (SM-2)**:
   - Incorrect answers across exams and practice sessions are automatically captured into a personal Mistake Notebook scheduled with the **SuperMemo-2 (SM-2)** spaced repetition algorithm.

---

## System Architecture

```mermaid
flowchart TB
    subgraph Clients ["Client Layer"]
        WebClient["V-Eval Web Client<br/>React 19 SPA · JSXGraph · KaTeX · MathLive"]
        MobileClient["V-Eval Mobile<br/>Expo React Native · Student & Parent Companion"]
    end

    subgraph Edge ["API Gateway & Edge Security"]
        Gateway["V-Eval API Gateway<br/>Microsoft YARP · JWT Validation · Anti-Header Spoofing"]
    end

    subgraph DomainServices ["Core Microservices (.NET 9 Clean Architecture)"]
        IdentitySvc["Identity Service<br/>Auth · RBAC · Branches · Classes · Billing"]
        ContentSvc["Content Service<br/>Curriculum DAG · Exam Bank · Questions · Materials"]
        PracticeSvc["Practice Service<br/>IRT 2PL · BKT · Roadmap · P-L-A-R · Knapsack · Heatmaps"]
    end

    subgraph AiSubsystem ["Dual AI Subsystem"]
        AiCore["AI Engine Core (.NET 9)<br/>Multimodal Vision OCR · Hybrid PDFium/SkiaSharp"]
        AiRag["AI RAG Service (Python FastAPI)<br/>GraphRAG · pgvector · Socratic Tutor (SSE)"]
    end

    subgraph DataLayer ["Persistence & External Providers"]
        DbIdentity[("DB1: Identity<br/>PostgreSQL")]
        DbContent[("DB2: Content<br/>PostgreSQL + Object Storage")]
        DbPractice[("DB3: Practice<br/>PostgreSQL")]
        DbAi[("DB4: AI Knowledge<br/>PostgreSQL + pgvector")]
        CloudAI["Google Gemini API / OpenAI Fallback<br/>Google OAuth 2.0 · Brevo SMTP · PayOS"]
    end

    WebClient -->|"REST / SSE"| Gateway
    MobileClient -->|"REST"| Gateway

    Gateway --> IdentitySvc
    Gateway --> ContentSvc
    Gateway --> PracticeSvc
    Gateway --> AiCore
    Gateway --> AiRag

    PracticeSvc ==>|"gRPC HTTP/2"| ContentSvc
    PracticeSvc ==>|"gRPC HTTP/2"| IdentitySvc
    PracticeSvc -->|"HTTP / SSE"| AiRag

    IdentitySvc --> DbIdentity
    ContentSvc --> DbContent
    PracticeSvc --> DbPractice
    AiCore --> DbAi
    AiRag --> DbAi

    AiCore --> CloudAI
    AiRag --> CloudAI
    IdentitySvc --> CloudAI
```

### Architectural Principles

- **Database-per-Service Isolation**: Four independent PostgreSQL databases (`Identity`, `Content`, `Practice`, `AI`) eliminate cross-schema coupling; cross-service references use immutable UUIDs resolved over gRPC.
- **Clean Architecture & CQRS**: All .NET 9 microservices separate `Domain`, `Application`, `Infrastructure`, and `API` layers with `MediatR` command/query pipelines, `FluentValidation`, and Result patterns.
- **Synchronous Binary Contracts (gRPC)**: High-frequency internal reads (skill trees, prerequisite edges, answer keys, student/class rosters) run over HTTP/2 Protocol Buffers (`grpc/content.proto`, `grpc/identity.proto`).
- **Dual-Runtime AI Separation**: CPU/native-library heavy PDF parsing & image cropping stay in `.NET 9` (`PDFium` + `SkiaSharp`), while vector retrieval, Knowledge Graph traversal, and LLM streaming run in `Python FastAPI`.

---

## Technical Stack & Algorithms

| Layer | Technologies & Algorithms |
| --- | --- |
| **Backend Services** | ASP.NET Core .NET 9, EF Core 9 (`Npgsql`), MediatR, FluentValidation, gRPC HTTP/2 |
| **Edge & Routing** | Microsoft YARP Reverse Proxy, JWT Bearer Auth, `X-Correlation-ID` distributed tracing |
| **Psychometrics & Optimization** | IRT 2PL (MAP/Newton-Raphson $\theta$ estimation), Bayesian Knowledge Tracing (BKT), 0/1 Knapsack, SuperMemo-2 (SM-2), K-Means Micro-Clustering |
| **AI & Knowledge Retrieval** | Google Gemini API (multi-key rotation), OpenAI fallback, FastAPI, `pgvector` (3072-dim HNSW), GraphRAG, `UglyToad.PdfPig`, `PDFtoImage` (PDFium), `SkiaSharp` |
| **Web Client** | React 19, Vite 8, Tailwind CSS v4, MUI v9, Framer Motion, Recharts, JSXGraph (2D/3D geometry), KaTeX, MathLive |
| **Mobile Client** | React Native, Expo SDK 58, Expo Router, `expo-secure-store` |
| **Data & DevOps** | Supabase PostgreSQL 15+, Supabase Object Storage, Docker Compose, Cloudflare Tunnel |

---

## Repository Structure

```text
CapStone/
├── All Services/
│   ├── V-Eval-Gateway/           # YARP Reverse Proxy & Edge Security
│   ├── V-Eval-Identity_Service/  # Auth, RBAC, Organization & Billing
│   ├── V-Eval-Content_Service/   # Curriculum DAG, Exams & Question Bank
│   ├── V-Eval-Practice_Service/  # Adaptive Learning, Psychometrics & Analytics
│   ├── V-Eval-Ai_Engine/         # .NET 9 Vision OCR & Python FastAPI GraphRAG
│   ├── V-Eval-Web_Client/        # Multi-Role React 19 Web SPA
│   └── V-Eval-Mobile/            # Expo React Native Companion App
├── Configs/                      # Environment configuration templates
├── Scripts/                      # Automation scripts (Docker, local dev, setup)
├── docs/SQL/                     # Canonical SQL DDL (db_1..4.sql, SQL.sql) & ERD (.drawio)
├── grpc/                         # Shared Protocol Buffer (.proto) definitions
└── docker-compose.yml            # Container orchestration
```

---

## Service Index

- [V-Eval-Gateway](./All%20Services/V-Eval-Gateway/README.md) — Edge routing, JWT validation, anti-header spoofing, SSE passthrough.
- [V-Eval-Identity_Service](./All%20Services/V-Eval-Identity_Service/README.md) — Authentication, 5-role RBAC, branches/classes, parent–student linking, PayOS billing.
- [V-Eval-Content_Service](./All%20Services/V-Eval-Content_Service/README.md) — National textbook DAG (`962` skills), exam/question bank, IRT metadata, media storage.
- [V-Eval-Practice_Service](./All%20Services/V-Eval-Practice_Service/README.md) — Exam engine, IRT 2PL, BKT, DAG roadmap, P-L-A-R, 0/1 Knapsack, SM-2, class heatmaps.
- [V-Eval-Ai_Engine](./All%20Services/V-Eval-Ai_Engine/README.md) — Verbatim PDF OCR, hybrid PDFium/SkiaSharp extraction, GraphRAG Socratic AI Tutor.
- [V-Eval-Web_Client](./All%20Services/V-Eval-Web_Client/README.md) — Full student, teacher, branch manager, parent, and admin SPA.
- [V-Eval-Mobile](./All%20Services/V-Eval-Mobile/README.md) — Student and parent companion app for daily tracking and alerts.
