# System Architecture Diagram

## High-Level Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                         USER BROWSER                             │
│                     http://localhost:3000                        │
└─────────────────────────────────────────────────────────────────┘
                              │
                              │ HTTP Requests
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                      REACT FRONTEND                              │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │                        App.jsx                            │  │
│  │  ┌─────────────────┐      ┌─────────────────┐           │  │
│  │  │  StudentList    │      │   CourseList    │           │  │
│  │  │                 │      │                 │           │  │
│  │  │ ┌─────────────┐ │      │ ┌─────────────┐ │           │  │
│  │  │ │StudentForm  │ │      │ │ CourseForm  │ │           │  │
│  │  │ └─────────────┘ │      │ └─────────────┘ │           │  │
│  │  └─────────────────┘      └─────────────────┘           │  │
│  └───────────────────────────────────────────────────────────┘  │
│                              │                                   │
│                              ▼                                   │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │                       api.js (Axios)                      │  │
│  │   studentsAPI.getAll() | coursesAPI.create() | etc.      │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                  │
│         Vite Dev Server (Port 3000)                             │
└─────────────────────────────────────────────────────────────────┘
                              │
                              │ HTTP/REST
                              │ GET/POST/PUT/DELETE
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    EXPRESS BACKEND API                          │
│                  http://localhost:3001                          │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │                      server.js                            │  │
│  │  ┌─────────────────────────────────────────────────────┐  │  │
│  │  │             Middleware Stack                        │  │  │
│  │  │  • CORS                                             │  │  │
│  │  │  • JSON Body Parser                                 │  │  │
│  │  │  • Request Logger                                   │  │  │
│  │  └─────────────────────────────────────────────────────┘  │  │
│  │                         │                                  │  │
│  │                         ▼                                  │  │
│  │  ┌─────────────────────────────────────────────────────┐  │  │
│  │  │                   Routes                            │  │  │
│  │  │  /api/students  →  students.js                      │  │  │
│  │  │  /api/courses   →  courses.js                       │  │  │
│  │  └─────────────────────────────────────────────────────┘  │  │
│  └───────────────────────────────────────────────────────────┘  │
│                              │                                   │
│  ┌───────────────────────────▼────────────────────────────────┐ │
│  │              Validation Middleware (Joi)                   │ │
│  │  • validateStudent() • validateCourse()                    │ │
│  └────────────────────────────────────────────────────────────┘ │
│                              │                                   │
│  ┌───────────────────────────▼────────────────────────────────┐ │
│  │                  Route Handlers                            │ │
│  │  GET/POST/PUT/DELETE logic for Students & Courses         │ │
│  └────────────────────────────────────────────────────────────┘ │
│                              │                                   │
│                              ▼                                   │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │              Database Layer (database.js)                 │  │
│  │  • better-sqlite3                                         │  │
│  │  • SQL queries                                            │  │
│  └───────────────────────────────────────────────────────────┘  │
│                              │                                   │
│         Node.js + Express (Port 3001)                           │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    SQLite DATABASE                              │
│                    backend/data/database.db                     │
│  ┌────────────────────┐     ┌────────────────────┐             │
│  │  students table    │     │  courses table     │             │
│  │  • id              │     │  • id              │             │
│  │  • firstName       │     │  • courseCode      │             │
│  │  • lastName        │     │  • courseName      │             │
│  │  • email           │     │  • instructor      │             │
│  │  • studentId       │     │  • credits         │             │
│  │  • enrollmentDate  │     │  • semester        │             │
│  │  • major           │     │  • capacity        │             │
│  │  • gpa             │     │  • enrolled        │             │
│  └────────────────────┘     └────────────────────┘             │
└─────────────────────────────────────────────────────────────────┘
```

## API Request Flow

```
1. USER CLICKS "Add Student"
   │
   ▼
2. FRONTEND: StudentForm modal opens
   │
   ▼
3. USER FILLS FORM and clicks "Create"
   │
   ▼
4. FRONTEND: api.js → studentsAPI.create(data)
   │
   ▼
