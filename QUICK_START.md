# Quick Start Guide

## 🚀 Getting Started in 5 Minutes

### Step 1: Install Dependencies (2 minutes)

Open two terminal windows:

**Terminal 1 - Backend:**
```bash
cd backend
npm install
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm install
```

### Step 2: Start the Servers (1 minute)

**Terminal 1 - Start Backend:**
```bash
npm run dev
```

You should see:
```
✅ Server is running on http://localhost:3001
📚 API Documentation: http://localhost:3001/
👥 Students endpoint: http://localhost:3001/api/students
📖 Courses endpoint: http://localhost:3001/api/courses
```

**Terminal 2 - Start Frontend:**
```bash
npm run dev
```

You should see:
```
  VITE v5.x.x  ready in xxx ms

  ➜  Local:   http://localhost:3000/
```

### Step 3: Open the Application

Open your browser and go to: **http://localhost:3000**

## 📋 What You'll See

1. **Beautiful UI** with gradient purple theme
2. **Two tabs**: Students and Courses
3. **Sample data** already loaded

## 🎯 Try These Actions

### Add a Student
1. Click "Add Student" button
2. Fill in the form
3. Click "Create"
4. See the new student appear instantly!

### Edit a Student
1. Click "Edit" on any student row
2. Modify the information
3. Click "Update"
4. Changes appear immediately!

### Delete a Student
1. Click "Delete" on any student
2. Confirm the deletion
3. Student is removed from the list

### Same for Courses!
Switch to the "Courses" tab and try the same operations.

## 🧪 Test the API

Run the automated test script:
```bash
cd backend
npm test
```

This will test all API endpoints automatically.

## 📱 Features Included

✅ Full CRUD operations for Students  
✅ Full CRUD operations for Courses  
✅ Form validation  
✅ Error handling  
✅ Success/error notifications  
✅ Real-time UI updates  
✅ Responsive design  
✅ Sample data included  

## 🛠️ Troubleshooting

### Port Already in Use?

**Backend (3001):**
```bash
# Windows
netstat -ano | findstr :3001
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:3001 | xargs kill
```

**Frontend (3000):**
```bash
# Windows
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:3000 | xargs kill
```

### Frontend Can't Connect to Backend?

1. Make sure backend is running on port 3001
2. Check the console for CORS errors
3. Verify API URL in `frontend/src/api.js`

## 📚 Next Steps

- Read `README.md` for complete documentation
- Check `API_CONTRACT.md` for API details
- Review `TEST_PLAN.md` for testing scenarios
- Explore `openapi.yaml` for API specification

## 🎓 Meeting Requirements Checklist

- ✅ Part I: API Contract and Data Models
- ✅ Part II: Backend Setup and Framework
- ✅ Part III: Core CRUD Logic
- ✅ Part IV: API Preparation for Frontend
- ✅ Part V: Frontend-Backend Integration
- ✅ Part VI: Testing and Documentation

## 💡 Pro Tips

1. Keep both terminals open while developing
2. Backend changes require restart (`npm run dev` again)
3. Frontend hot-reloads automatically (no restart needed)
4. Check browser console for errors
5. Use the test script to verify API functionality

---

**Enjoy building with your Student Management System!** 🎉

