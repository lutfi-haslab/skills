# Mode: 3D / Interactive (Three.js & R3F)

Use for interactive 3D hero scenes, product/hardware showcases, architectural/system visualizers, and spatial UI (`scene3d.html` / `scene.js`).

## Visual Direction (Anti-Slop 3D)
- **Geometry first**: Build clean architectural, industrial, or precision-sculptural forms (chamfered plates, glass prisms, modular monoliths, structured `InstancedMesh` grids, fine technical wireframes).
- **Explicit bans**: Never default to glowing neon torus knots, purple liquid blobs, rainbow shaders, or unmotivated floating particle clouds.
- **Material & lighting discipline**:
  - Use physically based materials (`MeshStandardMaterial` / `MeshPhysicalMaterial`) with deliberate surface contrast (matte carbon roughness `0.75–0.9`, brushed anodized metal `metalness: 0.85, roughness: 0.25`, subtle transmission glass).
  - Configure `renderer.toneMapping = THREE.ACESFilmicToneMapping`, `renderer.toneMappingExposure = 1.1`, and `renderer.outputColorSpace = THREE.SRGBColorSpace`.
  - Use a controlled 3-point or key + rim + subtle environment lighting rig—never flat unlit neon.

## Engineering & Performance Contract
- **DPR & Resize**: Cap pixel ratio with `renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2))` and update `camera.aspect`, `camera.updateProjectionMatrix()`, and `renderer.setSize(...)` on resize.
- **Controls & Camera**: Enable damped `OrbitControls` (`enableDamping = true`, `dampingFactor = 0.05`) with sensible `minDistance` / `maxDistance` / `maxPolarAngle` bounds so the user cannot clip inside the model or get lost.
- **Frame Loop**: Clamp frame delta (`Math.min(clock.getDelta(), 0.05)`) to avoid physics/motion jumps after tab switching.
- **Clean Disposal**: On unmount or teardown, cancel `requestAnimationFrame`, remove listeners, dispose `OrbitControls`, traverse the scene to dispose every `geometry`, `material`, and `texture`, and call `renderer.dispose()`.
