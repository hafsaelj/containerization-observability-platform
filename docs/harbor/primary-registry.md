# Primary Harbor Registry — Manager2

## Registry information

- Role: Primary Harbor Registry Administrator
- Host: Manager2
- Tailscale IP: `100.99.192.23`
- Registry URL: `https://100.99.192.23`
- Harbor API: `https://100.99.192.23/api/v2.0`
- Project: `bdia`

## Deployment robot account

- Account: `robot$realestate-deployer`
- Scope: Project `bdia` only
- Permission: Repository Pull only
- Push permission: Not granted
- Delete permission: Not granted
- Credential storage: Exported locally with restricted file permissions (`600`).
- Credential file: Stored outside the Git repository.

## Validation

- Harbor API health check: Successful (`Pong`).
- Registry authentication: HTTP 200.
- Real Estate frontend manifest access: HTTP 200.
- Pull access: Verified.
- Read-only permission configuration: Confirmed in Harbor UI.

## Security notes

- Never commit or share robot account secrets.
- Do not include credentials in deployment files or documentation.
- The robot account is intended for image pulling by deployment services.
- Distribution authorization from the Real Estate code owner must be confirmed separately.
