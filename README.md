# 🎫 IT Help Desk – Microsoft Power Platform Solution

An end-to-end IT ticketing system built on **Microsoft Power Platform**: employees raise and track tickets in a **Canvas app**, IT agents manage them in a **Model-driven app**, **Power Automate** sends notifications, and all data lives in **Dataverse**. The whole solution is source-controlled in this repo.

![Power Apps](https://img.shields.io/badge/Power%20Apps-742774?style=flat&logo=powerapps&logoColor=white)
![Power Automate](https://img.shields.io/badge/Power%20Automate-0066FF?style=flat&logo=powerautomate&logoColor=white)
![Dataverse](https://img.shields.io/badge/Dataverse-088142?style=flat)

---

## 📸 Screenshots

| Agent Console (Model-driven) | Employee Portal (Canvas) |
|---|---|
| ![Agent Console](docs/screenshots/agent-console.png) | ![Employee Portal](docs/screenshots/employee-portal.png) |

| Confirmation Flow (Power Automate) | Email Notification |
|---|---|
| ![Flow](docs/screenshots/flow-confirmation.png) | ![Email](docs/screenshots/email.png) |

---

## ✨ Features

**Employee Portal – Canvas app**
- Employees see **only their own tickets** (filtered by the signed-in user) with search and newest-first sorting – see the [Power Fx source](solution/canvas-src/HelpDeskEmployeePortal)
- Simple new-ticket form: Title, Description, Priority, Category
- Agent-only fields (Status, Resolution Notes, Due By) are hidden on new tickets and **read-only** for employees

**Agent Console – Model-driven app**
- Full ticket management with custom views and forms
- Auto-generated ticket numbers (`TKT-00001`)
- Category management

**Automation – Power Automate**
- **New Ticket Confirmation:** when a ticket is created, the requester automatically gets an email with the ticket number, title and priority

**Data – Dataverse**
- Custom tables with a solution publisher prefix (`hd_`), choice columns, lookups and autonumbering
- See the [data model](docs/data-model.md)

---

## 🏗️ Architecture

```
 Employee ──► Canvas App (Employee Portal) ──┐
                                             ├──► Dataverse (Tickets, Categories, Users)
 IT Agent ──► Model-driven App (Console) ────┘              │
                                                            ▼
                                        Power Automate (on ticket created)
                                                            │
                                                            ▼
                                             Outlook email to requester
```

---

## 📂 Repository Structure

```
powerplatform-helpdesk/
├── solution/
│   ├── HelpDesk/          # Unpacked solution: tables, forms, views, apps, flows
│   │   ├── customizations.xml
│   │   ├── Workflows/     # Power Automate flow definitions (JSON)
│   │   └── CanvasApps/    # Employee Portal app package
│   └── canvas-src/        # Readable Power Fx source of the canvas app (.pa.yaml)
├── docs/
│   ├── data-model.md      # Tables, columns, relationships
│   └── screenshots/
├── scripts/
│   ├── export.ps1         # Export + unpack the solution from an environment
│   └── import.ps1         # Pack + import the solution into an environment
└── README.md
```

---

## 🚀 Installation

**Option 1 – Import the packaged solution (quickest)**
1. Download `HelpDesk_managed.zip` from the [Releases](../../releases) page
2. Go to [make.powerapps.com](https://make.powerapps.com) → **Solutions** → **Import solution**
3. Select the zip, then **Next** → **Import**
4. Turn on the cloud flow and share the apps with your users

**Option 2 – Build from source**
```powershell
# Requires the Power Platform CLI (pac)
pac auth create --environment https://<your-org>.crm.dynamics.com
./scripts/import.ps1
```

---

## 🧠 What I Learned / Skills Demonstrated
- Dataverse data modeling: custom tables, choices, lookups, autonumber columns, publisher prefixes
- Canvas app development with **Power Fx** (`Filter`, `Search`, `Sort`, `User()`, form modes, display modes)
- Model-driven app design: forms, views, site map navigation
- Power Automate: Dataverse triggers, dynamic content and expressions
- **ALM**: solution-based development, managed vs. unmanaged solutions, source control with the Power Platform CLI

---

## 🗺️ Roadmap
- [ ] Status-change notification flow
- [ ] Daily SLA escalation flow for overdue tickets
- [ ] Security roles (Employee / Agent / Admin)
- [ ] Power BI dashboard for ticket analytics
- [ ] Copilot Studio agent for "What's the status of my ticket?"
- [ ] GitHub Actions pipeline for automated export and deployment

---

## 👤 Author
**Ayushi Sharma** – M.S. Business Analytics & Information Management, University of Delaware
[GitHub](https://github.com/ayushar15)
