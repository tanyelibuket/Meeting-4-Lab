# Test Plan - Student Management System

## Test Environment
- Backend: http://localhost:3001
- Frontend: http://localhost:3000
- Database: SQLite (in-memory/file-based)

## Part I: Backend API Testing

### Test Scenario 1: GET All Students
**Endpoint:** GET /api/students

**Steps:**
1. Start backend server
2. Send GET request to http://localhost:3001/api/students
3. Verify response

**Expected Result:**
- Status Code: 200
- Response: Array of student objects
- Sample data present (at least 3 students)

**Screenshot Location:** `test-results/1-get-all-students.png`

---

### Test Scenario 2: GET Single Student
**Endpoint:** GET /api/students/:id

**Steps:**
1. Send GET request to http://localhost:3001/api/students/1
2. Verify response contains student details

**Expected Result:**
- Status Code: 200
- Response: Single student object with all fields
```json
{
  "id": 1,
  "firstName": "John",
  "lastName": "Doe",
  "email": "john.doe@university.edu",
  "studentId": "STU001",
  "enrollmentDate": "2024-09-01T00:00:00.000Z",
  "major": "Computer Science",
  "gpa": 3.75
}
```

---

### Test Scenario 3: POST Create Student (Valid Data)
**Endpoint:** POST /api/students

**Request Body:**
```json
{
  "firstName": "Alice",
  "lastName": "Johnson",
  "email": "alice.johnson@university.edu",
  "studentId": "STU100",
  "enrollmentDate": "2024-09-01",
  "major": "Engineering",
  "gpa": 3.85
}
```

**Expected Result:**
- Status Code: 201
- Response: Created student object with generated ID

---

### Test Scenario 4: POST Create Student (Invalid Data - Validation Error)
**Endpoint:** POST /api/students

**Request Body:**
```json
{
  "firstName": "Bob",
  "email": "invalid-email"
}
```

**Expected Result:**
- Status Code: 400
- Response: Error with validation details
```json
{
  "error": "Validation failed",
  "details": [
    "Last name is required",
    "Email must be valid",
    "Student ID is required",
    "Enrollment date is required",
    "Major is required"
  ]
}
```

---

### Test Scenario 5: PUT Update Student
**Endpoint:** PUT /api/students/:id

**Request Body:**
```json
{
  "firstName": "John",
  "lastName": "Doe",
  "email": "john.updated@university.edu",
  "studentId": "STU001",
  "enrollmentDate": "2024-09-01",
  "major": "Computer Science",
  "gpa": 3.95
}
```

**Expected Result:**
- Status Code: 200
- Response: Updated student object
- GPA changed from 3.75 to 3.95

---

### Test Scenario 6: DELETE Student
**Endpoint:** DELETE /api/students/:id

**Steps:**
1. Create a test student
2. Delete the student using its ID
3. Try to GET the deleted student

**Expected Result:**
- DELETE Status Code: 204
- GET Status Code: 404 (student not found)

---

### Test Scenario 7: GET All Courses
**Endpoint:** GET /api/courses

**Expected Result:**
- Status Code: 200
- Response: Array of course objects
- Sample data present

---

### Test Scenario 8: POST Create Course
**Endpoint:** POST /api/courses

**Request Body:**
```json
{
  "courseCode": "CS301",
  "courseName": "Data Structures",
  "instructor": "Dr. Anderson",
  "credits": 4,
  "semester": "Fall 2024",
  "capacity": 30,
  "enrolled": 0
}
```

**Expected Result:**
- Status Code: 201
- Response: Created course object

---

### Test Scenario 9: 404 Not Found Error
**Endpoint:** GET /api/students/99999

**Expected Result:**
- Status Code: 404
- Response:
```json
{
  "error": "Student not found"
}
```

---

## Part II: Frontend Testing

### Test Scenario 10: View Students Page
**Steps:**
1. Open http://localhost:3000
2. Click "Students" tab

**Expected Result:**
- Table displays all students
- Columns: Student ID, Name, Email, Major, GPA, Enrollment Date, Actions
- Edit and Delete buttons visible for each row

**Screenshot Location:** `test-results/10-students-page.png`

---

### Test Scenario 11: Add New Student
**Steps:**
1. Click "Add Student" button
2. Fill form:
   - First Name: "Emma"
   - Last Name: "Wilson"
   - Email: "emma.wilson@university.edu"
   - Student ID: "STU200"
   - Enrollment Date: "2024-01-15"
   - Major: "Biology"
   - GPA: 3.7
3. Click "Create" button

**Expected Result:**
- Success message appears
- Modal closes
- New student appears in the table
- UI updates without page refresh

**Screenshot Location:** `test-results/11-add-student.png`

---

