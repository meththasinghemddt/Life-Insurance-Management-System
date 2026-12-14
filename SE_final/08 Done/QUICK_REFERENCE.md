# Quick Reference Guide - Life Insurance Management System

## System URLs

### Main Access Points
- **Login Page:** http://localhost:8080/login
- **Registration:** http://localhost:8080/register
- **Home:** http://localhost:8080/ (redirects to login)

---

## Default User Credentials

| Role | Username | Password | Dashboard URL |
|------|----------|----------|---------------|
| Customer | customer1 | pass123 | /customer/dashboard |
| CSE | cse1 | pass123 | /cse/dashboard |
| SIA | sia1 | pass123 | /sia/dashboard |
| FO | fo1 | pass123 | /fo/dashboard |
| ISA | isa1 | pass123 | /isa/dashboard |
| Admin | admin | admin123 | /admin/dashboard |

---

## Customer Features

### My Policies
- **View All Policies:** /customer/policies
- **View Policy Details:** /customer/policy/{id}
- **Cancel Policy:** POST /customer/policy/cancel
- **Add Beneficiary:** POST /customer/policy/add-beneficiary
- **Delete Beneficiary:** /customer/policy/delete-beneficiary/{policyId}/{beneficiaryId}

### Applications
- **Apply for Policy:** /customer/apply-policy
- **View My Applications:** /customer/my-applications
- **Accept Application:** POST /customer/application/accept
- **Reject Application:** POST /customer/application/reject

### Claims
- **File Claim:** /customer/file-claim
- **Submit Claim:** POST /customer/file-claim

### Other
- **View Announcements:** /customer/announcements
- **Update Profile:** /profile

---

## CSE (Customer Service Executive) Features

### Customers
- **Create Customer:** /cse/create-customer
- **Submit Customer:** POST /cse/create-customer
- **Review Updates:** /cse/review-updates
- **Approve Update:** /cse/review-updates/approve/{id}

### Applications
- **View Applications:** /cse/applications
- **View Details:** /cse/application/{id}
- **Update Status:** POST /cse/application/updateStatus
- **Accept Application:** POST /cse/application/accept

### Claims
- **View Claims:** /cse/claims
- **Forward to SIA:** POST /cse/claim/forward
- **Archive Claim:** /cse/claim/archive/{id}

---

## SIA (Senior Insurance Advisor) Features

### Applications
- **View Applications:** /sia/applications
- **Assess Application:** /sia/assess/{id}
- **Submit Assessment:** POST /sia/assess

### Claims
- **View Claims:** /sia/claims
- **Assess Claim:** /sia/claim/assess/{id}
- **Submit Assessment:** POST /sia/claim/assess

### Reports
- **View Reports:** /sia/reports
- **Delete Assessment:** /sia/assessment/delete/{id}

---

## FO (Finance Officer) Features

### Applications
- **View Applications:** /fo/applications
- **Finalize Application:** POST /fo/finalize-application

### Payments
- **Process Payments:** /fo/payments
- **Record Payment:** POST /fo/record-payment
- **View Payment History:** /fo/payment-history
- **Remove Unused Schedules:** /fo/remove-unused-schedules/{id}

### Payouts
- **Process Payouts:** /fo/payouts
- **Submit Payout:** POST /fo/process-payout

---

## ISA (IT System Analyst) Features

### Announcements
- **Manage Announcements:** /isa/announcements
- **Create Announcement:** POST /isa/announcements/create
- **Edit Page:** /isa/announcements/edit/{id}
- **Submit Edit:** POST /isa/announcements/edit
- **Delete:** /isa/announcements/delete/{id}

### Audit
- **View Audit Logs:** /isa/audit-logs

---

## Admin (HR/Admin Manager) Features

### Staff Management
- **Manage Staff:** /admin/staff
- **Create Staff:** POST /admin/staff/create
- **Edit Page:** /admin/staff/edit/{id}
- **Submit Edit:** POST /admin/staff/edit
- **Activate:** /admin/staff/activate/{id}
- **Deactivate:** /admin/staff/deactivate/{id}
- **Delete:** /admin/staff/delete/{id}

