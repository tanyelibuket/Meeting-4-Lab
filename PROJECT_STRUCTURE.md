# Project Structure

```
Meeting 4 – Lab/
│
├── 📄 START_HERE.md                    ⭐ READ THIS FIRST!
├── 📄 INDEX.md                         📚 Documentation Guide
├── 📄 QUICK_START.md                   🚀 5-Minute Setup
├── 📄 README.md                        📖 Complete Documentation
├── 📄 DELIVERABLES_SUMMARY.md         ✅ Project Summary
│
├── 📁 API Documentation
│   ├── API_CONTRACT.md                 📋 API Specification
│   ├── openapi.yaml                    🔷 Swagger/OpenAPI Spec
│   └── POSTMAN_COLLECTION.md          📮 Postman Guide
│
├── 📁 Testing Documentation
│   ├── TEST_PLAN.md                    🧪 Testing Guide
│   └── SCREENSHOT_GUIDE.md            📸 Screenshot Help
│
├── 📁 Support Documentation
│   ├── TROUBLESHOOTING.md             🔧 Problem Solving
│   └── DEPLOYMENT.md                  🚀 Deployment Guide
│
├── 📁 sample-data/                     💾 Sample Data
│   ├── students.json
│   └── courses.json
│
├── 📁 backend/                         🔴 BACKEND APPLICATION
│   ├── package.json                    📦 Dependencies
│   ├── README.md                       📖 Backend Guide
│   ├── .gitignore                      🚫 Git Ignore
│   │
│   ├── 📁 src/
│   │   ├── server.js                   🌐 Express Server (MAIN ENTRY)
│   │   ├── test.js                     🧪 Automated Tests
│   │   │
│   │   ├── 📁 db/
│   │   │   └── database.js             💾 SQLite Database
│   │   │
│   │   ├── 📁 middleware/
│   │   │   └── validation.js           ✅ Joi Validation
│   │   │
│   │   └── 📁 routes/
│   │       ├── students.js             👥 Student Endpoints
│   │       └── courses.js              📚 Course Endpoints
│   │
│   └── 📁 data/
│       └── database.db                 💾 SQLite Database File (auto-created)
│
└── 📁 frontend/                        🔵 FRONTEND APPLICATION
    ├── package.json                    📦 Dependencies
    ├── README.md                       📖 Frontend Guide
    ├── .gitignore                      🚫 Git Ignore
    ├── index.html                      🌐 HTML Entry
    ├── vite.config.js                  ⚙️ Vite Config
    │
    └── 📁 src/
        ├── main.jsx                    🚪 React Entry Point
        ├── App.jsx                     📱 Main App Component
        ├── api.js                      🔌 API Integration (Axios)
        ├── index.css                   🎨 Global Styles
        │
        └── 📁 components/
            ├── StudentList.jsx         📋 Student List Component
            ├── StudentForm.jsx         📝 Student Form Component
            ├── CourseList.jsx          📋 Course List Component
            └── CourseForm.jsx          📝 Course Form Component
```

## 📊 File Count Summary

| Category | Count |
|----------|-------|
| Documentation Files | 12 |
| Backend Source Files | 7 |
| Frontend Source Files | 8 |
| Sample Data Files | 2 |
| Configuration Files | 4 |
| **Total Files** | **33** |

## 🎯 Key Entry Points

### To Run the Application
1. **Backend:** `backend/src/server.js`
2. **Frontend:** `frontend/src/main.jsx`

### To Understand the Project
1. **START_HERE.md** ← Begin here
2. **INDEX.md** ← Documentation guide
3. **QUICK_START.md** ← Quick setup

### To Test
1. **TEST_PLAN.md** ← Testing guide
2. **backend/src/test.js** ← Automated tests

### To Deploy
1. **DEPLOYMENT.md** ← Deployment guide

## 🔗 Dependencies

### Backend (package.json)
```json
{
  "dependencies": {
    "express": "^4.18.2",      // Web framework
    "cors": "^2.8.5",           // CORS support
    "joi": "^17.11.0",          // Validation
    "better-sqlite3": "^9.2.2"  // Database
  },
  "devDependencies": {
    "nodemon": "^3.0.2"         // Auto-restart
  }
}
```

### Frontend (package.json)
```json
{
  "dependencies": {
    "react": "^18.2.0",         // UI library
    "react-dom": "^18.2.0",     // React DOM
    "axios": "^1.6.2"           // HTTP client
  },
  "devDependencies": {
    "@vitejs/plugin-react": "^4.2.1",  // Vite React plugin
    "vite": "^5.0.8"            // Build tool
  }
}
```

