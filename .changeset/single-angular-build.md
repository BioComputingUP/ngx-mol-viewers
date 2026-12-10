---
"@biocomputingup/ngx-features-viewer": minor
"@biocomputingup/ngx-sequence-viewer": minor
"@biocomputingup/ngx-structure-viewer": minor
---

One build now supports Angular 17 through 22. The packages are compiled with Angular 17 in partial-Ivy mode, and their `@angular/core`/`@angular/common` peer ranges cover every major from 17 to 22. The separate per-Angular release lines (0.x–5.0.x) are no longer maintained.

`ngx-features-viewer` now declares its `uuid` dependency. It was imported before but never declared.
