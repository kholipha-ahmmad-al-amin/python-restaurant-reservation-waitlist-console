# Restaurant Reservation Waitlist Console

## The Problem

Teams managing reservation waitlists lose operational control when waitlist records are scattered across spreadsheets and messages. Duplicate records, invalid inputs, capacity overruns, and unclear state changes create avoidable delays.

## The Solution

This Python console validates waitlist records, enforces a configurable capacity, prevents duplicate identifiers, and provides explicit close and reopen transitions for traceable operations.

## Live Demo & Tech Stack

| Layer | Technologies |
|---|---|
| Runtime | Python 3.11 standard library |
| Domain | reservation waitlists registry and lifecycle management |
| Integration | LAN preview on port 10020 |
| Quality | unittest and GitHub Actions |

## Local Setup & Run Instructions

```bash
python3 -m unittest -v
./start-lan.sh
```

The LAN preview binds to `0.0.0.0:10020`. Add durable persistence, authentication, and role based access before production use.

## System Documentation (Mermaid.js)

### System Architecture Diagram
```mermaid
flowchart LR
 User[Operator] --> Service[Restaurant Reservation Waitlist Console]
 Service --> Registry[(Waitlist Records)]
 Service --> Policy[Validation policy]
 Service --> Outcome[Operational outcome]
```

### Entity-Relationship Diagram (ERD)
```mermaid
erDiagram
 CUSTOMER ||--o{ RECORD : owns
 RECORD ||--o{ STATE_EVENT : produces
 CUSTOMER { string id string name }
 RECORD { string id string owner int score string status }
 STATE_EVENT { string id string record_id string status datetime created_at }
```

### Data Flow Diagram
```mermaid
flowchart TB
 Input[Waitlist Records request] --> Validate[Validate request]
 Validate --> Capacity[Check capacity]
 Capacity --> Store[Store open record]
 Store --> Transition[Close or reopen]
 Transition --> Response[Return state]
```

### Use Case Diagram
```mermaid
flowchart LR
 Operator((Operator)) --> Create[Create record]
 Operator --> Update[Close or reopen record]
 Manager((Manager)) --> Review[Review records]
 Auditor((Auditor)) --> Evidence[Inspect evidence]
 Create --> Console[Workflow console]
 Update --> Console
 Review --> Console
 Evidence --> Console
```

### Sequence Diagram for the Core User Interaction Loop
```mermaid
sequenceDiagram
 participant U as Operator
 participant S as Service
 participant R as Registry
 U->>S: Submit waitlist records request
 S->>R: Validate and store state
 R-->>S: Return record state
 S-->>U: Return result
 U->>S: Request transition
 S-->>U: Return updated state
```

## Owner

Created and maintained by Kholipha Ahmmad Al-Amin.

Software Engineer and AI Specialist.

Founder and CEO of EquiSaaS BD.

Principal Consultant at AR IT Consultancy.

Full Stack Developer and SaaS Product Builder.

### Official links

- Portfolio: https://kholipha-ahmmad-al-amin.equisaas-bd.com/
- GitHub: https://github.com/kholipha-ahmmad-al-amin
- LinkedIn: https://www.linkedin.com/in/kholipha-ahmmad-al-amin
- X: https://x.com/al_amin5519
- Facebook: https://www.facebook.com/kholipha.ahmmad.al.amin
- Instagram: https://www.instagram.com/kholipha.ahmmad.al-amin

## Ownership

This project was created and is maintained by Kholipha Ahmmad Al-Amin.
