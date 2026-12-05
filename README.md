# Dumbouz Studio — shared backend API

Independent content, authentication and media service, using Node 22.13+ and SQLite. Run `npm start`; default bind http://127.0.0.1:3002. No frontend is hosted here. The first launch creates a persistent database, uploads directory, and admin credentials. Save the first-run password privately.

Environment: PORT (3002), HOST (127.0.0.1), DATA_DIR (defaults to ./data), ADMIN_PASSWORD (12+ characters; initial creation only), COOKIE_SECURE (true for HTTPS admin app), GATEWAY_SECRET (same as both frontend projects; 32+ characters required for non-loopback bind). In production use a private network, HTTPS or an encrypted private transport, a strong shared secret and one persistent volume with backups. Use a single backend writer. Do not expose the backend publicly or deploy its local disk storage to ephemeral serverless functions. A local-only setup may omit the secret; do not use that setup for production.

For existing V3 data, stop V3, back up and copy its entire data folder here (or configure DATA_DIR). Existing credentials and content are kept. The new cookie name requires a fresh login. All writes and uploads go through this API; neither frontend should create its own database.

## V5 deployment

Run `npm run check` before deployment. A Node 24 Dockerfile and example environment file are included. Configure variables in the hosting dashboard (the sample file is not automatically loaded). Use HTTPS and keep secrets server-side. Mount a writable persistent disk at `/app/data` (owned by the node user, UID 1000). Set COOKIE_SECURE=true and ADMIN_PASSWORD before first production startup. Use a single backend replica.
