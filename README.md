# OLX Full-Stack (Backend + Frontend)

This repo contains the backend (`olx-api`) and Angular frontend (`OLX-DRAFT`). The changes made integrate frontend and backend for local development and docker-compose based runs.

## Quick start (recommended: Docker)

1. From `olx-api` folder, start database + backend:

```bash
cd olx-api
docker-compose up --build
```

- This will start a MySQL container and the backend.
- The backend will be available at `http://localhost:5000` (container maps to host port `5000`).
- Docker-compose sets `DB_CONNECTION` so migrations and seeding will run if `AUTO_APPLY_MIGRATIONS=true`.

2. Start the frontend locally (recommended for development):

```bash
cd OLX-DRAFT
npm install
npm start
```

- `npm start` uses an Angular proxy (`proxy.conf.json`) to forward `/api` requests to the backend at `http://localhost:5141` when running `ng serve`.
- If you prefer to run backend via Docker (port `5000`) update `proxy.conf.json` target accordingly.

## Local dotnet run (backend)

If you run the backend directly with `dotnet run`, set an environment variable `DB_CONNECTION` that points to your MySQL instance, for example:

```bash
set DB_CONNECTION=Server=localhost;Port=3306;Database=olx_db;Uid=root;Pwd=yourpassword;
dotnet run --project olx-api/olx-api.csproj
```

You may also set `AUTO_APPLY_MIGRATIONS=true` and admin seeding env vars to auto-create an admin user.

## Notes on CORS and Ports

- Backend CORS origins were updated to include common dev ports: `3000`, `4200`, `5141`, and `5000`.
- Frontend development uses the proxy so requests can be sent to `/api` without CORS problems.

## Next steps you might want me to do

- Add a `frontend` service to `docker-compose.yml` to serve the Angular app from Docker.
- Configure HTTPS certificates for local dev (if needed) or align ports between docker and `ng serve`.
- Run the full integration locally and fix any runtime issues.

If you want, I can proceed to add a `frontend` service to `docker-compose.yml` or run the app and fix any remaining runtime errors now.
