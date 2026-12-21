# SPORTSPHERE AI — India's AI-Powered Sports Talent Scouting Platform

**Discover Talent. Analyze Performance. Build Champions.**

A full-stack sports talent ecosystem combining Instagram-style athlete feeds, LinkedIn-style sports portfolios, verified scout discovery with specialization scoping, live trials with interactive India venue maps, real-time WebSocket messaging with trial invite cards, Python AI video performance analysis with downloadable PDF reports, 10-language support, DPDP-aligned minor safeguarding, and a separate owner Administrator console.

## Architecture

- **Frontend (`src/`)**: React 19 + Vite + Tailwind CSS v4 + Motion + Recharts + 10-language i18n (`en`, `hi`, `kn`, `ta`, `te`, `ml`, `mr`, `bn`, `gu`, `pa`)
- **Backend (`backend/main.py`)**: Python FastAPI + WebSocket real-time chat + RBAC + JWT + scrypt/bcrypt password hashing + encrypted PII separated from public profiles + TOTP MFA + audit logs + rate limiting
- **Database (`backend/schema.sql`, `backend/database.py`)**: 30-table relational PostgreSQL schema (`DATABASE_URL`) with automatic zero-config SQLite fallback for instant local development
- **AI Video Service (`backend/ai_service.py`, `backend/ai_worker_app.py`)**: OpenCV + MediaPipe Pose ready engine with honest calibration flags, advisory-only disclaimer, and transparent Pillow/NumPy proxy fallback when CV libraries are absent
- **PDF Generator (`backend/pdf_report.py`)**: Valid downloadable PDF 1.4 performance reports

## Quick Start (Local)

### 1. Start the Python FastAPI Backend (Port 8000)

```bash
pip install -r backend/requirements.txt   # optional: opencv-python-headless, mediapipe, psycopg2-binary, bcrypt, cryptography
uvicorn backend.main:app --host 127.0.0.1 --port 8000 --reload
```

*(Even without optional packages installed, the backend runs immediately using FastAPI, SQLite, scrypt, Pillow/NumPy proxy analysis, and the built-in PDF generator.)*

### 2. Start the React Frontend (Port 5173)

```bash
npm install
npx vite --port 5173
```

Open **http://localhost:5173** — `/api`, `/uploads`, and `/ws` are proxied automatically to `http://127.0.0.1:8000`.

### 3. Optional Standalone AI Microservice

```bash
uvicorn backend.ai_worker_app:app --host 127.0.0.1 --port 8001
```

## Testing

Run the automated end-to-end backend test suite covering registration, minor (<18) safeguards, scout pending verification, specialization scoping, admin login isolation & forced password change, contact access request workflow, social feed, AI video job + PDF generation, and campaign registration:

```bash
python -m backend.test_backend
```

Type-check and build the frontend:

```bash
npx tsc --noEmit
npm run build
```

## Clearly Identified Demo Accounts & Admin Setup

- **Athlete (Demo)**: `aarav.demo@sportsphere.ai` (password from `DEMO_USER_PASSWORD` in `.env`, default `Demo@12345`)
- **Scout (Demo)**: `ramesh.scout.demo@sportsphere.ai` (password from `DEMO_USER_PASSWORD` in `.env`)
- **Minor Athlete (Demo · U-17 Protected)**: `kavya.demo@sportsphere.ai`
- **Admin Portal (`/admin/login`)**: Configured strictly server-side via `ADMIN_EMAIL` and `ADMIN_INITIAL_PASSWORD` in `.env` (hashed in DB, never stored in frontend code). Changing the temporary bootstrap password is required on first login, and TOTP MFA can be enabled inside the Security tab.

## PostgreSQL Setup (Production)

1. Create a PostgreSQL database: `createdb sportsphere`
2. Apply schema: `psql "$DATABASE_URL" -f backend/schema.sql`
3. Set `DATABASE_URL=postgresql://...`, `JWT_SECRET`, `PII_ENCRYPTION_KEY`, and `ADMIN_INITIAL_PASSWORD` in `.env`.
4. Deploy backend behind HTTPS with `uvicorn backend.main:app --host 0.0.0.0 --port 8000` and build frontend with `npm run build` serving `dist/`.
