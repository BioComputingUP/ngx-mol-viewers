/*
 * Public API Surface of ngx-features-viewer
 */
export { NgxFeaturesViewerTooltipDirective } from './lib/ngx-features-viewer.component';
export { NgxFeaturesViewerLabelDirective } from './lib/ngx-features-viewer.component';
export { NgxFeaturesViewerComponent } from './lib/ngx-features-viewer.component';
export type { ContentSettings, Settings, TraceSettings } from './lib/settings';
export type { Sequence } from './lib/sequence';
export type { Trace, Traces, InternalTrace, Domain } from './lib/trace';
export type { SelectionContext } from './lib/services/initialize.service';
export type { Context } from './lib/services/tooltip.service';
export { TooltipService } from './lib/services/tooltip.service';
export type { Feature, FeatureType, BaseFeature } from './lib/features/feature';
export { featureIdentity } from './lib/features/feature';
export type { Locus, Range } from './lib/features/locus';
export type { Continuous } from './lib/features/continuous';
export type { DSSP, DSSPCode, DSSPShapes } from './lib/features/dssp';
export type { Pin } from './lib/features/pin';
export type { Poly } from './lib/features/poly';