### Disputes
- **Manage Disputes:** /admin/disputes
- **Create Dispute:** POST /admin/disputes/create
- **Edit Page:** /admin/disputes/edit/{id}
- **Submit Edit:** POST /admin/disputes/edit
- **Delete:** /admin/disputes/delete/{id}

---

## Common Features (All Users)

### Profile
- **View Profile:** /profile
- **Update Profile:** POST /profile/update

### Messaging
- **Inbox:** /messages/inbox
- **Sent Messages:** /messages/sent
- **Compose Message:** /messages/compose
- **Send Message:** POST /messages/send
- **View Message:** /messages/view/{id}

### Search
- **Search:** /search?keyword={keyword}

### Authentication
- **Login:** POST /login
- **Register:** POST /register
- **Logout:** /logout

---

## Application Status Flow

### Application Statuses
1. **Draft** - Initial creation
2. **Submitted** - Customer submitted
3. **PendingCSE** - Awaiting CSE review
4. **PendingSIA** - Awaiting SIA assessment
5. **PendingFO** - Awaiting premium calculation
6. **PendingCustomer** - Awaiting customer acceptance
7. **Accepted** - Customer accepted, policy created
8. **Rejected** - Application rejected

### Claim Statuses
1. **Filed** - Initial filing
2. **PendingCSE** - CSE reviewing
3. **PendingSIA** - SIA assessing
4. **Approved** - Approved for payout
5. **Rejected** - Claim rejected
6. **Paid** - Payout processed

### Policy Statuses
1. **Active** - Policy is active
2. **Expired** - Policy expired
3. **Cancelled** - Policy cancelled by customer
4. **Lapsed** - Policy lapsed due to non-payment

---

## Database Information

### Database Name
`v1_16_thuli_life_insurance`

### Connection Details
- **Host:** 127.0.0.1
- **Port:** 3306
- **Username:** root
- **Password:** 0332221797 (change in application.properties)

### Main Tables
- users
- roles
- customer_details
- applications
- policies
- payments
- claims
- beneficiaries
- risk_assessments
- system_announcements
- internal_messages
- audit_logs
- policy_disputes

---

## Troubleshooting Quick Fixes

### Template Not Found
```bash
mvn clean compile
```

### Database Connection Error
1. Start MySQL service
2. Verify credentials in `application.properties`
3. Run `create-database.sql`

### Port Already in Use
Change port in `application.properties`:
```properties
server.port=8081
```

### Build Errors
```bash
mvn clean install -U
```

---

## Important Notes

1. **Default Passwords:** Change default passwords in production
2. **Database Password:** Update in `application.properties` before first run
3. **Java Version:** Requires Java 17 or higher
4. **Maven:** Use `mvnw.cmd` if Maven not installed
5. **Templates:** Always run `mvn compile` after template changes

---

## Quick Test Workflow

### Test Customer Flow
1. Login as customer1
2. Go to "Apply for Policy"
3. Fill application form
4. View "My Applications"
5. Check policy status

### Test CSE Flow
1. Login as cse1
2. View applications
3. Update application status
4. Create new customer

### Test SIA Flow
1. Login as sia1
2. View applications
3. Assess application
4. View reports

### Test Admin Flow
1. Login as admin
2. Manage staff
3. Create new staff account
4. View disputes

---

## File Locations

### Source Code
- **Controllers:** `src/main/java/com/life_insurance_system/controller/`
- **Services:** `src/main/java/com/life_insurance_system/service/`
- **Models:** `src/main/java/com/life_insurance_system/model/`
- **Repositories:** `src/main/java/com/life_insurance_system/repository/`

### Resources
- **Templates:** `src/main/resources/templates/`
- **CSS:** `src/main/resources/static/css/`
- **Config:** `src/main/resources/application.properties`

### SQL Scripts
- **Database Creation:** `create-database.sql`
- **Sample Data:** `Correct Working SQL code.sql`

---

## Support Resources

- **CRUD Verification:** See `CRUD_OPERATIONS_VERIFICATION.md`
- **Running Guide:** See `HOW_TO_RUN.md`
- **Fixes Applied:** See `FIXES_AND_IMPROVEMENTS.md`
- **Main README:** See `README.md`

