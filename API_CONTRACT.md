# API Contract - Student Management System

## Overview
This document defines the REST API contract for the Student Management Information System.

## Base URL
- Development: `http://localhost:3001/api`
- Production: TBD

## Resources

### 1. Students Resource (`/students`)
### 2. Courses Resource (`/courses`)

---

## Students Endpoints

### GET /api/students
Get all students

**Response: 200 OK**
```json
[
  {
    "id": "1",
    "firstName": "John",
    "lastName": "Doe",
    "email": "john.doe@university.edu",
    "studentId": "STU001",
    "enrollmentDate": "2024-09-01T00:00:00.000Z",
    "major": "Computer Science",
    "gpa": 3.75
  }
]
```

### GET /api/students/:id
Get a specific student by ID

**Response: 200 OK**
```json
{
  "id": "1",
  "firstName": "John",
  "lastName": "Doe",
  "email": "john.doe@university.edu",
  "studentId": "STU001",
  "enrollmentDate": "2024-09-01T00:00:00.000Z",
  "major": "Computer Science",
  "gpa": 3.75
}
```

**Response: 404 Not Found**
```json
{
  "error": "Student not found"
}
```

### POST /api/students
Create a new student

**Request Body:**
```json
{
  "firstName": "Jane",
  "lastName": "Smith",
  "email": "jane.smith@university.edu",
  "studentId": "STU002",
  "enrollmentDate": "2024-09-01",
  "major": "Mathematics",
  "gpa": 3.90
}
```

**Response: 201 Created**
```json
{
  "id": "2",
  "firstName": "Jane",
  "lastName": "Smith",
  "email": "jane.smith@university.edu",
  "studentId": "STU002",
  "enrollmentDate": "2024-09-01T00:00:00.000Z",
  "major": "Mathematics",
  "gpa": 3.90
}
```

**Response: 400 Bad Request**
```json
{
  "error": "Validation failed",
  "details": [
    "Email is required",
    "GPA must be between 0 and 4.0"
  ]
}
```

### PUT /api/students/:id
Update an existing student

**Request Body:**
```json
{
  "firstName": "John",
  "lastName": "Doe",
  "email": "john.updated@university.edu",
  "studentId": "STU001",
  "enrollmentDate": "2024-09-01",
  "major": "Computer Science",
  "gpa": 3.85
}
```

**Response: 200 OK**
```json
{
  "id": "1",
  "firstName": "John",
  "lastName": "Doe",
  "email": "john.updated@university.edu",
  "studentId": "STU001",
  "enrollmentDate": "2024-09-01T00:00:00.000Z",
  "major": "Computer Science",
  "gpa": 3.85
}
```

**Response: 404 Not Found**
```json
{
  "error": "Student not found"
}
```

### DELETE /api/students/:id
Delete a student

**Response: 204 No Content**

**Response: 404 Not Found**
```json
{
  "error": "Student not found"
}
```

---

## Courses Endpoints

### GET /api/courses
Get all courses

**Response: 200 OK**
```json
[
  {
    "id": "1",
    "courseCode": "CS101",
    "courseName": "Introduction to Programming",
    "instructor": "Dr. Smith",
    "credits": 3,
    "semester": "Fall 2024",
    "capacity": 30,
    "enrolled": 25
  }
]
```

### GET /api/courses/:id
Get a specific course by ID

**Response: 200 OK**
```json
{
  "id": "1",
  "courseCode": "CS101",
  "courseName": "Introduction to Programming",
  "instructor": "Dr. Smith",
  "credits": 3,
  "semester": "Fall 2024",
  "capacity": 30,
  "enrolled": 25
}
```

**Response: 404 Not Found**
```json
{
  "error": "Course not found"
}
```

### POST /api/courses
Create a new course

**Request Body:**
```json
{
  "courseCode": "MATH201",
  "courseName": "Calculus II",
  "instructor": "Dr. Johnson",
  "credits": 4,
  "semester": "Spring 2025",
  "capacity": 35,
  "enrolled": 0
}
```

**Response: 201 Created**
```json
{
  "id": "2",
  "courseCode": "MATH201",
  "courseName": "Calculus II",
  "instructor": "Dr. Johnson",
  "credits": 4,
  "semester": "Spring 2025",
  "capacity": 35,
  "enrolled": 0
}
```

**Response: 400 Bad Request**
```json
{
  "error": "Validation failed",
  "details": [
    "Course code is required",
    "Credits must be a positive number"
  ]
}
```

### PUT /api/courses/:id
Update an existing course

**Request Body:**
```json
{
  "courseCode": "CS101",
  "courseName": "Introduction to Programming",
  "instructor": "Dr. Smith",
  "credits": 3,
  "semester": "Fall 2024",
  "capacity": 30,
  "enrolled": 28
}
```

**Response: 200 OK**
```json
{
  "id": "1",
  "courseCode": "CS101",
  "courseName": "Introduction to Programming",
  "instructor": "Dr. Smith",
  "credits": 3,
  "semester": "Fall 2024",
  "capacity": 30,
  "enrolled": 28
}
```

### DELETE /api/courses/:id
Delete a course

**Response: 204 No Content**

**Response: 404 Not Found**
```json
{
  "error": "Course not found"
}
```

---

## HTTP Status Codes

- **200 OK**: Request succeeded
- **201 Created**: Resource created successfully
- **204 No Content**: Resource deleted successfully
- **400 Bad Request**: Invalid input or validation error
- **404 Not Found**: Resource not found
- **500 Internal Server Error**: Server error

## Error Response Format

All errors follow this structure:
```json
{
  "error": "Error message",
  "details": ["Optional array of detailed error messages"]
}
```

## Authentication

Basic authentication will be implemented in future iterations.
Current version: No authentication required.

## CORS Policy

- Allowed Origins: `http://localhost:3000`, `http://localhost:5173`
- Allowed Methods: GET, POST, PUT, DELETE, OPTIONS
- Allowed Headers: Content-Type, Authorization

