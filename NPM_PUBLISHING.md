# Publishing Packages to NPM

To allow GitHub Actions to publish packages to NPM, you must set an `NPM_TOKEN` secret in the repository settings.

## Setting up the NPM Token
1. Go to your NPM account, click on your profile picture, and select **Access Tokens**.
2. Click **Generate New Token** and select **Granular Access Token**.
3. Fill in the token details (Name, Expiration) and under **Packages and scopes**, select the packages (or the entire `@biocomputingup` scope) and grant **Read and write** access.
4. Generate the token and copy it.
5. In this GitHub repository, go to **Settings > Environments** and click **New environment**. Name it `npm-publish`.
6. Under **Environment protection rules**, check **Required reviewers** and add yourself (or other trusted maintainers). This ensures the workflow pauses and waits for your explicit approval before it can access the token.
7. Scroll down to **Environment secrets**, click **Add secret**, name it `NPM_TOKEN`, and paste your token.

The `Publish to NPM` workflow will now be able to authenticate and publish the packages.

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
