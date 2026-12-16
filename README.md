# Container Alliance 3D Studio

Run locally with `python3 -m http.server 8765 --directory dist`. Open http://localhost:8765. This static demo needs a browser with WebGL 2. No external runtime services are used.

- dist/catalog.json maps stable part IDs to GLB basename, width, depth and height in meters. Replace the GLB under dist/glb, refresh the WebP thumbnail in dist/thumb, and update dimensions. Preserve shell node names, exterior paint material, Y up, +Z outward and floor pivot. Draco supported.
- dist/scene.js handles Three.js, lighting, shell cutouts, camera and placement offsets. dist/app.js holds the visible catalog, presets, layout checks and quote preview. The inventory includes spare parts not exposed in the editor.
- Wall coordinates are in 1 ft increments relative to the center. The placement rules reserve 0.21 m at either end and 0.12 m between adjacent parts for visual separation. These are demo assumptions, not fabrication specifications.
- Browser storage contains the design only. Delivery is a local simulation. No payment or submission endpoint is configured.

## Local preview on macOS

Double-click Start.command in Finder. Keep the Terminal window open during preview. Press Control+C to stop. Python 3 is required. Refresh the browser after editing the source files. Changes here stay local until the site is published again.

## Editing the prototype

The dist folder contains the actual editable site. There is no build step.

- index.html, style.css and v3.css define the page structure and appearance.
- app.js controls the flow, catalog, presets, dragging rules, undo and redo.
- placement.js defines default heights. Wall parts move vertically in one-inch steps. Doors remain at floor level.
- dimensions.js draws the measurement overlay. scene.js projects the model and handles pointer interaction.
- gallery, thumb, fonts and logo.svg contain visual assets. vendor contains Three.js, loaders, decoders and license information.
- Open GLB models in Blender using File > Import > glTF 2.0. The original Blender project files are not part of the web application.