5. HTTP POST → http://localhost:3001/api/students
   │
   ▼
6. BACKEND: Express receives request
   │
   ▼
7. MIDDLEWARE: CORS check ✓
   │
   ▼
8. MIDDLEWARE: Parse JSON body ✓
   │
   ▼
9. ROUTE: /api/students → students.js (POST handler)
   │
   ▼
10. MIDDLEWARE: validateStudent(req, res, next)
    │
    ├─ INVALID → Return 400 with error details
    │
    └─ VALID ✓
       │
       ▼
11. ROUTE HANDLER: Extract data from req.body
    │
    ▼
12. DATABASE: INSERT INTO students (...)
    │
    ├─ UNIQUE CONSTRAINT ERROR → Return 400
    │
    └─ SUCCESS ✓
       │
       ▼
13. DATABASE: SELECT created student
    │
    ▼
14. BACKEND: Return 201 Created with student data
    │
    ▼
15. FRONTEND: Axios receives response
    │
    ▼
16. FRONTEND: Update state → students.push(newStudent)
    │
    ▼
17. REACT: Re-render StudentList
    │
    ▼
18. UI: New student appears in table
    │
    ▼
19. UI: Show success notification
    │
    ▼
20. COMPLETE: Modal closes
```

## Component Interaction

```
┌─────────────────────────────────────────────────────────────┐
│                         App.jsx                             │
│                                                             │
│  State:                                                     │
│  • [students, setStudents]                                  │
│  • [courses, setCourses]                                    │
│  • [view, setView]                                          │
│  • [alert, setAlert]                                        │
│                                                             │
│  Handlers:                                                  │
│  • handleStudentCreate(student)                             │
│  • handleStudentUpdate(id, student)                         │
│  • handleStudentDelete(id)                                  │
│  • handleCourseCreate(course)                               │
│  • handleCourseUpdate(id, course)                           │
│  • handleCourseDelete(id)                                   │
│                                                             │
└──────────────┬──────────────────────────┬───────────────────┘
               │                          │
               │ Props                    │ Props
               ▼                          ▼
    ┌──────────────────┐      ┌──────────────────┐
    │  StudentList     │      │   CourseList     │
    │                  │      │                  │
    │  Props:          │      │  Props:          │
    │  • students      │      │  • courses       │
    │  • onCreate      │      │  • onCreate      │
    │  • onUpdate      │      │  • onUpdate      │
    │  • onDelete      │      │  • onDelete      │
    │                  │      │                  │
    │  State:          │      │  State:          │
    │  • [showForm]    │      │  • [showForm]    │
    │  • [editing]     │      │  • [editing]     │
    └────────┬─────────┘      └────────┬─────────┘
             │                         │
             │ Conditional             │ Conditional
             │ Render                  │ Render
             ▼                         ▼
    ┌──────────────────┐      ┌──────────────────┐
    │  StudentForm     │      │   CourseForm     │
    │                  │      │                  │
    │  Props:          │      │  Props:          │
    │  • student       │      │  • course        │
    │  • onSubmit      │      │  • onSubmit      │
    │  • onCancel      │      │  • onCancel      │
    │                  │      │                  │
    │  State:          │      │  State:          │
    │  • [formData]    │      │  • [formData]    │
    └──────────────────┘      └──────────────────┘
```

## Data Flow Diagram

```
┌──────────┐     ┌──────────┐     ┌──────────┐     ┌──────────┐
│  USER    │────▶│ FRONTEND │────▶│ BACKEND  │────▶│ DATABASE │
│  ACTION  │     │ COMPONENT│     │   API    │     │  SQLITE  │
└──────────┘     └──────────┘     └──────────┘     └──────────┘
                       │                │                │
                       │                │                │
                       ◀────────────────◀────────────────◀
                    Response         Response        Query Result
                       │                │                │
                       │                │                │
                       ▼                ▼                ▼
                 Update State      Process Data    Execute SQL
                       │                │                │
                       │                │                │
                       ▼                ▼                ▼
                  Re-render         Return JSON    Return Rows
                       │                │                │
                       │                │                │
                       ▼                ▼                ▼
                   Show New       Status Code      Success/Error
                     Data         + JSON Data
