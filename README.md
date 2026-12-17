# Sous

A recipe website and viewer applications.

## Development

Enter the repository's Nix development shell:

```sh
direnv allow
# or: nix develop
```

Install the frontend workspace dependencies:

```sh
cd frontend
pnpm install
```

Run an application from the `frontend/` directory:

```sh
pnpm dev:website
pnpm dev:pwa
pnpm dev:tauri
```

Build and type-check all workspace packages that define the respective scripts:

```sh
pnpm typecheck
pnpm build
```

The website, PWA, and Tauri Vite development servers use ports 4000, 4001, and 4002.

## Project status

The repository currently contains frontend scaffolding and a Tauri 2 shell.
Backend, API contracts, database, and deployment configuration have not yet
been added.
