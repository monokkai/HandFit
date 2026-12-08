# 💪 HandFit

HandFit is a fitness web app that turns training into a level-based journey. Users sign up, set their goals and work through workout levels. Along the way the app tracks their XP, streaks and weekly progress.

## Tech stack

- **Frontend:** Next.js, React, Chakra UI, TanStack Query, Zustand
- **Backend:** NestJS and ASP.NET Core microservices behind an API gateway
- **Data:** MySQL, PostgreSQL (TypeORM / Entity Framework)
- **Infra:** Docker, Nginx

## Structure

```
HandFit/
├── frontend/                 # Next.js web app
└── backend/
    ├── api-gateway-service/  # NestJS: entry point, routing, cookies
    ├── auth-service/         # ASP.NET Core: registration, login, JWT
    ├── users-service/        # NestJS + MySQL: user profiles
    ├── training-service/     # NestJS + PostgreSQL: workouts, progress
    ├── mysql/                # MySQL config and init scripts
    └── infra/                # Docker Compose, Nginx static service
```

## Getting started

1. Copy each `.env.example` to `.env` and fill in the values.
2. Start a backend service:
   ```bash
   cd backend/users-service
   yarn install
   yarn start:dev
   ```
3. Start the frontend:
   ```bash
   cd frontend
   yarn install
   yarn dev
   ```

Each service has its own README with more details.

## Author

Made by [monokkai](https://github.com/monokkai).
