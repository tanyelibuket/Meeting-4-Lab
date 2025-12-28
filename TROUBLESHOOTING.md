# Troubleshooting Guide

Common issues and solutions for the Student Management System.

---

## Installation Issues

### Problem: `npm install` fails

**Solution 1:** Clear npm cache
```bash
npm cache clean --force
npm install
```

**Solution 2:** Delete node_modules and reinstall
```bash
# Windows
rmdir /s /q node_modules
# Mac/Linux
rm -rf node_modules

npm install
```

**Solution 3:** Check Node.js version
```bash
node --version  # Should be v16 or higher
```

---

### Problem: `better-sqlite3` installation fails

**Error:** "node-gyp rebuild failed"

**Solution (Windows):**
```bash
npm install --global windows-build-tools
npm install better-sqlite3
```

**Solution (Mac):**
```bash
xcode-select --install
npm install better-sqlite3
```

**Alternative:** Use different database
- Replace with `sqlite3` package
- Or skip database and use in-memory array

---

## Backend Issues

### Problem: Port 3001 already in use

**Error:** "EADDRINUSE: address already in use :::3001"

**Solution (Windows):**
```bash
netstat -ano | findstr :3001
taskkill /PID [PID_NUMBER] /F
```

**Solution (Mac/Linux):**
```bash
lsof -ti:3001 | xargs kill -9
```

**Or:** Change port in `backend/src/server.js`:
```javascript
const PORT = 3002; // Use different port
```

---

### Problem: Database not created

**Error:** "SQLITE_CANTOPEN: unable to open database file"

**Solution:** Create data folder
```bash
cd backend
mkdir data
```

---

### Problem: CORS errors

**Error:** "has been blocked by CORS policy"

**Solution:** Verify CORS configuration in `backend/src/server.js`:
```javascript
app.use(cors({
  origin: ['http://localhost:3000', 'http://localhost:5173'],
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS']
}));
```

**Or:** Allow all origins (development only):
```javascript
app.use(cors({ origin: '*' }));
```

---

### Problem: Validation errors not showing

**Check:**
1. Joi installed: `npm list joi`
2. Middleware imported correctly
3. Validation middleware applied to routes

---

## Frontend Issues

### Problem: Port 3000 already in use

**Solution (Windows):**
```bash
netstat -ano | findstr :3000
taskkill /PID [PID_NUMBER] /F
```

**Solution (Mac/Linux):**
```bash
lsof -ti:3000 | xargs kill -9
```

**Or:** Vite will suggest alternative port (accept it)

---

### Problem: "Cannot connect to backend"

**Error:** "Network Error" or "ERR_CONNECTION_REFUSED"

**Solution:**
1. ✅ Verify backend is running: http://localhost:3001
2. ✅ Check API URL in `frontend/src/api.js`
3. ✅ Test API directly: http://localhost:3001/api/students
4. ✅ Check browser console for errors
5. ✅ Verify CORS is enabled

---

### Problem: White screen / blank page

**Solution:**

1. Check browser console (F12)
2. Look for errors
3. Verify React files are correct
4. Check if `index.html` includes `main.jsx`

**Common fixes:**
```bash
cd frontend
rm -rf node_modules dist
npm install
npm run dev
```

---

### Problem: Axios not working

**Error:** "axios is not defined"

**Solution:**
```bash
cd frontend
npm install axios
```

Verify import in `frontend/src/api.js`:
```javascript
import axios from 'axios';
```

---

### Problem: CSS not loading

**Solution:**

1. Verify import in `main.jsx`:
```javascript
import './index.css'
```

2. Clear browser cache (Ctrl+Shift+Delete)
3. Hard reload (Ctrl+Shift+R)

---

## API Issues

### Problem: GET returns empty array

**Solution:**

1. Check if database has data
2. Verify database path in `backend/src/db/database.js`
3. Re-seed data:
   - Delete `backend/data/database.db`
   - Restart server (auto-seeds)

---

### Problem: POST returns 400

**Check:**
1. Request body format (JSON)
2. All required fields included
3. Valid email format
4. GPA in range 0-4.0
5. Check validation error details in response

---

### Problem: PUT/DELETE returns 404

