---
"@biocomputingup/ngx-features-viewer": patch
---

Scrolling down over the features viewer now scrolls the page once the viewer is fully zoomed out. During a single zoom-out gesture the page still doesn't move; the next scroll after that does. Scrolling up at maximum zoom and Ctrl+wheel (pinch) are still captured by the viewer.
