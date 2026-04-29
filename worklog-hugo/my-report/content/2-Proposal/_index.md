---
title: "Proposal"
date: "2026-04-28"
weight: 2
chapter: false
pre: " <b> 2. </b> "
---

## Project Proposal: Lexi - AI-Powered English Speaking Platform

---

### Table of Contents
- [Executive Summary](#executive-summary)
- [Problem Statement & Solution](#problem-statement--solution)
- [Solution Architecture](#solution-architecture)
- [Implementation Strategy](#implementation-strategy)
- [Budget Estimation](#budget-estimation)
- [Risk Assessment](#risk-assessment)
- [Expected Results](#expected-results)

---

### Executive Summary

**Lexi** is a high-performance English-speaking practice platform designed to eliminate the "fear of speaking" through natural, real-time conversations with an AI tutor. Unlike traditional applications, Lexi-BE is built on a 100% **AWS Serverless** architecture, integrating **Generative AI** for **Turn-by-Turn Analysis**, long-term **AgentCore Memory**, and a **Spaced Repetition System (SRS)** for personalized vocabulary retention.

The platform provides a production-grade identity layer via **Amazon Cognito**, low-latency audio processing via **WebSocket API Gateway**, and intelligent learner profiling using **Amazon Bedrock**.

---

### Problem Statement & Solution

#### Current Problem
*   **Lack of Practice Partners:** Finding consistent human tutors is cost-prohibitive and time-constrained.
*   **Amnesic AI Tutors:** Current AI systems lack long-term memory, repeating the same corrections and failing to track progress.
*   **Input Fatigue:** Static learning materials fail to adapt to a learner's actual CEFR level (A1-C2).
*   **Vocabulary Decay:** New words are lost due to a lack of structured review mechanisms.

#### Proposed Solution
Lexi solves these challenges through four foundational pillars:
1.  **Immersive Interaction:** Real-time, full-duplex voice communication via **WebSockets**.
2.  **Formative Assessment:** Instant bilingual (English-Vietnamese) feedback for every turn, highlighting grammar and pronunciation errors.
3.  **Long-term Personalization:** Utilizing **Bedrock AgentCore Memory** to track learner patterns over a 365-day window.
4.  **Adaptive Growth:** An SRS-based flashcard system that ensures vocabulary is reviewed at the optimal time for retention.

---

### Solution Architecture

The architecture is designed as a modular, event-driven serverless system optimized for sub-second latency in the "Speech-to-AI-to-Speech" loop.

#### 1. Technical Stack Details

| Component | Technology | Detail |
| :--- | :--- | :--- |
| **Frontend** | **Next.js 15** | App Router, Tailwind CSS, Zustand for state management. |
| **Identity** | **Amazon Cognito** | User Pool with Google OAuth and Identity Pool for STS credentials. |
| **Compute** | **AWS Lambda** | Python 3.12 runtime orchestrating business logic and AI services. |
| **Real-time Comms** | **API Gateway** | REST for profile management; WebSocket for audio streaming. |
| **AI Engine** | **Amazon Bedrock** | Nova Micro for low-latency inference and AgentCore for memory. |
| **Voice Pipeline** | **Transcribe & Polly** | Real-time STT and Neural TTS for lifelike interaction. |
| **Persistence** | **DynamoDB & S3** | NoSQL for metadata and state; S3 for audio archiving. |

#### 2. AWS Workflow (Architecture Diagram Note)
> **[Architecture Diagram: Include a detailed diagram showing the interaction between the WebSocket API, Lambda Orchestrator, Bedrock AgentCore, and DynamoDB User Profiles.]**

1.  **Authentication:** Users sign in via **Cognito**, receiving a JWT. Pre Sign-Up Lambda links federated accounts.
2.  **Connection:** Frontend establishes a **WebSocket** connection. **Identity Pool** provides temporary credentials for **Transcribe**.
3.  **Real-time Processing:** Audio chunks stream to **Transcribe**. Text is sent via WebSocket to **Lambda**.
4.  **Intelligence Loop:** Lambda calls **Bedrock Nova Micro** for response generation. **AgentCore** retrieves/updates user error patterns.
5.  **Output:** AI text is converted by **Polly** and streamed back to the client.

---

### Implementation Strategy

The project implementation focuses on high availability and security across four core modules:

#### Identity & Security
*   **Federated Identity:** Automatic linking of social (Google) and native accounts via **Pre Sign-Up Lambda Triggers**.
*   **Security Hardening:** Implementing **AWS WAF** for rate limiting and **IAM Least Privilege** for AI service access.
*   **Session Management:** Token rotation and device tracking to ensure secure continuous learning.

#### Orchestration & Compute
*   **ConversationOrchestrator:** A central Lambda function that manages the stateful dialogue context.
*   **Performance Optimization:** Use of **Provisioned Concurrency** for critical triggers to eliminate cold start latency.

#### Intelligence & Memory
*   **Turn-by-Turn Analysis:** Asynchronous analysis of each dialogue turn to identify grammar, vocabulary, and delivery improvements.
*   **AgentCore Memory:** A 365-day rolling window of user-specific error patterns and learning progress.

#### Voice Pipeline
*   **Speech-to-Text (STT):** Real-time streaming with custom vocabulary support for better technical term recognition.
*   **Text-to-Speech (TTS):** Using high-quality neural voices to maintain learner engagement.

---

### Budget Estimation

Based on a projection of **1,000 Monthly Active Users (MAU)** with an average of 10 sessions (10 minutes each) per month.

| AWS Service | Component / Usage Basis | Cost (USD/month) |
| :--- | :--- | :--- |
| **Amazon Bedrock** | Nova Micro (Input/Output Tokens) | $15.50 |
| **Amazon Transcribe** | Real-time Streaming ($0.024/min) | $2,400.00 |
| **Amazon Polly** | Neural Characters ($16.00/1M) | $40.00 |
| **AWS Lambda** | Requests & GB-seconds (Duration) | $22.50 |
| **Amazon API Gateway** | WebSocket Messages & Connection Mins | $18.50 |
| **Amazon DynamoDB** | On-Demand WRU/RRU & Storage | $12.00 |
| **Amazon Cognito** | First 50k MAU (Free Tier) | $0.00 |
| **Other (S3, CloudWatch)** | Storage, Logs, and Metrics | $15.00 |
| **TOTAL ESTIMATED COST** | | **~$2,523.50** |

*(Note: Pricing based on US East (N. Virginia) or Singapore region. Transcribe is the primary cost driver for high-volume voice applications.)*

---

### Risk Assessment

| Risk | Impact | Mitigation Strategy |
| :--- | :--- | :--- |
| **Latency (>3s)** | High | Use **Async Processing** for non-blocking memory storage and regional optimization. |
| **Cost Overrun** | Medium | Implement **Rate Limiting** on API Gateway and real-time usage quotas per user. |
| **STT Inaccuracy** | Medium | Implement **Fallback Handling** and provide manual text correction UI for users. |
| **Security Leak** | High | Use **AWS Secrets Manager**, KMS encryption, and regular IAM policy audits. |

---

### Expected Results
A production-ready AI Speaking Partner that provides a personalized, long-term learning journey. By combining **AgentCore Memory** with **Real-time Voice Processing**, Lexi sets a new standard for AI-driven language education on AWS.