# Deploying Carbon Footprint API to Fly.io

This guide will help you deploy both the Rails API backend and React frontend to Fly.io.

## Prerequisites

1. **Fly.io Account**: Sign up at [fly.io](https://fly.io)
2. **Fly CLI**: Install the Fly CLI
   ```bash
   curl -L https://fly.io/install.sh | sh
   ```
3. **Git Repository**: Make sure your code is in a Git repository

## Quick Deployment

Run the automated deployment script:

```bash
./deploy.sh
```

This script will:
- Set up a PostgreSQL database
- Deploy the Rails API backend
- Run database migrations and seed data
- Deploy the React frontend

## Manual Deployment

### 1. Deploy Rails API Backend

```bash
# Login to Fly.io
flyctl auth login

# Create PostgreSQL database
flyctl postgres create carbon-footprint-db --region sjc --initial-cluster-size 1 --vm-size shared-cpu-1x --volume-size 1

# Attach database to app
flyctl postgres attach carbon-footprint-db --app carbon-footprint-api

# Deploy the API
flyctl deploy --app carbon-footprint-api

# Run migrations and seed data
flyctl ssh console --app carbon-footprint-api -C "bundle exec rake db:migrate"
flyctl ssh console --app carbon-footprint-api -C "bundle exec rake db:seed"
```

### 2. Deploy React Frontend

```bash
# Navigate to frontend directory
cd frontend

# Deploy the frontend
flyctl deploy --app carbon-footprint-frontend
```

## Environment Variables

The following environment variables are automatically set by Fly.io:

- `DATABASE_URL`: PostgreSQL connection string (set by Fly.io)
- `RAILS_ENV`: Set to "production"
- `PORT`: Set to 8080 for the API

## App URLs

After deployment, your apps will be available at:

- **API**: https://carbon-footprint-api.fly.dev
- **Frontend**: https://carbon-footprint-frontend.fly.dev

## Monitoring

Check your app status:

```bash
# Check API status
flyctl status --app carbon-footprint-api

# Check frontend status
flyctl status --app carbon-footprint-frontend

# View logs
flyctl logs --app carbon-footprint-api
flyctl logs --app carbon-footprint-frontend
```

## Scaling

Scale your apps as needed:

```bash
# Scale API
flyctl scale count 2 --app carbon-footprint-api

# Scale frontend
flyctl scale count 2 --app carbon-footprint-frontend
```

## Troubleshooting

### Common Issues

1. **Database Connection**: Make sure the PostgreSQL database is properly attached
2. **CORS Issues**: The API is configured to allow requests from the frontend domain
3. **Build Failures**: Check the build logs for any missing dependencies

### Useful Commands

```bash
# SSH into the API container
flyctl ssh console --app carbon-footprint-api

# Check database connection
flyctl ssh console --app carbon-footprint-api -C "bundle exec rails console"

# View environment variables
flyctl ssh console --app carbon-footprint-api -C "env | grep DATABASE"
```

## Cost Optimization

- The apps are configured with auto-scaling (min_machines_running = 0)
- They will automatically stop when not in use
- PostgreSQL is using the smallest shared CPU instance

## Security

- HTTPS is enforced on both apps
- Security headers are configured on the frontend
- Database credentials are managed by Fly.io 