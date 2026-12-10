#!/usr/bin/env bash
# Verifies that the packed libraries install (without --legacy-peer-deps) and
# build inside a freshly generated Angular application of a given major.
#
# Usage: bin/compat-check.sh <angular-major> <tarball-dir> [work-dir]
#   angular-major  e.g. 17, 22
#   tarball-dir    directory holding the `npm pack` output of dist/ngx-*
#   work-dir       where to generate the throwaway app (default: a mktemp dir)
set -euo pipefail

MAJOR="${1:?angular major required}"
TARBALLS="$(cd "${2:?tarball dir required}" && pwd)"
WORK="${3:-$(mktemp -d)}"
APP="$WORK/compat-ng$MAJOR"

rm -rf "$APP"
mkdir -p "$WORK"
cd "$WORK"

npx --yes "@angular/cli@$MAJOR" new "compat-ng$MAJOR" \
  --defaults --minimal --skip-git --skip-tests --style=css --ssr=false --routing=false

cd "$APP"

# Plain install: npm fails with ERESOLVE if a peer range excludes this Angular major.
npm install "$TARBALLS"/*.tgz d3@^7.9.0 molstar@^4.0.0

# Replace the generated app with one that renders all three viewers.
rm -f src/app/*.ts
cat > src/app/app.component.ts <<'EOF'
import { Component } from '@angular/core';
import { NgxStructureViewerComponent } from '@biocomputingup/ngx-structure-viewer';
import { NgxSequenceViewerComponent } from '@biocomputingup/ngx-sequence-viewer';
import {
  NgxFeaturesViewerComponent,
  NgxFeaturesViewerLabelDirective,
  NgxFeaturesViewerTooltipDirective,
} from '@biocomputingup/ngx-features-viewer';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [
    NgxStructureViewerComponent,
    NgxSequenceViewerComponent,
    NgxFeaturesViewerComponent,
    NgxFeaturesViewerLabelDirective,
    NgxFeaturesViewerTooltipDirective,
  ],
  template: `
    <ngx-structure-viewer [source]="null" [settings]="null" [loci]="null" />
    <ngx-sequence-viewer />
    <ngx-features-viewer>
      <ng-template ngx-features-viewer-label let-trace="trace">{{ trace.label }}</ng-template>
      <ng-template ngx-features-viewer-tooltip let-feature="feature">{{ feature.type }}</ng-template>
    </ngx-features-viewer>
  `,
})
export class AppComponent {}
EOF

cat > src/main.ts <<'EOF'
import { bootstrapApplication } from '@angular/platform-browser';
import { AppComponent } from './app/app.component';

bootstrapApplication(AppComponent).catch((err) => console.error(err));
EOF

# Budgets are irrelevant here (molstar alone exceeds the defaults).
npx ng build --configuration development

echo "Angular $MAJOR: OK ($APP)"
