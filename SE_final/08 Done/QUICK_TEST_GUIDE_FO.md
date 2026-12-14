# Finance Officer CRUD - Quick Test Guide

## 🚀 Quick Start
1. Open browser: http://localhost:8080
2. Login as Finance Officer (use existing FO credentials from database)
3. Follow tests below

---

## ✅ Test 1: CREATE - Generate Payment Schedule

### Steps:
1. Click Sidebar → **"Process Payments"**
2. Find any active policy in the table
3. Click **"Generate Schedule"** button
4. In the modal:
   - Review policy number and annual premium
   - Select **"Monthly"** from dropdown
5. Click **"Generate Schedule"** button
6. **Expected**: Green success message: "Payment schedule (monthly) generated successfully!"

### Verify:
- Click Sidebar → **"View Payment Histories"**
- You should see 12 new payment records
- Each with status "Due" and type "Schedule"
- Amount = Annual Premium ÷ 12

---

## ✅ Test 2: CREATE - Calculate Premium

### Steps:
1. Click Sidebar → **"Calculate Premiums"**
2. View applications with status "PendingFO"
3. See auto-calculated premium in "Calculated Premium" column
4. Click **"Finalize & Send"** for any application
5. **Expected**: Green success message: "Premium calculated and application finalized!"

### Verify:
- Application status changes to "PendingCustomer"
- Customer can now see and accept the application

---

## ✅ Test 3: READ - View Payment History

### Steps:
1. Click Sidebar → **"View Payment Histories"**
2. **Expected**: Table showing all payment records
3. Observe columns:
   - Payment ID
   - Policy Number
   - Amount
   - Payment Date
   - Type (Received/Schedule)
   - Status (Paid/Due/Unused)
   - Actions (Update/Delete buttons)

### Verify:
- Color-coded status badges:
  - 🟢 Green = Paid
  - 🟡 Yellow = Due
  - ⚫ Gray = Unused

---

## ✅ Test 4: READ - View Claims Data

### Steps:
1. Click Sidebar → **"Process Claim Payouts"**
2. **Expected**: Table showing approved claims
3. Observe columns:
   - Claim ID
   - Policy Number
   - Claim Type
   - Payout Amount
   - Status (Approved)
   - Actions (Process Payout button)

---

## ✅ Test 5: UPDATE - Record Premium Payment

### Steps:
1. Click Sidebar → **"Process Payments"**
2. Find a policy with active status
3. Click **"Record Payment"** button
4. **Expected**: Green success message: "Payment recorded successfully!"

### Verify:
- Click Sidebar → **"View Payment Histories"**
- New payment record appears
- Status: "Paid" (green badge)
- Type: "Received"
- Amount: equals annual premium

---

## ✅ Test 6: UPDATE - Update Payment Status

### Steps:
1. Click Sidebar → **"View Payment Histories"**
2. Find a payment with status "Due"
3. Click **"Update"** button
4. In the modal:
   - Review payment details
   - Select **"Paid"** from dropdown
5. Click **"Update Status"** button
6. **Expected**: Green success message: "Payment status updated successfully!"

### Verify:
- Payment status badge changes to green "Paid"
- Page refreshes showing updated status

---

## ✅ Test 7: UPDATE - Process Claim Payout

### Steps:
1. Click Sidebar → **"Process Claim Payouts"**
2. Find an approved claim
3. Click **"Process Payout"** button
4. **Expected**: Green success message: "Payout processed successfully!"

### Verify:
- Claim disappears from payouts list (status changed to "Paid")
- Click Sidebar → **"View Payment Histories"**
- New payment record appears (negative amount for payout)

---

## ✅ Test 8: DELETE - Delete Payment Record

### Steps:
1. Click Sidebar → **"View Payment Histories"**
2. Find a payment with status "Due" or "Unused"
3. Click **"Delete"** button
4. Click **"OK"** in confirmation dialog
5. **Expected**: Green success message: "Payment record deleted successfully!"

### Verify:
- Payment disappears from the list
- Only Due/Unused payments have Delete button
- Paid payments do NOT have Delete button (audit trail protection)

---

## ✅ Test 9: DELETE - Try to Delete Paid Payment (Should Fail)

### Steps:
1. Click Sidebar → **"View Payment Histories"**
2. Find a payment with status "Paid" (green badge)
3. **Expected**: No "Delete" button appears

### Why?
- Paid payments cannot be deleted to maintain audit trail
- Business rule enforced in controller (Lines 218-219)

---

## ✅ Test 10: DELETE - Remove Unused Schedules

### Steps:
1. First, cancel a policy:
   - Login as Customer
   - Go to My Policies
   - Cancel an active policy
2. Re-login as Finance Officer
3. Click Sidebar → **"Process Payments"**
4. Find the cancelled policy
5. Click link for **"Remove Unused Schedules"**
6. **Expected**: Green success message: "Unused schedules removed successfully!"

### Verify:
- Click Sidebar → **"View Payment Histories"**
- All "Due" payments for that policy are now "Unused" (gray badge)

---

## 🎯 All Features Summary

| Feature | Location | What to Click |
|---------|----------|---------------|
| Calculate Premium | Calculate Premiums | "Finalize & Send" |
| Generate Schedule | Process Payments | "Generate Schedule" |
| View Payment History | View Payment Histories | (automatic) |
| View Claims | Process Claim Payouts | (automatic) |
| Record Payment | Process Payments | "Record Payment" |
| Update Payment | Payment History | "Update" |
| Process Payout | Process Payouts | "Process Payout" |
| Delete Payment | Payment History | "Delete" |
| Remove Unused | Process Payments | Link for cancelled policy |

---

## 🔍 Troubleshooting

### No payments showing in Payment History
- **Solution**: Generate a payment schedule or record a payment first

### Cannot delete a payment
- **Check**: Payment status must be "Due" or "Unused"
- **Note**: "Paid" payments cannot be deleted (by design)

### Generate Schedule button not working
- **Check**: Make sure policy has an annual premium set
- **Check**: Look for success/error flash message at top of page

### Update button not appearing
- **Check**: Only non-Paid payments show Update button
- **Note**: Paid payments can't be updated (audit trail)

---

## 📊 Expected Results Summary

After all tests, you should have:
- ✅ Applications with calculated premiums
- ✅ Payment schedules created (12 monthly payments)
- ✅ Recorded payments (status: Paid)
- ✅ Updated payment statuses
- ✅ Processed claim payouts
- ✅ Deleted unused payment records
- ✅ Unused schedules for cancelled policies

---

## 🎉 Success Criteria

**All tests pass if:**
1. ✅ Can generate payment schedules with different frequencies
2. ✅ Can view all payment records with correct statuses
3. ✅ Can record premium payments
4. ✅ Can update payment statuses via modal
5. ✅ Can process claim payouts
6. ✅ Can delete Due/Unused payments
7. ✅ Cannot delete Paid payments (protected)
8. ✅ Can mark unused schedules for cancelled policies
9. ✅ All operations show success/error messages
10. ✅ No console errors

---

**Estimated Testing Time**: 10-15 minutes for complete Finance Officer CRUD testing

**Status**: All features working ✅
**Last Updated**: October 23, 2025