**Solution:**

1. Verify ID exists (GET first)
2. Check ID parameter in URL
3. Ensure ID is a number/string match

---

### Problem: Duplicate key errors

**Error:** "UNIQUE constraint failed"

**Solution:**
- Change email or studentId (must be unique)
- Or delete existing record first

---

## Testing Issues

### Problem: Test script fails

**Error:** "fetch is not defined"

**Solution:** Update Node.js to v18+ (has built-in fetch)

**Or:** Install node-fetch:
```bash
npm install node-fetch
```

Update `test.js`:
```javascript
import fetch from 'node-fetch';
```

---

### Problem: Tests timing out

**Solution:**

1. Increase timeout
2. Ensure server is running
3. Check network connection

---

## Development Issues

### Problem: Changes not reflecting

**Backend:**
- Using `nodemon`? It auto-restarts
- Manual restart: Stop (Ctrl+C) and `npm run dev`

**Frontend:**
- Vite auto-reloads
- Hard reload: Ctrl+Shift+R
- Clear cache if needed

---

### Problem: Hot reload not working

**Solution (Vite):**
1. Check `vite.config.js` exists
2. Restart dev server
3. Save file again

---

## Database Issues

### Problem: Database locked

**Error:** "database is locked"

**Solution:**
1. Close all connections
2. Restart server
3. Check for multiple server instances

---

### Problem: Data not persisting

**Check:**
1. Database file exists: `backend/data/database.db`
2. Correct path in code
3. Write permissions on data folder

---

## Browser Issues

### Problem: Forms not submitting

**Check:**
1. Browser console for errors
2. Network tab shows request
3. Backend receives request
4. CORS configured correctly

---

### Problem: Modal not closing

**Solution:**
- Check `onCancel` prop passed
- Verify state management
- Check for JavaScript errors

---

## Performance Issues

### Problem: Slow response

**Solutions:**
1. Check database size
2. Add indexes (SQLite)
3. Limit query results
4. Use pagination

---

### Problem: Memory leaks

**Check:**
1. Close database connections
2. Clean up event listeners
3. Clear intervals/timeouts

---

## Deployment Issues

### Problem: Works locally, fails in production

**Check:**
1. Environment variables
2. Database configuration
3. API URL (frontend)
4. CORS origins
5. Build process

---

### Problem: 404 on refresh (SPA)

**Solution:** Configure server redirects
- Netlify: Create `_redirects` file
- Vercel: Add `vercel.json`

---

## Common Error Codes

| Code | Meaning | Common Causes |
|------|---------|---------------|
| 200 | OK | Success |
| 201 | Created | Resource created |
| 204 | No Content | Delete success |
| 400 | Bad Request | Validation error |
| 404 | Not Found | ID doesn't exist |
| 500 | Server Error | Backend crash |

---

## Debug Checklist

When something doesn't work:

- [ ] Check browser console (F12)
- [ ] Check backend terminal for errors
- [ ] Test API directly (Postman/browser)
- [ ] Verify both servers running
- [ ] Check network tab in DevTools
- [ ] Review error messages carefully
- [ ] Check file paths and imports
- [ ] Verify environment variables
- [ ] Test with sample data
- [ ] Restart both servers

---

## Getting Help

1. **Read error messages carefully** - They usually indicate the problem
2. **Check documentation** - README.md, API_CONTRACT.md
3. **Search error online** - Stack Overflow, GitHub Issues
4. **Check browser console** - Frontend errors show here
5. **Check terminal** - Backend errors show here
6. **Test API separately** - Isolate frontend/backend issues

---

## Still Stuck?

1. Delete everything and start fresh:
```bash
rm -rf node_modules package-lock.json
npm install
```

2. Check example code in documentation
3. Compare with working version
4. Test each component separately

---

## Prevention Tips

1. ✅ Always check both terminals
2. ✅ Save files before testing
3. ✅ Test backend API before frontend
4. ✅ Use browser DevTools
5. ✅ Read documentation first
6. ✅ Keep dependencies updated
7. ✅ Commit working code to git
8. ✅ Test one feature at a time

---

**Remember:** Most issues are simple - typos, wrong paths, or forgot to start a server! 🔍

