# @biocomputingup/ngx-structure-viewer

## 5.2.0

### Patch Changes

- 59a2d71: Remove an import of `getLocusFromSet` from `representation.service`, which does not export it, so the library type-checks cleanly.

## 5.1.0

### Minor Changes

- 726fb27: One build now supports Angular 17 through 22. The packages are compiled with Angular 17 in partial-Ivy mode, and their `@angular/core`/`@angular/common` peer ranges cover every major from 17 to 22. The separate per-Angular release lines (0.x–5.0.x) are no longer maintained.

  `ngx-features-viewer` now declares its `uuid` dependency. It was imported before but never declared.

## 2.0.4

## 2.0.3

### Patch Changes

- Add chain property

## 2.0.1

### Patch Changes

- Reactivity refactoring for features viewer removing snapping labels and allow traces array update the rendering

## 2.0.0

### Major Changes

- d73ffcd: Update to Angular 19, create subsite for V2 and replacing root demo site with V2
- 66efcf4: Update typedoc to ^0.27 to avoid peerDeps conflict with typescript 5.8

## 1.0.1

### Patch Changes

- 435eb00: Update docs, update demo-builder script and setup changesets
