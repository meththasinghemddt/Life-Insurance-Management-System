# 📍 Where to Archive Claims - Quick Visual Guide

## Step-by-Step Instructions

### Step 1: Login as Customer Service Executive
```
Navigate to: http://localhost:8080
Login with CSE credentials
```

### Step 2: Access Claims Management
```
Look at the LEFT SIDEBAR
Click on: "Manage Claims" (icon: 📄)
URL will be: /cse/claims
```

### Step 3: Identify Archivable Claims
```
In the claims table, look for claims with these statuses:
✅ "Paid" (green badge)
✅ "Rejected" (gray badge)

These are the ONLY claims that can be archived!
```

### Step 4: Archive the Claim
```
In the "Actions" column, you'll see:
- For Paid/Rejected claims: [Archive] button (gray)
- For Filed claims: [Forward to SIA] button (blue)
- For other statuses: "In Process" badge

Click the [Archive] button
Confirm in the popup dialog
✅ Claim status changes to "Archived"
```

---

## What You'll See on the Screen

### Claims Table Layout:
```
┌─────────────┬────────────────┬────────────┬──────────────┬─────────────┬─────────────────┐
│ Claim ID    │ Policy Number  │ Claim Type │ Status       │ Filing Date │ Actions         │
├─────────────┼────────────────┼────────────┼──────────────┼─────────────┼─────────────────┤
│ 1           │ POL-001        │ Death      │ Filed        │ 2024-01-15  │ [Forward to SIA]│
│ 2           │ POL-002        │ Medical    │ PendingSIA   │ 2024-01-16  │ In Process      │
│ 3           │ POL-003        │ Death      │ Paid         │ 2024-01-10  │ [Archive] ✅     │
│ 4           │ POL-004        │ Accident   │ Rejected     │ 2024-01-12  │ [Archive] ✅     │
└─────────────┴────────────────┴────────────┴──────────────┴─────────────┴─────────────────┘
```

---

## Archive Button Appearance

### What the Archive Button Looks Like:
- **Color**: Light gray/secondary color
- **Icon**: 📦 Archive icon
- **Text**: "Archive"
- **Location**: Actions column (last column)
- **Only visible for**: Claims with status "Paid" or "Rejected"

---

## Why You Might Not See the Archive Button

### Reason 1: Claim Status is Wrong
❌ **Filed** - Shows "Forward to SIA" instead  
❌ **PendingSIA** - Shows "In Process" badge  
❌ **Approved** - Shows "In Process" badge  
✅ **Paid** - Shows "Archive" button  
✅ **Rejected** - Shows "Archive" button  

### Reason 2: No Claims with Paid/Rejected Status
If all your claims are still being processed, you won't see any Archive buttons yet.

**Solution**: 
1. Have SIA process some claims (approve/reject)
2. For approved claims, have FO process the payout (mark as Paid)
3. Return to CSE claims page → Archive button will appear

---

## Complete Claim Lifecycle

```
1. Customer Files Claim
   ↓
2. CSE Forwards to SIA [Status: PendingSIA]
   ↓
3. SIA Reviews and Approves/Rejects
   ↓
4a. If Approved → FO Processes Payout [Status: Paid]
   ↓
   CSE Archives Claim ✅ [Status: Archived]

4b. If Rejected [Status: Rejected]
   ↓
   CSE Archives Claim ✅ [Status: Archived]
```

---

## Code Reference

### Controller Method (CseController.java)
```java
// Line 164-169
@GetMapping("/claim/archive/{id}")
public String archiveClaim(@PathVariable int id, RedirectAttributes redirectAttributes) {
    claimService.archiveClaim(id);
    redirectAttributes.addFlashAttribute("success", "Claim archived successfully!");
    return "redirect:/cse/claims";
}
```

### Service Method (ClaimService.java)
```java
// Line 38-44
public void archiveClaim(int id) {
    Claim claim = getClaimById(id);
    if (claim != null && (claim.getClaimStatus() == Claim.ClaimStatus.Paid || 
                          claim.getClaimStatus() == Claim.ClaimStatus.Rejected)) {
        claim.setClaimStatus(Claim.ClaimStatus.Archived);
        claimRepository.save(claim);
    }
}
```

### Template (view_claims.html)
```html
<!-- Line 57-62 -->
<a th:if="${claim.claimStatus.name() == 'Paid' || claim.claimStatus.name() == 'Rejected'}" 
   th:href="@{/cse/claim/archive/{id}(id=${claim.claimId})}" 
   class="btn btn-sm btn-outline-secondary"
   onclick="return confirm('Are you sure you want to archive this claim?');">
    <i class="fas fa-archive"></i> Archive
</a>
```

---

## Testing Archive Functionality

### Quick Test Scenario:
```sql
-- 1. Check current claim statuses
SELECT claim_id, claim_status FROM claims;

-- 2. Manually update a claim to Paid for testing
UPDATE claims SET claim_status = 'Paid' WHERE claim_id = 1;

-- 3. Now login to CSE and you'll see Archive button for claim 1
```

### Or Test Through UI:
```
1. Login as Customer → File a claim
2. Login as CSE → Forward claim to SIA
3. Login as SIA → Approve claim
4. Login as FO → Process payout (mark as Paid)
5. Login as CSE → Navigate to Manage Claims → Archive button appears! ✅
```

---

## Success Message

After archiving, you'll see:
```
✅ Claim archived successfully!
```

The claim will:
- Status changes to "Archived"
- Remains in the database
- Archive button disappears (already archived)

---

## Summary

🎯 **Location**: Sidebar → "Manage Claims"  
🎯 **Button**: "Archive" (gray button with archive icon)  
🎯 **Appears for**: Claims with status "Paid" or "Rejected"  
🎯 **Action**: Click → Confirm → Status changes to "Archived"  
🎯 **Purpose**: Archive resolved customer inquiries (DELETE CRUD for CSE)

---

**This completes the "Delete: Archive resolved customer inquiries" CRUD operation for CSE!** ✅

