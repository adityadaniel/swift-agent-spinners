# AgentSpinnersExample

Demo app showcasing all 55 spinners from the parent SPM library in a category-tabbed grid.

## Setup

```bash
cd Example
xcodegen generate
open AgentSpinnersExample.xcodeproj
```

Then pick the `AgentSpinnersExample` scheme and run on any iOS 16+ simulator.

## Why xcodegen

The `.xcodeproj` is regenerated from `project.yml` and gitignored. Edits to source go through Xcode normally; structural changes (new file groups, dependencies) go through `project.yml` + `xcodegen generate`.