```

## Validation Flow

```
Frontend Form Validation
    │
    ├─ Required Fields (HTML5)
    ├─ Email Format (HTML5)
    ├─ Number Types (HTML5)
    │
    ▼
Submit to Backend
    │
    ▼
Backend Joi Validation
    │
    ├─ Schema Check
    │   ├─ firstName: string, required
    │   ├─ lastName: string, required
    │   ├─ email: valid email, required
    │   ├─ studentId: string, required
    │   ├─ gpa: number 0-4.0, optional
    │   └─ ... more fields
    │
    ├─ INVALID → 400 Bad Request
    │              {
    │                "error": "Validation failed",
    │                "details": ["Email is required", ...]
    │              }
    │
    └─ VALID ✓
       │
       ▼
Database Constraints
    │
    ├─ UNIQUE (email, studentId)
    ├─ NOT NULL checks
    │
    ├─ CONSTRAINT FAILED → 400 Bad Request
    │                        {
    │                          "error": "Email already exists"
    │                        }
    │
    └─ SUCCESS ✓ → 201 Created
                    {
                      "id": 4,
                      "firstName": "Alice",
                      ...
                    }
```

## Error Handling Flow

```
                    Request
                       │
                       ▼
              ┌────────────────┐
              │  Middleware    │
              │  (CORS, JSON)  │
              └────────────────┘
                       │
                       ▼
              ┌────────────────┐
              │   Validation   │────── Invalid Data ──────┐
              │   Middleware   │                          │
              └────────────────┘                          │
                       │                                  │
                  Valid Data                              │
                       │                                  │
                       ▼                                  │
              ┌────────────────┐                          │
              │Route Handler   │── Not Found ──┐          │
              │(CRUD Logic)    │               │          │
              └────────────────┘               │          │
                       │                       │          │
                  Success                      │          │
                       │                       │          │
                       ▼                       ▼          ▼
              ┌─────────────┐        ┌─────────────────────────┐
              │  200/201    │        │    Error Handler        │
              │  Success    │        │  • 400 Bad Request      │
              │  Response   │        │  • 404 Not Found        │
              └─────────────┘        │  • 500 Server Error     │
                                     └─────────────────────────┘
```

## File Dependencies

```
Frontend Dependencies:
  main.jsx
    └── App.jsx
        ├── api.js (Axios)
        ├── index.css
        ├── StudentList.jsx
        │   └── StudentForm.jsx
        └── CourseList.jsx
            └── CourseForm.jsx

Backend Dependencies:
  server.js
    ├── cors (npm package)
    ├── express (npm package)
    ├── routes/students.js
    │   ├── database.js
    │   │   └── better-sqlite3 (npm package)
    │   └── middleware/validation.js
    │       └── joi (npm package)
    └── routes/courses.js
        ├── database.js
        └── middleware/validation.js
```

## Technology Stack Layers

```
┌─────────────────────────────────────┐
│         PRESENTATION LAYER          │
│  • React Components                 │
│  • CSS Styling                      │
│  • User Interactions                │
└─────────────────────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────┐
│         APPLICATION LAYER           │
│  • React State Management           │
│  • Axios HTTP Client                │
│  • Form Validation                  │
└─────────────────────────────────────┘
                  │
                  ▼ HTTP/REST
┌─────────────────────────────────────┐
│            API LAYER                │
│  • Express Routes                   │
│  • Joi Validation                   │
│  • Error Handling                   │
└─────────────────────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────┐
│        DATA ACCESS LAYER            │
│  • SQL Queries                      │
│  • Database Operations              │
│  • CRUD Functions                   │
└─────────────────────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────┐
│         DATABASE LAYER              │
│  • SQLite Database                  │
│  • Tables & Schemas                 │
│  • Indexes & Constraints            │
└─────────────────────────────────────┘
```

---

This architecture provides:
✅ Clear separation of concerns
✅ Scalable structure
✅ Easy maintenance
✅ Testable components
✅ Professional design patterns

