# Finance Officer (FO) CRUD Operations Guide

## ✅ All CRUD Operations Verified & Enhanced

### 1. **CREATE** - Generate calculations and payment schedules ✨ ENHANCED

#### Generate Premium Calculations
- **Location**: Sidebar → "Calculate Premiums"
- **URL**: `/fo/applications`
- **Controller**: `FoController.java` - Lines 39-49
- **Template**: `src/main/resources/templates/fo/view_applications.html`
- **Action**: View applications with auto-calculated premiums based on product type, coverage, and risk factors
- **How It Works**: Premium calculations use the Strategy Pattern to calculate premiums for different product types (Term Life, Whole Life, Universal Life)

#### Generate Payment Schedules ✨ NEW FEATURE
- **Location**: Process Payments → Click "Generate Schedule" button
- **URL**: `/fo/generate-schedule` (POST)
- **Controller**: `FoController.java` - Lines 138-193
- **Template**: `src/main/resources/templates/fo/process_payments.html`
- **Service**: `PaymentService.java` - Lines 26-28

**Schedule Types Available:**
- **Monthly**: 12 payments per year
- **Quarterly**: 4 payments per year
- **Semi-Annual**: 2 payments per year
- **Annual**: 1 payment per year

**What Gets Created:**
- Multiple payment records with:
  - Policy reference
  - Finance Officer reference
  - Payment amount (Premium / Number of Payments)
  - Scheduled payment dates
  - Status: "Due"
  - Type: "Schedule"

**Example Use Case:**
```
Policy: POL-12345
Annual Premium: $12,000
Schedule Type: Monthly

Creates 12 payment records:
- Payment 1: $1,000 due on Jan 1
- Payment 2: $1,000 due on Feb 1
- ...
- Payment 12: $1,000 due on Dec 1
```

---

### 2. **READ** - View premium payment history and claims data

#### View Premium Payment History
- **Location**: Sidebar → "View Payment Histories"
- **URL**: `/fo/payment-history`
- **Controller**: `FoController.java` - Lines 132-136
- **Template**: `src/main/resources/templates/fo/view_payment_history.html`
- **Shows**: All payment records with details:
  - Payment ID
  - Policy Number
  - Amount
  - Payment Date
  - Type (Received/Schedule)
  - Status (Paid/Due/Unused)
  - Action buttons (Update/Delete)

#### View Claims Data
- **Location**: Sidebar → "Process Claim Payouts"
- **URL**: `/fo/payouts`
- **Controller**: `FoController.java` - Lines 77-81
- **Template**: `src/main/resources/templates/fo/process_payouts.html`
- **Shows**: All approved claims ready for payout with:
  - Claim ID
  - Policy Number
  - Claim Type
  - Payout Amount
  - Status
  - Process Payout button

#### View Applications (Premium Calculations)
- **Location**: Sidebar → "Calculate Premiums"
- **URL**: `/fo/applications`
- **Shows**: Applications pending Finance Officer review with calculated premiums

---

### 3. **UPDATE** - Process premium payments and update policy financial status ✨ ENHANCED

#### Process Premium Payments (Record Payment)
- **Location**: Process Payments → Click "Record Payment" button
- **URL**: `/fo/record-payment` (POST)
- **Controller**: `FoController.java` - Lines 83-104
- **Action**: Records a premium payment received from customer
- **What Gets Updated**:
  - Creates a new payment record with status "Paid"
  - Type: "Received"
  - Links to policy and finance officer

#### Update Payment Status ✨ NEW FEATURE
- **Location**: View Payment Histories → Click "Update" button
- **URL**: `/fo/update-payment-status` (POST)
- **Controller**: `FoController.java` - Lines 195-212
- **Service**: `PaymentService.java` - Lines 34-36
- **Template**: Modal in `view_payment_history.html`
- **Condition**: Only available for non-Paid payments
- **Action**: Update payment status (Due → Paid, Due → Unused, etc.)

**Available Status Updates:**
- **Due**: Payment is scheduled but not yet received
- **Paid**: Payment has been received
- **Unused**: Payment schedule is no longer valid (e.g., policy cancelled)

#### Process Claim Payouts
- **Location**: Process Claim Payouts → Click "Process Payout" button
- **URL**: `/fo/process-payout` (POST)
- **Controller**: `FoController.java` - Lines 106-130
- **Action**: 
  - Updates claim status to "Paid"
  - Creates payment record for the payout (negative amount)
  - Updates policy financial status

