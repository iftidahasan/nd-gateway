# Separate deployment

Recommended:
- `gateway.example.com` -> reverse proxy -> NestJS API
- Dedicated PostgreSQL database
- Separate secrets and backups
- TLS/HTTPS only
- Firewall: expose only required HTTPS ingress and restricted administrative access

Do not deploy into the live ERP release pipeline or reuse ERP database credentials. Start with a development/staging host. Back up the Gateway database independently. Keep ERP adapter disabled until integration tests pass.
