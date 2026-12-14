# 🧪 Test Policy Cancellation Feature - RIGHT NOW!

## ⚡ **Quick Test in 5 Minutes**

Follow these simple steps to test the policy cancellation feature immediately.

---

## 🚀 **Step 1: Start the Application** (2 minutes)

Open terminal in project folder and run:

```bash
mvn spring-boot:run
```

Wait for this message:
```
Started LifeInsuranceSystemApplication in X.XX seconds
Tomcat started on port 8080
```

> **Note:** Hibernate will automatically create the new cancellation columns. No manual migration needed!

---

## 🌐 **Step 2: Open Browser** (10 seconds)

Navigate to:
```
http://localhost:8080
```

---

## 🔐 **Step 3: Login** (15 seconds)

Use these credentials:
```
Username: customer1
Password: pass123
```

Click **"Login"** button

---

## 📋 **Step 4: Go to My Policies** (10 seconds)

Click **"My Policies"** in the left sidebar

OR

Navigate directly to:
```
http://localhost:8080/customer/policies
```

---

## ❌ **Step 5: Cancel a Policy** (30 seconds)

1. Find a policy with **[Active]** status (green badge)

2. Click the red **"Cancel Policy"** button on that row

3. A modal window will pop up asking for confirmation

4. (Optional) Type a reason in the text box, for example:
   ```
   Testing the cancellation feature
   ```

5. Click **"Confirm Cancellation"** button

---

## ✅ **Step 6: Verify Success** (30 seconds)

You should see:

1. **Success Message** at the top:
   ```
   ✓ Policy cancelled successfully! Policy Number: POL-XXXX-X
   ```

2. **Policy List Updated:**
   - The cancelled policy now shows **[Cancelled]** badge (grey)
   - The "Cancel Policy" button is gone for that policy

3. **Click on the policy number** to view details

4. **You should see:**
   - Red alert box: "⚠ Policy Cancelled"
   - Cancellation Date: Today's date
   - Reason: Your entered reason (or default)

---

## 🎯 **Expected Results**

### ✅ **Success Indicators:**

- [x] Modal dialog appeared when clicking "Cancel Policy"
- [x] Success message shown after confirmation
- [x] Policy status changed from Active to Cancelled
- [x] Cancelled badge appears (grey color)
- [x] Cancel button no longer visible for cancelled policy
- [x] Policy details show cancellation information
- [x] Cancellation date is today's date
- [x] Reason is saved and displayed

---

## 🐛 **If Something Goes Wrong**

### Issue: "Can't find templates" error
**Fix:**
```bash
mvn clean compile
mvn spring-boot:run
```

### Issue: Database connection error
**Fix:**
1. Make sure MySQL is running
2. Check password in `src/main/resources/application.properties`

### Issue: No Active policies to test
**Fix:**
Login as different stakeholder and create a policy:
```
Login as: cse1 / pass123
Go to: Applications
Accept an application to create a policy
Then login back as customer1
```

---

## 📸 **Visual Guide**

### **Before Cancellation:**
```
My Policies Page:
┌──────────────────────────────────────────────────────┐
│ POL-2024-1 | Term | $1,200 | [Active]  | View | Cancel│  ← Active
│ POL-2024-2 | Whole| $2,500 | [Cancelled]| View       │  ← Already Cancelled
└──────────────────────────────────────────────────────┘
```

### **Click "Cancel Policy":**
```
Modal Appears:
┌───────────────────────────────┐
│ Cancel Policy            [X]  │
├───────────────────────────────┤
│ Are you sure you want to     │
│ cancel policy POL-2024-1?    │
│                               │
│ Reason for Cancellation:      │
│ ┌───────────────────────────┐│
│ │ Testing cancellation      ││  ← Type here
│ └───────────────────────────┘│
│                               │
│ [Close] [Confirm Cancellation]│  ← Click this
└───────────────────────────────┘
```

### **After Cancellation:**
```
My Policies Page:
┌──────────────────────────────────────────────────────┐
│ POL-2024-1 | Term | $1,200 | [Cancelled]| View       │  ← Changed!
│ POL-2024-2 | Whole| $2,500 | [Cancelled]| View       │
└──────────────────────────────────────────────────────┘

✓ Success: Policy cancelled successfully! Policy Number: POL-2024-1
```

### **View Details:**
```
Policy Details Page:
┌────────────────────────────────────────┐
│ Policy Information                     │
│ Status: [Cancelled] (red badge)        │
│                                        │
│ ┌────────────────────────────────────┐ │
│ │ ⚠ Policy Cancelled                 │ │  ← Red Alert Box
│ │ Cancellation Date: 2025-10-23      │ │
│ │ Reason: Testing cancellation       │ │
│ └────────────────────────────────────┘ │
└────────────────────────────────────────┘
```

---

## 💾 **Database Verification** (Optional)

To see the data in the database:

```sql
-- Open MySQL
mysql -u root -p

-- Select database
USE v1_16_thuli_life_insurance;

-- View cancelled policies
SELECT 
    policy_number AS 'Policy',
    policy_status AS 'Status',
    cancellation_date AS 'Cancelled On',
    cancellation_reason AS 'Reason'
FROM policies 
WHERE policy_status = 'Cancelled';
```

**Expected Output:**
```
+--------------+-----------+--------------+------------------------+
| Policy       | Status    | Cancelled On | Reason                 |
+--------------+-----------+--------------+------------------------+
| POL-2024-1   | Cancelled | 2025-10-23   | Testing cancellation   |
+--------------+-----------+--------------+------------------------+
```

---

## 🎓 **Additional Tests**

### Test 2: Cancel Without Reason
1. Click "Cancel Policy" on another Active policy
2. Leave the reason field **empty**
3. Click "Confirm Cancellation"
4. Check details - should show default reason:
   ```
   Reason: Customer requested cancellation
   ```

### Test 3: Try to Cancel Already Cancelled Policy
1. Find a Cancelled policy
2. Notice there's **no Cancel button** ✅
3. This is correct behavior!

### Test 4: Multiple Policies
1. Cancel several policies
2. All should show in Cancelled status
3. Each should have its own reason and date

---

## ⏱️ **Time to Complete Test**

- **Total Time:** 5 minutes
- **Step 1 (Start app):** 2 minutes
- **Step 2-4 (Login):** 35 seconds
- **Step 5 (Cancel):** 30 seconds
- **Step 6 (Verify):** 30 seconds
- **Database check:** 1 minute (optional)

---

## ✅ **Test Completed!**

If you saw:
- ✅ Modal dialog
- ✅ Success message
- ✅ Status changed to Cancelled
- ✅ Cancellation info displayed

**Congratulations! The feature is working perfectly!** 🎉

---

## 📚 **Learn More**

- **Full Guide:** See `POLICY_CANCELLATION_GUIDE.md`
- **Summary:** See `CUSTOMER_POLICY_CANCELLATION_SUMMARY.md`
- **All Features:** See `CRUD_OPERATIONS_VERIFICATION.md`

---

**Ready to test?** Just run `mvn spring-boot:run` and follow the steps above! 🚀

