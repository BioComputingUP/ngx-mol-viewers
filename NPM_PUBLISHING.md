# Publishing Packages to NPM

The `Publish to NPM` workflow uses [npm trusted publishing](https://docs.npmjs.com/trusted-publishers) (OIDC), so it needs no npm token or secret.

## Setup
1. In this GitHub repository, go to **Settings > Environments** and create an environment named `npm-publish`. Under **Environment protection rules**, check **Required reviewers** and add trusted maintainers, so every publish waits for approval.
2. On npmjs.com, open **Settings > Trusted Publisher** for each of `@biocomputingup/ngx-structure-viewer`, `@biocomputingup/ngx-sequence-viewer` and `@biocomputingup/ngx-features-viewer`, choose **GitHub Actions**, and enter:
   - organization: `BioComputingUP`
   - repository: `ngx-mol-viewers`
   - workflow filename: `publish.yml`
   - environment: `npm-publish`

The workflow needs the `id-token: write` permission and npm 11.5.1 or later; it sets up both. npm adds provenance automatically and checks that each package's `repository` field points to this repository, so keep the `repository` entries in `projects/ngx-*/package.json` up to date.

## Release flow

All releases are cut from `main`. There are no per-Angular-version branches: the libraries are compiled once with the oldest supported Angular (17, in partial-Ivy mode), and the Angular linker makes that build usable in every newer major.

1. Add a changeset with each user-facing change (`npm run changesets`).
2. Before releasing, run `npx changeset version`. Commit the resulting version bumps and changelogs to `main`.
3. Create a GitHub release. Publishing it triggers the `Publish to NPM` workflow, which waits for approval in the `npm-publish` environment.

## Supporting a new Angular major

The `Angular compatibility` workflow (`.github/workflows/compat.yml`) packs the libraries. It then installs them, with no `--legacy-peer-deps`, into a fresh app of each supported Angular major and builds that app. To try one major locally, build the libraries, `npm pack` each `dist/ngx-*` folder into one directory, and run `bin/compat-check.sh <major> <that-directory>`.

When a new Angular major comes out:

1. Add it to the `angular` matrix in `compat.yml`.
2. Once CI passes, add `|| ^<major>.0.0` to the `@angular/core` and `@angular/common` peer ranges in `projects/ngx-*/package.json` and to the README tables.
3. Release a patch version.

The workspace has to stay on Angular 17 for this to work. Raising the minimum supported Angular means a new major version of the libraries.
