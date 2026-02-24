# hello-world

Simple static website with automated CI/CD for three branches:

- `main` = production (`/`)
- `stg` = staging (`/stg/`)
- `dev` = development (`/dev/`)

## How it works

- Workflow file: `.github/workflows/deploy.yml`
- Build script: `scripts/build.sh`
- HTML template: `index.html`

On pushes to `main`, `stg`, or `dev`, GitHub Actions builds an environment-specific page and deploys it to `gh-pages`:

- `main` branch deploys to the root.
- `stg` branch deploys to the `stg` folder.
- `dev` branch deploys to the `dev` folder.

## DNS notes for your records

Based on your current DNS records:

- `hello-world.zemingzhang.com` → `zemingzhang1.github.io`
- `dev-hello-world.zemingzhang.com` → `zemingzhang1.github.io`
- `test.zemingzhang.com` → currently points to `zemingzhang.com`

Because GitHub Pages serves one hostname + path structure, use Cloudflare Redirect Rules so each subdomain maps to the right path:

- `hello-world.zemingzhang.com/*` → `https://zemingzhang1.github.io/hello-world/$1`
- `test.zemingzhang.com/*` → `https://zemingzhang1.github.io/hello-world/stg/$1`
- `dev-hello-world.zemingzhang.com/*` → `https://zemingzhang1.github.io/hello-world/dev/$1`

> If this repo is configured as a user-page root instead of a project page, remove `/hello-world` from those targets.