## 📈 Code Statistics

| Metric | Value |
|--------|-------|
| Total Lines of Code | ~2,500+ |
| Backend LoC | ~800 |
| Frontend LoC | ~1,200 |
| Documentation LoC | ~500 |
| API Endpoints | 10 |
| React Components | 5 |
| Database Tables | 2 |

## 🎨 Component Hierarchy

```
App.jsx
├── StudentList.jsx
│   └── StudentForm.jsx (modal)
└── CourseList.jsx
    └── CourseForm.jsx (modal)
```

## 🔄 Data Flow

```
User Interaction
    ↓
React Component (Frontend)
    ↓
api.js (Axios)
    ↓
HTTP Request
    ↓
Express Server (Backend)
    ↓
Validation Middleware (Joi)
    ↓
Route Handler
    ↓
Database (SQLite)
    ↓
Response
    ↓
Update UI (React State)
```

## 🚀 Startup Flow

### Backend
1. `npm run dev` → runs nodemon
2. Loads `src/server.js`
3. Connects to database (`src/db/database.js`)
4. Creates tables if not exist
5. Seeds sample data if empty
6. Starts Express server on port 3001
7. Logs available endpoints

### Frontend
1. `npm run dev` → runs Vite
2. Loads `index.html`
3. Executes `src/main.jsx`
4. Renders `App.jsx`
5. Starts dev server on port 3000
6. Opens browser automatically

## 📦 Build Output

### Backend
No build needed - runs directly with Node.js

### Frontend
```bash
npm run build
# Creates: frontend/dist/
# ├── index.html
# ├── assets/
# │   ├── index-[hash].js
# │   └── index-[hash].css
```

## 🎯 API Routes Map

```
Backend Server (localhost:3001)
│
├── GET  /                           # API info
│
├── /api/students
│   ├── GET    /                     # List all students
│   ├── GET    /:id                  # Get student by ID
│   ├── POST   /                     # Create student
│   ├── PUT    /:id                  # Update student
│   └── DELETE /:id                  # Delete student
│
└── /api/courses
    ├── GET    /                     # List all courses
    ├── GET    /:id                  # Get course by ID
    ├── POST   /                     # Create course
    ├── PUT    /:id                  # Update course
    └── DELETE /:id                  # Delete course
```

## 💾 Database Schema

### Students Table
```sql
CREATE TABLE students (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  firstName TEXT NOT NULL,
  lastName TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  studentId TEXT NOT NULL UNIQUE,
  enrollmentDate TEXT NOT NULL,
  major TEXT NOT NULL,
  gpa REAL
);
```

### Courses Table
```sql
CREATE TABLE courses (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  courseCode TEXT NOT NULL UNIQUE,
  courseName TEXT NOT NULL,
  instructor TEXT NOT NULL,
  credits INTEGER NOT NULL,
  semester TEXT NOT NULL,
  capacity INTEGER NOT NULL,
  enrolled INTEGER NOT NULL DEFAULT 0
);
```

## 🎨 UI Components

### Pages
- Students Page (default)
- Courses Page

### Components
- Header with navigation
- Data tables
- Modal forms
- Success/error alerts
- Loading spinners
- Empty state messages

## 📱 Responsive Breakpoints

- Desktop: > 768px
- Mobile: ≤ 768px

## 🎭 Color Scheme

- Primary: Linear gradient (Purple: #667eea → #764ba2)
- Success: Green (#28a745)
- Danger: Red (#dc3545)
- Secondary: Gray (#6c757d)
- Background: White (#ffffff)
- Text: Dark gray (#333333)

## ✨ Features Checklist

### Backend
- [x] Express server
- [x] SQLite database
- [x] CRUD operations
- [x] Input validation
- [x] Error handling
- [x] CORS support
- [x] Sample data
- [x] Automated tests

### Frontend
- [x] React components
- [x] Axios integration
- [x] CRUD operations
- [x] Form validation
- [x] Error notifications
- [x] Success messages
- [x] Modal dialogs
- [x] Responsive design
- [x] Loading states
- [x] Empty states

### Documentation
- [x] API specification
- [x] Setup guides
- [x] Testing guides
- [x] Deployment guide
- [x] Troubleshooting
- [x] Code comments

## 🎓 Perfect for Learning

This project demonstrates:
- ✅ Full-stack development
- ✅ RESTful API design
- ✅ Modern React patterns
- ✅ Database integration
- ✅ Input validation
- ✅ Error handling
- ✅ Testing strategies
- ✅ Documentation practices

---

**Navigate to [START_HERE.md](START_HERE.md) to begin! 🚀**

