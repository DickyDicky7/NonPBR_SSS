<div align="center">
<!--
<div align="center">
-->

# NonPBR Subsurface Scattering Shader
<!--
# NonPBR Subsurface Scattering Shader
-->

**A highly optimized, Non-Physically Based Rendering (Non-PBR) Subsurface Scattering (SSS) Shader for Unity's Universal Render Pipeline (URP).**
<!--
**A highly optimized, Non-Physically Based Rendering (Non-PBR) Subsurface Scattering (SSS) Shader for Unity's Universal Render Pipeline (URP).**
-->

---
<!--
---
-->

## Overview
<!--
## Overview
-->

This shader provides an efficient approach to rendering realistic human skin and translucent materials. Instead of using expensive Screen Space Subsurface Scattering or physical spatial integration, it employs a **Local Illumination Approximation**. This maps spatial diffusion effects into an angular domain evaluation, reducing an $O(N)$ operation to $O(1)$ per light source. While not physically correct in the strict PBR sense, it achieves visually plausible, energy-conserving diffuse profiles that mimic real subsurface scattering.
<!--
This shader provides an efficient approach to rendering realistic human skin and translucent materials. Instead of using expensive Screen Space Subsurface Scattering or physical spatial integration, it employs a **Local Illumination Approximation**. This maps spatial diffusion effects into an angular domain evaluation, reducing an $O(N)$ operation to $O(1)$ per light source. While not physically correct in the strict PBR sense, it achieves visually plausible, energy-conserving diffuse profiles that mimic real subsurface scattering.
-->

## Features
<!--
## Features
-->

**Subsurface Scattering Models**
<!--
**Subsurface Scattering Models**
-->
*   **Exponential:** Simulates exponential falloff with narrow and wide scattering lobes.
<!--
*   **Exponential:** Simulates exponential falloff with narrow and wide scattering lobes.
-->
*   **Gaussian:** Simulates a Gaussian distribution utilizing error function approximation for softer transitions.
<!--
*   **Gaussian:** Simulates a Gaussian distribution utilizing error function approximation for softer transitions.
-->
*   **Random Walk (Default):** Evaluates normalized diffusion splitting the profile into core and tail exponential functions, plus volumetric back-transmission for thin geometries.
<!--
*   **Random Walk (Default):** Evaluates normalized diffusion splitting the profile into core and tail exponential functions, plus volumetric back-transmission for thin geometries.
-->

**Material Properties**
<!--
**Material Properties**
-->
*   Base Albedo Texture & Tint
<!--
*   Base Albedo Texture & Tint
-->
*   Normal Map with Adjustable Strength
<!--
*   Normal Map with Adjustable Strength
-->
*   Specular Map & Tint
<!--
*   Specular Map & Tint
-->
*   Roughness Map
<!--
*   Roughness Map
-->
*   Index of Refraction (IOR)
<!--
*   Index of Refraction (IOR)
-->

**Artistic Lighting**
<!--
**Artistic Lighting**
-->
*   **Shadertoy-style Rim Lights:** Simulates artistic off-camera rim lights to accentuate silhouette details independently of scene lights (Left/Right Rim, Cheeks Rim).
<!--
*   **Shadertoy-style Rim Lights:** Simulates artistic off-camera rim lights to accentuate silhouette details independently of scene lights (Left/Right Rim, Cheeks Rim).
-->
*   **PBR Neutral Tonemapping:** Built-in tone mapping to preserve color integrity under intense lighting.
<!--
*   **PBR Neutral Tonemapping:** Built-in tone mapping to preserve color integrity under intense lighting.
-->
*   Overall Exposure & Ambient Light Strength controls.
<!--
*   Overall Exposure & Ambient Light Strength controls.
-->

**URP Integration**
<!--
**URP Integration**
-->
*   Fully compatible with Unity's Universal Render Pipeline.
<!--
*   Fully compatible with Unity's Universal Render Pipeline.
-->
*   Supports Main Light, Additional Lights (Forward/Forward+).
<!--
*   Supports Main Light, Additional Lights (Forward/Forward+).
-->
*   Cast and Receive Shadows.
<!--
*   Cast and Receive Shadows.
-->
*   Fog and Spherical Harmonics (Ambient) Integration.
<!--
*   Fog and Spherical Harmonics (Ambient) Integration.
-->

## Mathematical Approximation
<!--
## Mathematical Approximation
-->

The core concept relies on assuming smooth local curvature and a smooth irradiance gradient. Under these assumptions, the spatial convolution of the BSSRDF is mapped to an angular space modification of the diffuse lighting term `(N · L)`. This provides a fast, real-time friendly subsurface effect ideal for games and mobile/VR platforms.
<!--
The core concept relies on assuming smooth local curvature and a smooth irradiance gradient. Under these assumptions, the spatial convolution of the BSSRDF is mapped to an angular space modification of the diffuse lighting term `(N · L)`. This provides a fast, real-time friendly subsurface effect ideal for games and mobile/VR platforms.
-->

## Installation
<!--
## Installation
-->

1. Drop the `NonPBR_SSS.shader` and accompanying textures into your Unity project's `Assets` folder.
<!--
1. Drop the `NonPBR_SSS.shader` and accompanying textures into your Unity project's `Assets` folder.
-->
2. Right-click the shader and select **Create -> Material**.
<!--
2. Right-click the shader and select **Create -> Material**.
-->
3. Assign the newly created material to your models.
<!--
3. Assign the newly created material to your models.
-->
4. Adjust the Subsurface Scattering Type, Radius, Color, and Textures in the Material Inspector.
<!--
4. Adjust the Subsurface Scattering Type, Radius, Color, and Textures in the Material Inspector.
-->

</div>
<!--
</div>
-->
