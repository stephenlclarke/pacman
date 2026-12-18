# Include GPU rendering in Sonar coverage

## Prerequisites

The restored main scan was checked. No credentials are included.

## Steps to reproduce

Run the previous Sonar coverage job after the wgpu port.

## Expected behaviour

Coverage executes the GPU composition path and the normal unit suite.

## Actual behaviour

The GPU parity test is ignored by default, so the old coverage job never exercises the GPU pipeline. Main reports 53.2% coverage on new code and fails the 80% gate. The GPU test also has one wildcard-import finding.

## Environment

Rust, wgpu, cargo-llvm-cov and SonarCloud. Hosted coverage runs on Ubuntu without physical GPU hardware.

## Fix

Run normal tests and the opt-in GPU test under instrumentation, then merge their coverage. Install Mesa Vulkan on the hosted runner. Replace the wildcard import with explicit imports. Keep the quality gate and coverage scope unchanged.

## Compatibility and remaining risks

Coverage now requires a working adapter. Mesa Vulkan supplies software rendering for hosted CI; local machines can use their native GPU. Window event handling still needs native application checks and is not fully unit-covered.
