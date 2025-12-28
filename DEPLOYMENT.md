# Deployment Guide

## Local Development (Already Configured)

### Backend
```bash
cd backend
npm install
npm run dev
```
Runs on: http://localhost:3001

### Frontend
```bash
cd frontend
npm install
npm run dev
```
Runs on: http://localhost:3000

---

## Production Deployment Options

### Option 1: Deploy Backend to Render.com

1. **Create a Render Account**: https://render.com

2. **Create New Web Service**:
   - Connect your GitHub repository
   - Select "backend" folder
   - Settings:
     - Name: student-management-api
     - Environment: Node
     - Build Command: `npm install`
     - Start Command: `npm start`
     - Plan: Free

3. **Environment Variables** (if needed):
   - `PORT=3001` (optional, Render auto-assigns)

4. **Get your API URL**: `https://your-app-name.onrender.com`

5. **Update Frontend API URL**:
   Edit `frontend/src/api.js`:
   ```javascript
   const API_BASE_URL = 'https://your-app-name.onrender.com/api';
   ```

### Option 2: Deploy Backend to Railway.app

1. **Create Railway Account**: https://railway.app

2. **Deploy from GitHub**:
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Choose your repository
   - Railway auto-detects Node.js

3. **Configure**:
   - Root directory: `backend`
   - Start command: `npm start`

4. **Get domain**: Railway provides a URL like `*.railway.app`

### Option 3: Deploy Frontend to Vercel

1. **Create Vercel Account**: https://vercel.com

2. **Import Project**:
   - Click "Import Project"
   - Select your repository
   - Framework: Vite
   - Root Directory: `frontend`
   - Build Command: `npm run build`
   - Output Directory: `dist`

3. **Environment Variables**:
   Add `VITE_API_URL` if you want configurable API endpoint

4. **Deploy**: Vercel auto-deploys on every push

### Option 4: Deploy Frontend to Netlify

1. **Create Netlify Account**: https://netlify.com

2. **New Site from Git**:
   - Connect GitHub
   - Select repository
   - Base directory: `frontend`
   - Build command: `npm run build`
   - Publish directory: `dist`

3. **Deploy**: Automatically deploys on git push

### Option 5: Using ngrok for Local Testing

Share your local server with others:

```bash
# Install ngrok
npm install -g ngrok

# Expose backend
ngrok http 3001

# You'll get a public URL like: https://abc123.ngrok.io
```

Update frontend API URL to use the ngrok URL.

---

## Full Stack Deployment (Both Together)

### Option A: Both on Render

1. Deploy backend as Web Service
2. Deploy frontend as Static Site
3. Configure CORS to allow frontend domain

### Option B: Backend on Railway, Frontend on Vercel

1. Deploy backend to Railway
2. Get Railway URL
3. Update frontend API URL
4. Deploy frontend to Vercel

---

## Database Considerations

### Development (Current Setup)
- SQLite file-based database
- Stored in `backend/data/database.db`

### Production Recommendations

For production, consider upgrading to:

1. **PostgreSQL** (Recommended):
   - Free tier on Render, Railway, Supabase
   - Better for production
   - Support for concurrent connections

2. **MySQL**:
   - Available on PlanetScale (free tier)
   - Good performance

3. **MongoDB**:
   - MongoDB Atlas (free tier)
   - NoSQL option

### Migrating from SQLite to PostgreSQL

If deploying to production with PostgreSQL:

```bash
npm install pg
```

Update `backend/src/db/database.js` to use `pg` instead of `better-sqlite3`.

---

## CORS Configuration for Production

Update `backend/src/server.js`:

```javascript
app.use(cors({
  origin: [
    'http://localhost:3000',
    'http://localhost:5173',
    'https://your-frontend-domain.vercel.app',  // Add your production URL
    'https://your-frontend-domain.netlify.app'
  ],
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization']
}));
```

Or allow all origins (less secure):

```javascript
app.use(cors({
  origin: '*'
}));
```

---

## Environment Variables

### Backend (.env)
```
PORT=3001
NODE_ENV=production
DATABASE_URL=your_database_url (if using external DB)
```

### Frontend (.env)
```
VITE_API_URL=https://your-backend-url.com/api
```

---

## SSL/HTTPS

All mentioned platforms (Render, Railway, Vercel, Netlify) provide free SSL certificates automatically.

---

## Monitoring and Logs

### Render
- Built-in logs viewer
- Monitor resource usage

### Railway
- Real-time logs
- Metrics dashboard

### Vercel/Netlify
- Deployment logs
- Analytics available

---

## Cost Estimate

### Free Tier (Recommended for Learning)
- Render: Free (with limitations)
- Railway: $5 free credit monthly
- Vercel: Free for personal projects
- Netlify: Free for personal projects

**Total Cost: $0** for development/learning projects

### Paid Tier (Production)
- Render: ~$7/month per service
- Railway: Pay as you go (~$5-10/month)
- Vercel: Free (Pro at $20/month for teams)
- Database: $0-25/month depending on provider

---

## Deployment Checklist

- [ ] Backend deployed and accessible
- [ ] Frontend deployed and accessible
- [ ] Environment variables configured
- [ ] CORS properly configured
- [ ] Database initialized with tables
- [ ] API endpoints tested in production
- [ ] Frontend can connect to backend
- [ ] All CRUD operations working
- [ ] Error handling working
- [ ] SSL certificate active (HTTPS)

---

## Troubleshooting Deployment

### Backend not starting
- Check build logs
- Verify `package.json` scripts
- Check environment variables
- Ensure `npm install` succeeds

### Frontend can't connect to backend
- Verify API URL is correct
- Check CORS configuration
- Test API endpoints directly (curl/Postman)
- Check browser console for errors

### Database errors
- Verify database connection string
- Check if tables are created
- Ensure database provider is active
- Check credentials

---

## Quick Deployment (Fastest Method)

### Using Railway (One-Click Deploy)

1. Click "Deploy on Railway" button (if configured)
2. Or manually:
   - New Project → From GitHub
   - Railway detects and deploys automatically
   - Get URL, test endpoints

**Time: ~5 minutes**

### Using Vercel (Frontend)

1. `npm install -g vercel`
2. `cd frontend`
3. `vercel`
4. Follow prompts

**Time: ~3 minutes**

---

## Production Best Practices

1. **Use environment variables** for sensitive data
2. **Enable rate limiting** to prevent abuse
3. **Add authentication** for protected routes
4. **Use HTTPS** everywhere (auto with platforms)
5. **Monitor logs** regularly
6. **Set up error tracking** (Sentry, etc.)
7. **Regular backups** for database
8. **Version your API** (/api/v1/students)

---

## Support Resources

- Render Docs: https://render.com/docs
- Railway Docs: https://docs.railway.app
- Vercel Docs: https://vercel.com/docs
- Netlify Docs: https://docs.netlify.com

