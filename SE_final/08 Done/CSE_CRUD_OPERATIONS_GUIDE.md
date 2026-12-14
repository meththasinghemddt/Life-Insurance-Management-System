# Customer Service Executive (CSE) CRUD Operations Guide

## ✅ All CRUD Operations Implemented

### 1. **CREATE** - Create customer profiles and initial policy records

#### Create Customer Profiles
- **Location**: Sidebar → "Create Customer Profile"
- **URL**: `/cse/create-customer`
- **Controller**: `CseController.java` - Lines 53-75
- **Template**: `src/main/resources/templates/cse/create_customer.html`
- **Action**: Fill out the customer registration form and submit

#### Create Initial Policy Records
- **Location**: Sidebar → "Manage Applications" → View Application → "Accept Application"
- **URL**: `/cse/application/accept` (POST)
- **Controller**: `CseController.java` - Lines 101-130
- **Action**: Accept a pending application to create a policy

---

### 2. **READ** - Access customer information and policy details

#### View All Customers
- **Location**: Sidebar → "View Customers"
- **URL**: `/cse/customers`
- **Controller**: `CseController.java` - Lines 172-178
- **Template**: `src/main/resources/templates/cse/view_customers.html`
- **Action**: Browse all customer accounts

#### View Specific Customer Details
- **Location**: View Customers → Click "View Details" button
- **URL**: `/cse/customer/{id}`
- **Controller**: `CseController.java` - Lines 181-195
- **Template**: `src/main/resources/templates/cse/view_customer_detail.html`
- **Shows**: Customer info, policies, applications, and allows editing

#### View Policy Details
- **Location**: Customer Details → Click "View" on any policy
- **URL**: `/cse/policy/{id}`
- **Controller**: `CseController.java` - Lines 238-248
- **Template**: `src/main/resources/templates/cse/view_policy_detail.html`
- **Shows**: Policy information, payment history, related application

#### View Applications
- **Location**: Sidebar → "Manage Applications"
- **URL**: `/cse/applications`
- **Controller**: `CseController.java` - Lines 47-51
- **Template**: `src/main/resources/templates/cse/view_applications.html`

---

### 3. **UPDATE** - Update customer information and policy status

#### Update Customer Information (Direct Update)
- **Location**: View Customer Details → Click "Edit Customer Information" button
- **URL**: `/cse/customer/update` (POST)
- **Controller**: `CseController.java` - Lines 198-227
- **Action**: Edit customer details in the modal and save

#### Approve Customer Updates (Review Updates)
- **Location**: Sidebar → "Review Customer Updates" → Click "Approve"
- **URL**: `/cse/review-updates/approve/{id}`
- **Controller**: `CseController.java` - Lines 138-143
- **Template**: `src/main/resources/templates/cse/review_updates.html`
- **Action**: Approve customer-initiated profile changes

#### Reject Customer Updates
- **Location**: Sidebar → "Review Customer Updates" → Click "Reject"
- **URL**: `/cse/review-updates/reject/{id}`
- **Controller**: `CseController.java` - Lines 230-235
- **Action**: Reject customer-initiated profile changes

#### Update Application Status
- **Location**: Manage Applications → View Application → Change status
- **URL**: `/cse/application/updateStatus` (POST)
- **Controller**: `CseController.java` - Lines 88-99
- **Action**: Update the status of an application

---

### 4. **DELETE** - Archive resolved customer inquiries (Claims)

#### Archive Claims
- **Location**: Sidebar → "Manage Claims" → Click "Archive" (visible only for Paid/Rejected claims)
- **URL**: `/cse/claim/archive/{id}`
- **Controller**: `CseController.java` - Lines 164-169
- **Service**: `ClaimService.java` - Lines 38-44
- **Template**: `src/main/resources/templates/cse/view_claims.html`
- **Condition**: Only Paid or Rejected claims can be archived
- **Action**: Click the "Archive" button next to a resolved claim

---

## 📍 How to Find Archive Claims

The archive claims functionality is located in:

1. **Navigate**: Log in as CSE → Sidebar → "Manage Claims"
2. **Look for**: Claims with status **"Paid"** or **"Rejected"**
3. **Button**: You'll see an **"Archive"** button next to these claims
4. **Action**: Click "Archive" → Confirm → Claim status changes to "Archived"

**Note**: 
- Only **Paid** or **Rejected** claims show the Archive button
- **Filed** claims show "Forward to SIA" button
- Other statuses (PendingSIA, Approved) show "In Process" badge

---

## 🔄 Complete CSE Workflow

### Workflow 1: New Customer Creation
1. Sidebar → "Create Customer Profile"
2. Fill out customer information
3. Submit → Customer account created ✅

### Workflow 2: Customer Information Update
1. Sidebar → "View Customers"
2. Click "View Details" on a customer
3. Click "Edit Customer Information"
4. Update details in modal → Save ✅

### Workflow 3: Review Customer Updates
1. Sidebar → "Review Customer Updates"
2. See pending updates from customers
3. Click "Approve" ✅ or "Reject" ✅

### Workflow 4: Application Management
1. Sidebar → "Manage Applications"
2. View application list
3. Click application to see details
4. Accept application → Creates policy ✅
5. Or update application status ✅

### Workflow 5: Claim Management
1. Sidebar → "Manage Claims"
2. View all claims
3. For **Filed** claims → "Forward to SIA" ✅
4. For **Paid/Rejected** claims → "Archive" ✅

---

## 🎯 Quick Reference

| CRUD Operation | Primary URL | Action |
|---------------|-------------|---------|
| **Create Customer** | `/cse/create-customer` | Create new customer profile |
| **View Customers** | `/cse/customers` | See all customers |
| **View Customer Detail** | `/cse/customer/{id}` | See specific customer info |
| **Update Customer** | `/cse/customer/update` | Edit customer information |
| **Approve Updates** | `/cse/review-updates/approve/{id}` | Approve customer changes |
| **Reject Updates** | `/cse/review-updates/reject/{id}` | Reject customer changes |
| **Archive Claims** | `/cse/claim/archive/{id}` | Archive resolved claims |
| **View Policy** | `/cse/policy/{id}` | View policy details |

---

## ✅ All CSE CRUDs Are Working!

All CRUD operations for Customer Service Executive are fully implemented and functional:
- ✅ **Create**: Customer profiles and policies
- ✅ **Read**: Customers, applications, policies, claims
- ✅ **Update**: Customer info, application status, review updates
- ✅ **Delete/Archive**: Resolved claims

The whitelabel errors should now be resolved after clean compile!

