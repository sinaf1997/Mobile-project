# Analysis & Requirements Document
## Problem 5: Complaint & Feedback Management System
### Course: Multi-Platform Software Development for Real-World Problems (CSE)

---

## 1. Executive Summary

This document presents a comprehensive analysis for the **ComplainIQ** mobile application, designed to modernize and streamline complaint submission and resolution at a university environment. Based on user interviews and workflow analysis, the current complaint handling system suffers from poor transparency, slow response times, and a lack of accountability tracking.

---

## 2. Deep Study & Analysis

### 2.1 Interview Summary

**Users Interviewed:** 10 students, 2 administrators  
**Method:** Structured and semi-structured interviews  

#### Key Findings from Students:
- 80% reported not knowing what happened to their complaint after submission
- 70% used informal channels (WhatsApp, verbal) due to distrust in formal systems
- 60% gave up on resolving issues because the process felt "pointless"
- 100% wanted real-time status updates

#### Key Findings from Administrators:
- Complaints arrived via email, paper forms, and in-person visits — no central system
- No consistent priority or categorization system
- Admin response time ranged from 3 days to never
- No data on recurring complaint types or resolution rates

---

## 3. Real-World Complaint Scenarios

### Scenario 1: Broken Infrastructure (No Follow-Up)
**User:** Bereket, 3rd-year Computer Science student  
**Issue:** The white board in Room 201 broke mid-semester. He filed a paper form at the department office.  
**Outcome:** After 3 weeks with no updates, he assumed it was lost. The white board was never fixed.  
**Pain Points:** No confirmation of receipt, no status updates, no accountability.

### Scenario 2: Hygiene Concern (Fear of Retaliation)
**User:** Tigist, 2nd-year student  
**Issue:** Unclean restrooms in Block C were a persistent problem.  
**Outcome:** She didn't report it because she feared social consequences and didn't know where to go.  
**Pain Points:** No anonymous submission option, unclear reporting channel.

### Scenario 3: Academic Complaint (Communication Gap)
**User:** Dawit, 4th-year student  
**Issue:** A lecturer repeatedly canceled classes without notice.  
**Outcome:** He sent an email to the department but received no response for 2 months.  
**Pain Points:** No escalation mechanism, no tracking, admin email ignored.

### Scenario 4: Admin Overwhelmed by Unstructured Requests
**User:** Admin A (Department Head)  
**Issue:** Receives complaints via email, printed letters, and verbal walkups simultaneously.  
**Outcome:** Many complaints are lost or forgotten. No way to generate reports.  
**Pain Points:** No centralized dashboard, no categorization, no resolution tracking.

### Scenario 5: Safety Issue Ignored
**User:** Meron, 1st-year female student  
**Issue:** Inadequate lighting near the women's dormitory caused safety concerns.  
**Outcome:** Verbal complaint to security guard; issue unresolved after 6 weeks.  
**Pain Points:** No formal channel for safety complaints, no urgency flagging.

---

## 4. As-Is (Current) Workflow

```
Student identifies issue
        ↓
Decides whether to report (many give up here)
        ↓
Finds the right office (often unclear)
        ↓
Submits via email / paper / verbal
        ↓
Admin receives (maybe — if not lost)
        ↓
Admin acts (days to weeks later — if at all)
        ↓
Student has no idea what happened
```

**Failure Points:**
- No single submission channel
- No confirmation or receipt
- No status visibility
- No structured response process
- No data or metrics

---

## 5. To-Be (Proposed) Workflow

```
Student opens ComplainIQ app
        ↓
Selects category → writes title + description
        ↓
Optionally submits anonymously
        ↓
Complaint stored with unique ID, status = Pending
        ↓
Admin receives notification in dashboard
        ↓
Admin responds with status update + message
        ↓
Student receives in-app notification
        ↓
Complaint marked Resolved / Rejected with audit trail
```

---

## 6. Functional Requirements

| ID  | Requirement                                            | Priority |
|-----|--------------------------------------------------------|----------|
| FR1 | Users shall register and log in securely               | High     |
| FR2 | Users shall submit complaints with title, description, and category | High |
| FR3 | Users shall optionally submit anonymously              | High     |
| FR4 | Admins shall view all complaints in a dashboard        | High     |
| FR5 | Admins shall update complaint status with a response   | High     |
| FR6 | Users shall see full activity timeline on each complaint | High   |
| FR7 | Users shall filter complaints by status and search     | Medium   |
| FR8 | Admins shall see statistics (total, pending, resolved) | Medium   |
| FR9 | Admins shall see resolution rate analytics             | Medium   |
| FR10| System shall persist data across sessions              | High     |

---

## 7. Non-Functional Requirements

| ID   | Requirement                              | Detail                             |
|------|------------------------------------------|------------------------------------|
| NFR1 | Performance                              | Screens load < 2 seconds           |
| NFR2 | Usability                                | Intuitive for non-technical users  |
| NFR3 | Security                                 | Passwords not stored in plaintext  |
| NFR4 | Reliability                              | Data persists via local storage    |
| NFR5 | Portability                              | Runs on Android and iOS (Flutter)  |
| NFR6 | Maintainability                          | Modular, documented code           |

---

## 8. Use Cases / User Stories

### Student Stories
- As a student, I want to submit a complaint so that my issue is formally recorded.
- As a student, I want to submit anonymously so that I feel safe reporting sensitive issues.
- As a student, I want to see the status of my complaint so that I know it is being handled.
- As a student, I want to see admin responses so that I know what action was taken.
- As a student, I want to filter my complaints by status so that I can find specific ones quickly.

### Admin Stories
- As an admin, I want to see all submitted complaints so that I can manage them centrally.
- As an admin, I want to update the status of a complaint and send a response so that students are informed.
- As an admin, I want to see statistics so that I can identify trends and measure performance.
- As an admin, I want to filter complaints by category or status so that I can prioritize.

---

## 9. Identified Gaps in Current System (Accountability & Tracking)

1. **No digital trail:** Verbal and paper complaints leave no record.
2. **No status visibility:** Students submit and never hear back.
3. **No categorization:** Admins cannot identify which departments have the most issues.
4. **No resolution metrics:** Leadership cannot evaluate admin performance.
5. **Fear of identity disclosure:** Anonymous reporting is impossible with paper forms.

---

## 10. Technology Stack

| Layer        | Technology                        |
|-------------|-----------------------------------|
| Mobile App  | Flutter (Dart)                    |
| State Mgmt  | Provider                          |
| Local DB    | SharedPreferences (JSON storage)  |
| UI Design   | Material Design 3                 |
| Version Ctrl| Git (recommended)                 |

---

*Document prepared for CSE Final Project — Problem 5: Complaint & Feedback Management System*
