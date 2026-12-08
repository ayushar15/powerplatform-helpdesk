# Data Model

All tables belong to the **HelpDesk** solution, using the publisher prefix `hd_`.

```
 ┌──────────────┐        ┌─────────────────┐        ┌──────────────┐
 │ hd_category  │ 1    * │    hd_ticket    │ *    1 │  systemuser  │
 │──────────────│◄───────│─────────────────│───────►│──────────────│
 │ hd_name      │        │ hd_title        │        │ (User)       │
 └──────────────┘        │ hd_ticketnumber │        └──────────────┘
                         │ ...             │  Created By → requester
                         └─────────────────┘  Assigned To → agent
```

## Ticket (`hd_ticket`)

| Column | Logical name | Type | Notes |
|---|---|---|---|
| Title | `hd_title` | Text (primary column) | Required |
| Ticket Number | `hd_ticketnumber` | Autonumber | Format `TKT-{SEQNUM:5}` |
| Description | `hd_description` | Multiple lines of text | |
| Priority | `hd_priority` | Choice | Low, Medium (default), High, Critical |
| Ticket Status | `hd_ticketstatus` | Choice | New (default), In Progress, On Hold, Resolved, Closed |
| Category | `hd_category` | Lookup → Category | |
| Assigned To | `hd_assignedto` | Lookup → User | Agent handling the ticket |
| Due By | `hd_dueby` | Date and time | SLA target |
| Resolution Notes | `hd_resolutionnotes` | Multiple lines of text | Filled in by agent |
| Created By | `createdby` | Lookup → User (system) | Used as the requester |

## Category (`hd_category`)

| Column | Logical name | Type |
|---|---|---|
| Name | `hd_name` | Text (primary column) |

Sample data: Hardware, Software, Network, Access Request.

## Choice values

| Priority | Value | | Ticket Status | Value |
|---|---|---|---|---|
| Low | 123000000 | | New | 123000000 |
| Medium | 123000001 | | In Progress | 123000001 |
| High | 123000002 | | On Hold | 123000002 |
| Critical | 123000003 | | Resolved | 123000003 |
| | | | Closed | 123000004 |
