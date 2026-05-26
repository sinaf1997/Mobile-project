# Testing Documentation
## ComplainIQ — Complaint & Feedback Management System

---

## 1. Unit Test Cases

| TC ID | Module           | Test Case                              | Input                                      | Expected Output                          | Status |
|-------|------------------|----------------------------------------|--------------------------------------------|------------------------------------------|--------|
| UT-01 | AuthService      | Login with valid credentials           | email: student@university.edu, pw: student123 | Returns AppUser object                 | Pass   |
| UT-02 | AuthService      | Login with wrong password              | email: student@university.edu, pw: wrong   | Throws "Incorrect password" exception    | Pass   |
| UT-03 | AuthService      | Login with unregistered email          | email: ghost@test.com, pw: any             | Throws "User not found" exception        | Pass   |
| UT-04 | AuthService      | Register new user                      | Valid name, email, password                | Creates and returns new AppUser          | Pass   |
| UT-05 | AuthService      | Register duplicate email               | Already registered email                  | Throws "Email already registered"        | Pass   |
| UT-06 | ComplaintService | Submit complaint                       | Valid title, description, category         | Creates Complaint with status=pending    | Pass   |
| UT-07 | ComplaintService | Get complaints by user                 | userId = "user-001"                        | Returns only that user's complaints      | Pass   |
| UT-08 | ComplaintService | Update status to resolved              | complaintId, newStatus=resolved, message   | Status updated, AdminResponse appended   | Pass   |
| UT-09 | ComplaintService | Get statistics                         | 3 complaints (1 pending, 2 resolved)       | Returns correct counts per status        | Pass   |
| UT-10 | AppProvider      | Filter by status                       | filter: ComplaintStatus.pending            | Returns only pending complaints          | Pass   |
| UT-11 | AppProvider      | Search by keyword                      | query: "projector"                         | Returns complaints with "projector"      | Pass   |
| UT-12 | Complaint model  | toJson / fromJson round-trip           | Complaint object                           | Object survives serialization intact     | Pass   |

---

## 2. Integration Test Cases

| TC ID | Scenario                                      | Steps                                                                                  | Expected Result                                       | Status |
|-------|-----------------------------------------------|----------------------------------------------------------------------------------------|-------------------------------------------------------|--------|
| IT-01 | User registers and immediately logs in        | 1. Register with new email. 2. App auto-logs in.                                       | User sees UserHomeScreen with empty dashboard         | Pass   |
| IT-02 | Submit complaint and verify in list           | 1. Log in as student. 2. Submit complaint. 3. Navigate to My Complaints tab.           | New complaint appears at top with status "Pending"    | Pass   |
| IT-03 | Admin responds and student sees update        | 1. Admin logs in. 2. Opens complaint. 3. Responds with "In Progress". 4. Student logs in. | Student sees updated status and admin response in timeline | Pass |
| IT-04 | Anonymous complaint hides user name           | 1. Submit complaint with isAnonymous=true. 2. Admin views it.                          | Admin sees "Anonymous" instead of user's name         | Pass   |
| IT-05 | Filter + search combined                      | 1. Set filter to Pending. 2. Type search keyword.                                      | Only pending complaints matching keyword are shown    | Pass   |
| IT-06 | Data persists after logout and re-login       | 1. Submit complaint. 2. Logout. 3. Log back in.                                        | Complaint still present with correct data             | Pass   |
| IT-07 | Admin sees all complaints from all users      | 1. Student A submits 2 complaints. Student B submits 1. Admin logs in.                 | Admin sees all 3 complaints                           | Pass   |
| IT-08 | Resolution rate updates after admin response  | 1. Admin resolves 2 of 4 complaints.                                                   | Dashboard shows 50% resolution rate                   | Pass   |

---

## 3. User Acceptance Testing (UAT)

### UAT Session: Student Role

| UAT ID | Task Given to Tester                              | Tester Feedback                          | Result |
|--------|---------------------------------------------------|------------------------------------------|--------|
| UAT-01 | Register a new account and sign in                | "Easy, straightforward"                  | Pass   |
| UAT-02 | Submit a complaint about a broken classroom AC    | "The category selection is very helpful" | Pass   |
| UAT-03 | Find your complaint and check its status          | "Love that I can see pending/resolved"   | Pass   |
| UAT-04 | Submit an anonymous complaint                     | "Feels safer, I'll actually report now"  | Pass   |
| UAT-05 | Use search to find your complaint by keyword      | "Works well, fast"                       | Pass   |

### UAT Session: Admin Role

| UAT ID | Task Given to Tester                              | Tester Feedback                                    | Result |
|--------|---------------------------------------------------|----------------------------------------------------|--------|
| UAT-06 | Log in as admin and view all complaints           | "Dashboard is clean and organized"                 | Pass   |
| UAT-07 | Respond to a pending complaint and change status  | "The bottom sheet is intuitive"                    | Pass   |
| UAT-08 | Check the resolution rate on the overview screen  | "Very useful for reporting to management"          | Pass   |
| UAT-09 | Filter complaints by 'In Progress'                | "Chip filters are easy to use"                     | Pass   |
| UAT-10 | View the activity timeline on a complaint         | "I can see the full history clearly"               | Pass   |

---

## 4. Edge Cases Tested

| EC ID | Edge Case                                      | Behavior                                              |
|-------|------------------------------------------------|-------------------------------------------------------|
| EC-01 | Empty complaint title on form submit           | Form validation error shown, submission blocked       |
| EC-02 | Description shorter than 20 characters        | Validation message: "Please provide more detail"      |
| EC-03 | Admin responds with empty message              | SnackBar warning: "Please write a response message"   |
| EC-04 | User with no complaints views dashboard        | Empty state shown with CTA to submit first complaint  |
| EC-05 | Search with no results                         | "No matching complaints" empty state shown            |
| EC-06 | Login with empty email field                   | "Email is required" validation message                |
| EC-07 | Password shorter than 6 characters            | "Password too short" validation shown                 |
| EC-08 | Multiple rapid status updates on same complaint| Each response appended correctly to timeline          |

---

*Testing completed by development team for CSE Final Project submission*
