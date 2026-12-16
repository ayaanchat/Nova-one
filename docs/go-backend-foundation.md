# NOVA ONE — Go API foundation (experimental)

**Status:** starter code on an isolated feature branch; not deployed and not connected to a database.

## Why this exists

The repository's current backend blueprint names Supabase/PostgreSQL as a candidate. This Go starter is a small, separate experiment for evaluating a Go HTTP API alongside that plan. It does not replace the existing database design or make a backend-provider decision.

## Included

- Go standard-library HTTP server.
- `GET /healthz` returning a small JSON health response.
- Configurable listen address via `NOVA_ADDR` (defaults to `:8080`).
- HTTP timeouts and graceful shutdown.

## Run locally

```sh
go run ./cmd/api
```

Then request:

```sh
curl http://localhost:8080/healthz
```

Expected response:

```json
{"status":"ok","service":"nova-one-api"}
```

## Not included

No authentication, database, user data, manufacturer listings, P2P messaging, payments, third-party provider integration, or AI calls are implemented. Do not add secrets to the repository. Before any real user data is handled, choose the backend architecture, add authentication and authorization, validation, rate limiting, audit logging, privacy controls, and automated tests.

## Next evaluation gates

1. Run formatting and tests with the Go toolchain.
2. Add unit tests for health and error paths.
3. Compare the operational cost and security model with the existing Supabase/PostgreSQL blueprint.
4. Keep this experiment separate until the repository owner approves a backend direction.