#### Finalize Application
- **Location**: Calculate Premiums → Click "Finalize & Send" button
- **URL**: `/fo/finalize-application` (POST)
- **Controller**: `FoController.java` - Lines 52-69
- **Action**: 
  - Updates application status to "PendingCustomer"
  - Sends application back to customer for acceptance

---

### 4. **DELETE** - Remove outdated financial transactions ✨ ENHANCED

#### Delete Individual Payment Records ✨ NEW FEATURE
- **Location**: View Payment Histories → Click "Delete" button
- **URL**: `/fo/payment/delete/{id}`
- **Controller**: `FoController.java` - Lines 214-230
- **Service**: `PaymentService.java` - Lines 38-40
- **Condition**: Only payments with status "Due" or "Unused" can be deleted
- **Business Logic**: Paid payments cannot be deleted to maintain audit trail
- **Action**: Permanently removes the payment record from database

**Example Use Case:**
```
Scenario: Customer cancels policy before making scheduled payments
1. Policy is marked as Cancelled
2. All "Due" payment schedules are now invalid
3. Finance Officer deletes unused payment schedules ✅
```

#### Remove Unused Payment Schedules (Bulk Delete)
- **Location**: Process Payments → Click link for cancelled policies
- **URL**: `/fo/remove-unused-schedules/{id}`
- **Controller**: `FoController.java` - Lines 232-237
- **Service**: `PaymentService.java` - Lines 48-59
- **Condition**: Only works for cancelled policies
- **Action**: Updates all "Due" payments to "Unused" status for the policy

**Difference between Delete and Remove Unused:**
- **Delete**: Permanently removes individual payment records (DELETE operation)
- **Remove Unused**: Marks all due payments as "Unused" (UPDATE operation)

---

## 🔄 Complete FO Workflows

### Workflow 1: Calculate Premium and Finalize Application (CREATE)
```
1. Login as Finance Officer
2. Sidebar → "Calculate Premiums"
3. View applications with auto-calculated premiums
4. Review premium calculation for each application
5. Click "Finalize & Send" ✅
6. Application sent to customer for acceptance
```

### Workflow 2: Generate Payment Schedule (CREATE) ✨
```
1. Sidebar → "Process Payments"
2. Find policy needing payment schedule
3. Click "Generate Schedule" button
4. Select schedule type (Monthly/Quarterly/Semi-Annual/Annual)
5. Submit ✅
6. Payment schedule created with due dates!

Example: Monthly schedule for $12,000 annual premium
→ Creates 12 payments of $1,000 each
```

### Workflow 3: Process Premium Payment (UPDATE)
```
1. Sidebar → "Process Payments"
2. Find policy with payment due
3. Click "Record Payment" ✅
4. Payment recorded as "Paid"
5. Customer's account updated
```

### Workflow 4: Update Payment Status (UPDATE) ✨
```
1. Sidebar → "View Payment Histories"
2. Find payment to update
3. Click "Update" button
4. Select new status (e.g., Due → Paid)
5. Submit ✅
6. Payment status updated!
```

### Workflow 5: Process Claim Payout (UPDATE)
```
1. Sidebar → "Process Claim Payouts"
2. View approved claims
3. Click "Process Payout" ✅
4. Claim status → "Paid"
5. Payment record created (negative amount)
6. Funds disbursed to beneficiary
```

### Workflow 6: Delete Unused Payments (DELETE) ✨
```
1. Sidebar → "View Payment Histories"
2. Find payment with status "Due" or "Unused"
3. Click "Delete" button
4. Confirm deletion ✅
5. Payment record removed from system
```

---

## 🎯 Quick Reference Table

| CRUD | Operation | URL | Button Location |
|------|-----------|-----|-----------------|
| **C** | Calculate Premium | `/fo/applications` | Calculate Premiums page |
| **C** | Generate Payment Schedule ✨ | `/fo/generate-schedule` | Process Payments → Generate Schedule |
| **R** | View Payment History | `/fo/payment-history` | Sidebar → View Payment Histories |
| **R** | View Claims Data | `/fo/payouts` | Sidebar → Process Claim Payouts |
| **U** | Record Payment | `/fo/record-payment` | Process Payments → Record Payment |
| **U** | Update Payment Status ✨ | `/fo/update-payment-status` | Payment History → Update |
| **U** | Process Payout | `/fo/process-payout` | Process Payouts → Process Payout |
| **U** | Finalize Application | `/fo/finalize-application` | Calculate Premiums → Finalize & Send |
| **D** | Delete Payment ✨ | `/fo/payment/delete/{id}` | Payment History → Delete |
| **D** | Remove Unused Schedules | `/fo/remove-unused-schedules/{id}` | Process Payments (for cancelled policies) |