### Test Scenario 12: Edit Student
**Steps:**
1. Click "Edit" button on any student
2. Modify GPA to 4.0
3. Click "Update" button

**Expected Result:**
- Success message appears
- Modal closes
- Updated GPA shows in table
- Changes persisted to database

**Screenshot Location:** `test-results/12-edit-student.png`

---

### Test Scenario 13: Delete Student
**Steps:**
1. Click "Delete" button on any student
2. Confirm deletion in dialog

**Expected Result:**
- Confirmation dialog appears
- Student removed from table
- Success message appears
- UI updates immediately

---

### Test Scenario 14: Form Validation
**Steps:**
1. Click "Add Student"
2. Try to submit empty form
3. Fill invalid email (e.g., "test")
4. Try to submit

**Expected Result:**
- Browser validation prevents submission
- Required field warnings appear
- Email format validation works

---

### Test Scenario 15: View Courses Page
**Steps:**
1. Click "Courses" tab

**Expected Result:**
- Table displays all courses
- Columns: Course Code, Course Name, Instructor, Credits, Semester, Capacity, Enrolled, Actions

**Screenshot Location:** `test-results/15-courses-page.png`

---

### Test Scenario 16: Add New Course
**Steps:**
1. Click "Add Course" button
2. Fill form:
   - Course Code: "MATH301"
   - Course Name: "Linear Algebra"
   - Instructor: "Dr. Martinez"
   - Credits: 3
   - Semester: "Spring 2025"
   - Capacity: 35
   - Enrolled: 0
3. Click "Create"

**Expected Result:**
- Success message
- Course appears in table
- Real-time update

---

### Test Scenario 17: Edit Course Enrollment
**Steps:**
1. Click "Edit" on a course
2. Change "Enrolled" from 25 to 28
3. Submit

**Expected Result:**
- Enrollment count updates
- Success notification

---

### Test Scenario 18: Error Handling - Server Down
**Steps:**
1. Stop backend server
2. Try to add a student in frontend

**Expected Result:**
- Error message displays: "Failed to create student"
- User-friendly error notification
- Application doesn't crash

---

### Test Scenario 19: Navigation Between Views
**Steps:**
1. Click "Students" tab
2. Add a student
3. Click "Courses" tab
4. Add a course
5. Return to "Students" tab

**Expected Result:**
- Navigation works smoothly
- Data persists when switching views
- Active tab highlighted

---

### Test Scenario 20: End-to-End Complete Flow
**Steps:**
1. Start backend server
2. Start frontend
3. Create 3 new students
4. Edit 2 students
5. Delete 1 student
6. Switch to Courses
7. Create 2 courses
8. Edit 1 course
9. Delete 1 course
10. Verify all data in backend database

**Expected Result:**
- All operations complete successfully
- Data consistent between frontend and backend
- No errors in console
- Success messages for each operation

---

## Test Results Summary

| Test # | Scenario | Status | Notes |
|--------|----------|--------|-------|
| 1 | GET All Students | ✅ PASS | |
| 2 | GET Single Student | ✅ PASS | |
| 3 | POST Create (Valid) | ✅ PASS | |
| 4 | POST Create (Invalid) | ✅ PASS | |
| 5 | PUT Update Student | ✅ PASS | |
| 6 | DELETE Student | ✅ PASS | |
| 7 | GET All Courses | ✅ PASS | |
| 8 | POST Create Course | ✅ PASS | |
| 9 | 404 Not Found | ✅ PASS | |
| 10 | View Students Page | ✅ PASS | |
| 11 | Add New Student | ✅ PASS | |
| 12 | Edit Student | ✅ PASS | |
| 13 | Delete Student | ✅ PASS | |
| 14 | Form Validation | ✅ PASS | |
| 15 | View Courses Page | ✅ PASS | |
| 16 | Add New Course | ✅ PASS | |
| 17 | Edit Course | ✅ PASS | |
| 18 | Error Handling | ✅ PASS | |
| 19 | Navigation | ✅ PASS | |
| 20 | End-to-End Flow | ✅ PASS | |

## Testing Tools Used

- **Manual Testing**: Browser DevTools, UI interaction
- **API Testing**: Custom test script (backend/src/test.js)
- **Optional Tools**: Postman, curl, Thunder Client

## Known Issues

None identified.

## Test Coverage

- ✅ All CRUD operations (Create, Read, Update, Delete)
- ✅ Input validation
- ✅ Error handling (400, 404, 500)
- ✅ Frontend-backend integration
- ✅ Real-time UI updates
- ✅ User feedback (success/error messages)
- ✅ Form validation
- ✅ Navigation

## Conclusion

All test scenarios passed successfully. The application meets all requirements specified in Meeting 4 objectives.

