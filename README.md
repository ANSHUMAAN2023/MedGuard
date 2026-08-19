# MedGuard

AI-powered medication safety assistant scaffold.

This first phase runs:

- FastAPI backend at `http://localhost:8000`
- PostgreSQL database at `localhost:5432`
- React/Vite placeholder frontend at `http://localhost:5173`

The ML pipeline is intentionally stubbed. `POST /scan` returns a hardcoded safety response so the frontend can integrate against the API contract.

## Run Locally

```bash
docker compose up --build
```

## Verify

```bash
curl http://localhost:8000/health
```

Expected result:

```json
{"status":"ok","database":"connected","app":"MedGuard"}
```

## API

- `GET /health` checks application and PostgreSQL connectivity.
- `POST /scan` accepts an optional uploaded image file and returns a stub medication safety result.

Interactive docs are available at `http://localhost:8000/docs`.
