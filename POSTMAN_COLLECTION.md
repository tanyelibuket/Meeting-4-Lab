# Postman Collection for Student Management System API

Use this collection to test the API endpoints.

## Setup

1. Import this collection into Postman
2. Set base URL: `http://localhost:3001/api`
3. Run the requests in order for best results

## Collection Structure

### Folder: Students

#### 1. GET All Students
```
Method: GET
URL: {{baseURL}}/students
Expected: 200 OK, Array of students
```

#### 2. GET Student by ID
```
Method: GET
URL: {{baseURL}}/students/1
Expected: 200 OK, Single student object
```

#### 3. CREATE Student
```
Method: POST
URL: {{baseURL}}/students
Headers: Content-Type: application/json
Body (raw JSON):
{
  "firstName": "Alice",
  "lastName": "Williams",
  "email": "alice.williams@university.edu",
  "studentId": "STU999",
  "enrollmentDate": "2024-01-15",
  "major": "Engineering",
  "gpa": 3.80
}
Expected: 201 Created
```

#### 4. UPDATE Student
```
Method: PUT
URL: {{baseURL}}/students/1
Headers: Content-Type: application/json
Body (raw JSON):
{
  "firstName": "John",
  "lastName": "Doe",
  "email": "john.updated@university.edu",
  "studentId": "STU001",
  "enrollmentDate": "2024-09-01",
  "major": "Computer Science",
  "gpa": 3.95
}
Expected: 200 OK
```

#### 5. DELETE Student
```
Method: DELETE
URL: {{baseURL}}/students/1
Expected: 204 No Content
```

#### 6. CREATE Student - Validation Error
```
Method: POST
URL: {{baseURL}}/students
Headers: Content-Type: application/json
Body (raw JSON):
{
  "firstName": "Test"
}
Expected: 400 Bad Request with validation errors
```

#### 7. GET Student - Not Found
```
Method: GET
URL: {{baseURL}}/students/99999
Expected: 404 Not Found
```

### Folder: Courses

#### 8. GET All Courses
```
Method: GET
URL: {{baseURL}}/courses
Expected: 200 OK, Array of courses
```

#### 9. GET Course by ID
```
Method: GET
URL: {{baseURL}}/courses/1
Expected: 200 OK, Single course object
```

#### 10. CREATE Course
```
Method: POST
URL: {{baseURL}}/courses
Headers: Content-Type: application/json
Body (raw JSON):
{
  "courseCode": "MATH301",
  "courseName": "Linear Algebra",
  "instructor": "Dr. Martinez",
  "credits": 3,
  "semester": "Spring 2025",
  "capacity": 35,
  "enrolled": 0
}
Expected: 201 Created
```

#### 11. UPDATE Course
```
Method: PUT
URL: {{baseURL}}/courses/1
Headers: Content-Type: application/json
Body (raw JSON):
{
  "courseCode": "CS101",
  "courseName": "Introduction to Programming",
  "instructor": "Dr. Smith",
  "credits": 3,
  "semester": "Fall 2024",
  "capacity": 30,
  "enrolled": 28
}
Expected: 200 OK
```

#### 12. DELETE Course
```
Method: DELETE
URL: {{baseURL}}/courses/1
Expected: 204 No Content
```

## Environment Variables

Create an environment in Postman with:

```
Variable: baseURL
Value: http://localhost:3001/api
```

## Testing Tips

1. Start with GET requests to see existing data
2. Test POST to create new records
3. Use the returned ID for PUT and DELETE tests
4. Test validation by sending incomplete data
5. Test 404 by using non-existent IDs

## Expected Responses

### Success Response (200, 201)
```json
{
  "id": 1,
  "firstName": "John",
  "lastName": "Doe",
  ...
}
```

### Validation Error (400)
```json
{
  "error": "Validation failed",
  "details": [
    "Email is required",
    "GPA must be between 0 and 4.0"
  ]
}
```

### Not Found (404)
```json
{
  "error": "Student not found"
}
```

### No Content (204)
Empty response body

