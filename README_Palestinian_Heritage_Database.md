# Palestinian Heritage Preservation & Tourism Development Database

> **Course:** INTRODUCTION TO DATABASE SYSTEMS& DATABASE LAB  
> **Institution:** Arab American University – Palestine (AAUP)  
> **Instructor:** Mr. Hussein Younis  
> **Team:** Roa'a Sawaftah (202210446) · Mais Daraghmeh (202212076)

---

## Overview

A relational database system designed to digitally preserve Palestinian cultural heritage and support tourism development. The system catalogs tangible heritage sites (archaeological, religious, historical) and intangible heritage (crafts, oral traditions, performing arts), while linking them to local tourism services and community events.

---

## Problem Statement

Palestine's rich cultural heritage faces multiple threats:

- **Occupation & Conflict** – Archaeological sites endangered by settlements, military activity, and looting
- **Abandonment** – Historic structures falling into ruin due to lack of documentation and maintenance
- **Disjointed Tourism** – Local guides and artisans struggle to connect with tourists
- **Loss of Intangible Heritage** – Traditional practices like Tatreez embroidery and olive oil soap-making risk disappearing without documentation

**Solution:** A centralized, community-driven database that preserves heritage digitally, boosts tourism by linking sites to local businesses, and empowers Palestinians to reclaim narrative control over their cultural identity.

---

## Database Schema

### Tables

| Table | Primary Key | Description |
|---|---|---|
| `heritage_site` | `site_id` | Tangible sites with name, type, era, location, and threat status |
| `heritage_category` | `category_id` | Category classifications (Islamic, Christian, Archaeological, etc.) |
| `site_category` | `sc_id` | Many-to-many junction between sites and categories |
| `user` | `user_id` | System users with role-based access (admin, curator, contributor, participant) |
| `event` | `event_id` | Cultural events tied to heritage sites |
| `organizes` | `o_id` | Maps users to events they organize |
| `intangible_heritage` | `intangible_heritage_id` | Oral traditions, crafts, performing arts, and culinary heritage |
| `preservation_report` | `report_id` | Field reports for damage, maintenance, and vandalism |
| `tourism_service` | `service_id` | Local tourism businesses linked to heritage sites |

### Key Constraints

- `threat_status` in `heritage_site` is constrained to: `'safe'`, `'endangered'`, `'destroyed'`
- `role` in `user` is constrained to: `'admin'`, `'curator'`, `'contributor'`, `'Participant'`
- `report_type` in `preservation_report` is constrained to: `'damage'`, `'maintenance'`, `'vandalism'`
- All foreign keys use `ON DELETE CASCADE`

---

## Sample Data

The database is pre-populated with:

- **5 heritage sites** including Al-Aqsa Mosque, Church of the Nativity, Hisham's Palace, Tell es-Sultan, and the Great Mosque of Gaza
- **5 categories** covering Islamic, Christian, Archaeological, Cultural Landscape, and Traditional Craft
- **5 users** across all roles
- **5 events** including heritage tours, workshops, and fundraisers
- **5 intangible heritage entries** including Palestinian Embroidery (Tatreez), Dabke Dance, Zajal Poetry, and more
- **5 preservation reports** and **5 tourism services**

---

## Normalization

All tables satisfy **1NF, 2NF, and 3NF**:

- No multivalued attributes (1NF)
- No partial dependencies (2NF)
- No transitive dependencies (3NF)

The schema was designed from the ground up to minimize redundancy without requiring post-design normalization steps.

---

## Functional Requirements

- Catalog heritage sites with name, type, location, era, and threat status
- Document intangible heritage (oral histories, crafts, performing arts)
- Link heritage sites to local tourism services (guides, hotels, workshops)
- Submit geo-tagged damage and vandalism reports
- Schedule and manage cultural events tied to heritage sites
- Role-based access control (admin, curator, contributor, participant)

---

## Setup

```sql
-- Create and use the database
CREATE DATABASE palestinian_heritage;
USE palestinian_heritage;

-- Run the full schema + seed data from the .sql file
SOURCE Palestinian_Heritage_Preservation_Tourism_Development_Database_lab.sql;
```

**Requirements:** MySQL 8.0+ (uses `CHECK` constraints and `AUTO_INCREMENT`)

---

## Entity Relationships

```
heritage_site ──< site_category >── heritage_category
heritage_site ──< event
heritage_site ──< preservation_report
heritage_site ──< tourism_service
user ──< organizes >── event
user ──< preservation_report
user ──< intangible_heritage
```

---

## Conclusion

This project provides a practical digital solution for documenting and preserving Palestinian heritage in environments with limited connectivity (West Bank, Gaza Strip). It serves researchers, tourism institutions, and cultural organizations, and can be extended with GIS integration or offline mobile field applications.
