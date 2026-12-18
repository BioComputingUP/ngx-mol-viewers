---
"@biocomputingup/ngx-features-viewer": minor
---

Export all public types from the package root, so consumers no longer need deep imports (which fail under `moduleResolution: "bundler"`). Newly exported: `Traces`, `Domain`, `ContentSettings`, `FeatureType`, `BaseFeature`, `Range`, `DSSPCode`, `DSSPShapes`. Replace any `@biocomputingup/ngx-features-viewer/lib/...` imports with imports from `@biocomputingup/ngx-features-viewer`.
