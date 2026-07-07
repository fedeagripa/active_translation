# Changelog

## [0.1.0] - 2026-03-30

### Added
- Initial release of ActiveTranslate
- Capture → Translate → Refine → Freeze loop architecture
- Runtime ERB Template Handler for auto-extracting UI strings
- Context-aware AI translation via background jobs (AiAdapter)
- Turbo Streams live broadcast of translations
- Visual Heatmap inspector with color-coded overlay states
- Inline Turbo Frame editing for translation refinement
- O(1) memory-mapped hash snapshot for zero-DB production
- Stimulus controllers for client-side string registration and heatmap
- Rake task for freezing DB entries into production cache
