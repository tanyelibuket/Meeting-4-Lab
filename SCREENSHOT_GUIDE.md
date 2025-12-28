# How to Take Screenshots for Submission

This guide helps you capture screenshots to demonstrate your working application.

## Required Screenshots

### 1. Backend Running
**File:** `screenshots/1-backend-running.png`

**Steps:**
1. Start backend server: `npm run dev` in backend folder
2. Capture terminal showing:
   - "Server is running on http://localhost:3001"
   - API endpoints listed

---

### 2. Frontend Running
**File:** `screenshots/2-frontend-running.png`

**Steps:**
1. Start frontend: `npm run dev` in frontend folder
2. Capture terminal showing Vite server running

---

### 3. Students Page - Initial View
**File:** `screenshots/3-students-initial.png`

**Steps:**
1. Open http://localhost:3000
2. Capture the students table with sample data

**Should show:**
- Header with title
- Students tab active
- Table with at least 3 students
- Edit and Delete buttons

---

### 4. Add Student Form
**File:** `screenshots/4-add-student-form.png`

**Steps:**
1. Click "Add Student" button
2. Capture the modal form (don't fill it yet)

**Should show:**
- Modal overlay
- All form fields (First Name, Last Name, Email, etc.)
- Create and Cancel buttons

---

### 5. Add Student - Success
**File:** `screenshots/5-add-student-success.png`

**Steps:**
1. Fill the form with new student data:
   - First Name: Emma
   - Last Name: Davis
   - Email: emma.davis@university.edu
   - Student ID: STU500
   - Enrollment Date: 2024-01-15
   - Major: Biology
   - GPA: 3.85
2. Click Create
3. Capture showing:
   - Success message
   - New student in table

---

### 6. Edit Student Form
**File:** `screenshots/6-edit-student-form.png`

**Steps:**
1. Click Edit on any student
2. Capture the form pre-filled with data

**Should show:**
- Form with existing data loaded
- "Edit Student" title
- Update button

---

### 7. Edit Student - Success
**File:** `screenshots/7-edit-student-success.png`

**Steps:**
1. Change GPA to 4.0
2. Click Update
3. Capture showing updated GPA in table

---

### 8. Delete Confirmation
**File:** `screenshots/8-delete-confirmation.png`

**Steps:**
1. Click Delete on any student
2. Capture the browser confirmation dialog

---

### 9. Courses Page
**File:** `screenshots/9-courses-page.png`

**Steps:**
1. Click "Courses" tab
2. Capture the courses table

**Should show:**
- Courses tab active
- Table with course data
- All columns visible

---

### 10. Add Course Success
**File:** `screenshots/10-add-course-success.png`

**Steps:**
1. Click "Add Course"
2. Fill form:
   - Course Code: BIO301
   - Course Name: Molecular Biology
   - Instructor: Dr. Chen
   - Credits: 4
   - Semester: Spring 2025
   - Capacity: 30
   - Enrolled: 0
3. Create and capture success

---

### 11. Validation Error
**File:** `screenshots/11-validation-error.png`

**Steps:**
1. Click "Add Student"
2. Enter invalid email: "test"
3. Try to submit
4. Capture browser validation message

---

### 12. API Test Results
**File:** `screenshots/12-api-test-results.png`

**Steps:**
1. Run: `npm test` in backend folder
2. Capture terminal showing all tests passing

**Should show:**
- All test scenarios
- ✅ Status codes
- Successful API calls

---

### 13. Browser DevTools - Network Tab
**File:** `screenshots/13-network-tab.png`

**Steps:**
1. Open browser DevTools (F12)
2. Go to Network tab
3. Click "Students" tab to trigger API call
4. Capture showing:
   - GET request to /api/students
   - Status 200
   - Response data

---

### 14. Browser DevTools - Response
**File:** `screenshots/14-api-response.png`

**Steps:**
1. In Network tab, click on the /api/students request
2. Go to Response or Preview tab
3. Capture showing JSON array of students

---

### 15. Postman Test (Optional)
**File:** `screenshots/15-postman-test.png`

**Steps:**
1. Open Postman
2. Send GET request to http://localhost:3001/api/students
3. Capture showing:
   - Request details
   - Status 200
   - Response body

---

### 16. Create Student via Postman (Optional)
**File:** `screenshots/16-postman-create.png`

**Steps:**
1. POST request to http://localhost:3001/api/students
2. Add JSON body from API_CONTRACT.md
3. Capture response with Status 201

---

### 17. Validation Error - Backend
**File:** `screenshots/17-validation-backend.png`

**Steps:**
1. In Postman, POST to /api/students with incomplete data
2. Capture Status 400 and validation error details

---

### 18. Mobile Responsive View
**File:** `screenshots/18-mobile-view.png`

**Steps:**
1. Open browser DevTools
2. Toggle device toolbar (Ctrl+Shift+M)
3. Select iPhone or similar
4. Capture responsive layout

---

### 19. Error Notification
**File:** `screenshots/19-error-notification.png`

**Steps:**
1. Stop backend server
2. Try to add a student in frontend
3. Capture error message displayed

---

### 20. Complete Application
**File:** `screenshots/20-complete-app.png`

**Steps:**
1. Full browser view of application
2. Show both tabs and all features
3. Optional: Take a video screen recording

---

## Screenshot Tips

### Windows
- **Full Screen:** `Windows + Print Screen`
- **Snipping Tool:** `Windows + Shift + S`
- **Saved to:** Pictures/Screenshots

### Mac
- **Full Screen:** `Cmd + Shift + 3`
- **Selection:** `Cmd + Shift + 4`
- **Saved to:** Desktop

### Browser DevTools
- **Open:** `F12` or `Ctrl+Shift+I` (Windows) / `Cmd+Option+I` (Mac)
- **Device Mode:** `Ctrl+Shift+M` (Windows) / `Cmd+Shift+M` (Mac)

### Best Practices
1. ✅ Use high resolution
2. ✅ Capture relevant information
3. ✅ Avoid sensitive data
4. ✅ Clear and focused
5. ✅ Good lighting/contrast
6. ✅ Name files descriptively

## Creating a Screenshot Folder

```bash
mkdir screenshots
```

## Optional: Screen Recording

### Windows
- **Xbox Game Bar:** `Windows + G`
- Record desktop activity

### Mac
- **QuickTime:** Screen Recording feature
- `Cmd + Shift + 5` (macOS Mojave+)

### Browser Extension
- Loom
- Screencastify

---

## Submission Checklist

- [ ] All 20 screenshots captured
- [ ] Screenshots are clear and readable
- [ ] File names match the guide
- [ ] Screenshots show working features
- [ ] Both frontend and backend demonstrated
- [ ] API testing shown
- [ ] Error handling demonstrated
- [ ] Validation working shown

---

## Alternative: Video Recording

Instead of 20 screenshots, you can create:

**One 5-10 minute video showing:**
1. Starting both servers
2. Navigating the application
3. Performing all CRUD operations
4. Showing validation
5. Running tests
6. Demonstrating API calls

Upload to:
- YouTube (unlisted)
- Google Drive
- OneDrive
- Vimeo

---

**Good luck with your submission! 🎓**