---

## 🆕 New Features Added

### 1. Generate Payment Schedules ✨
- **Feature**: Create automatic payment schedules for policies
- **Options**: Monthly, Quarterly, Semi-Annual, Annual
- **Calculation**: Divides annual premium by number of payments
- **Dates**: Automatically calculates due dates based on policy start date

### 2. Update Payment Status ✨
- **Feature**: Modify individual payment records
- **Access**: Modal dialog in Payment History
- **Statuses**: Due, Paid, Unused
- **Use Case**: Correct payment status or mark as unused

### 3. Delete Payment Records ✨
- **Feature**: Permanently remove payment records
- **Restriction**: Only Due or Unused payments
- **Protection**: Paid payments cannot be deleted
- **Audit**: Maintains financial integrity

### 4. Flash Messages
- **Feature**: Success/error messages for all operations
- **Templates Updated**:
  - `process_payments.html` ✅
  - `view_payment_history.html` ✅
  - `view_applications.html` ✅
  - `process_payouts.html` ✅

---

## 💡 Business Logic & Validation

### Payment Status Transitions
```
Due → Paid (payment received)
Due → Unused (policy cancelled)
Unused → Deleted (cleanup)
```

### Deletion Rules
| Payment Status | Can Delete? | Reason |
|----------------|-------------|--------|
| Due | ✅ Yes | Scheduled but not received |
| Unused | ✅ Yes | No longer valid |
| Paid | ❌ No | Financial audit trail |

### Payment Schedule Calculation
```java
For Annual Premium: $12,000

Monthly (12 payments):
$12,000 / 12 = $1,000 per month

Quarterly (4 payments):
$12,000 / 4 = $3,000 per quarter

Semi-Annual (2 payments):
$12,000 / 2 = $6,000 twice/year

Annual (1 payment):
$12,000 once/year
```

---

## ✅ All FO CRUD Operations - Complete!

| Operation | Status | Implementation |
|-----------|--------|----------------|
| **Generate Premium Calculations** | ✅ Working | Lines 39-49 in FoController |
| **Generate Payment Schedules** ✨ | ✅ **NEW** | Lines 138-193 in FoController |
| **View Payment History** | ✅ Enhanced | Lines 132-136 in FoController |
| **View Claims Data** | ✅ Working | Lines 77-81 in FoController |
| **Record Premium Payments** | ✅ Working | Lines 83-104 in FoController |
| **Update Payment Status** ✨ | ✅ **NEW** | Lines 195-212 in FoController |
| **Process Claim Payouts** | ✅ Working | Lines 106-130 in FoController |
| **Finalize Applications** | ✅ Working | Lines 52-69 in FoController |
| **Delete Payment Records** ✨ | ✅ **NEW** | Lines 214-230 in FoController |
| **Remove Unused Schedules** | ✅ Working | Lines 232-237 in FoController |

---

## 📝 Files Modified/Created

### Modified Controller:
1. `FoController.java`
   - Added `generatePaymentSchedule()` method
   - Added `updatePaymentStatus()` method
   - Added `deletePayment()` method

### Modified Service:
2. `PaymentService.java`
   - Added `getPaymentById()` method
   - Added `updatePayment()` method
   - Added `deletePayment()` method

### Enhanced Templates:
3. `fo/process_payments.html`
   - Added flash messages
   - Added "Generate Schedule" button
   - Added payment schedule modal

4. `fo/view_payment_history.html`
   - Added flash messages
   - Added "Update" button
   - Added "Delete" button
   - Added update status modal
   - Enhanced status color coding

5. `fo/view_applications.html`
   - Added flash messages

6. `fo/process_payouts.html`
   - Added flash messages

---

## 🎉 Summary

All Finance Officer CRUD operations are now **fully functional and enhanced**:
- ✅ **CREATE**: Premium calculations and payment schedules ✨
- ✅ **READ**: Payment history and claims data
- ✅ **UPDATE**: Payment processing and status updates ✨
- ✅ **DELETE**: Individual and bulk payment deletion ✨

**New Features:**
- Payment schedule generation (Monthly/Quarterly/Semi-Annual/Annual)
- Individual payment status updates
- Individual payment record deletion
- Comprehensive flash message feedback
- Enhanced UI with modals and confirmation dialogs

**All operations include proper error handling, validation, and user feedback!**

