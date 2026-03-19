Shader "Custom/NonPBR_SSS"
{
    Properties
    {
        [Header(Base Albedo)]
//      [Header(Base Albedo)]
        [MainColor] _BaseColor ("Base Color Tint", Color) = (1.0, 1.0, 1.0, 1)
//      [MainColor] _BaseColor ("Base Color Tint", Color) = (1.0, 1.0, 1.0, 1)
        [Toggle(_USE_ALBEDO_TEXTURE)] _UseAlbedoTexture("Use Albedo Texture", Float) = 1
//      [Toggle(_USE_ALBEDO_TEXTURE)] _UseAlbedoTexture("Use Albedo Texture", Float) = 1
        [MainTexture] _BaseMap ("Base Map (Albedo)", 2D) = "white" {}
//      [MainTexture] _BaseMap ("Base Map (Albedo)", 2D) = "white" {}

        [Header(Normal Maps)]
//      [Header(Normal Maps)]
        [Toggle(_USE_NORMAL_MAP)] _UseNormalMap("Use Normal Map", Float) = 1
//      [Toggle(_USE_NORMAL_MAP)] _UseNormalMap("Use Normal Map", Float) = 1
        [NoScaleOffset] _NormalMap ("Normal Map", 2D) = "bump" {}
//      [NoScaleOffset] _NormalMap ("Normal Map", 2D) = "bump" {}
        _NormalStrength ("Normal Strength", Range(0.0, 2.0)) = 1.0
//      _NormalStrength ("Normal Strength", Range(0.0, 2.0)) = 1.0

        [Header(Subsurface Scattering)]
//      [Header(Subsurface Scattering)]
        _SSSColor ("SSS Color", Color) = (0.90, 0.60, 0.55, 1)
//      _SSSColor ("SSS Color", Color) = (0.90, 0.60, 0.55, 1)
        _SSSRadius ("SSS Radius (RGB)", Vector) = (0.20, 0.20, 0.20, 1)
//      _SSSRadius ("SSS Radius (RGB)", Vector) = (0.20, 0.20, 0.20, 1)
        [KeywordEnum(Exponential, Gaussian, RandomWalk)] _SSSType ("SSS Type", Float) = 2
//      [KeywordEnum(Exponential, Gaussian, RandomWalk)] _SSSType ("SSS Type", Float) = 2
        _Thickness ("Thickness (For Random Walk)", Range(0.01, 5.0)) = 0.01
//      _Thickness ("Thickness (For Random Walk)", Range(0.01, 5.0)) = 0.01

        [Header(Specular)]
//      [Header(Specular)]
        _SSSSpecColor ("Specular Color Tint", Color) = (1.0, 0.7, 0.9, 1)
//      _SSSSpecColor ("Specular Color Tint", Color) = (1.0, 0.7, 0.9, 1)
        [Toggle(_USE_SPECULAR_TEXTURE)] _UseSpecularTexture("Use Specular Texture", Float) = 1
//      [Toggle(_USE_SPECULAR_TEXTURE)] _UseSpecularTexture("Use Specular Texture", Float) = 1
        [NoScaleOffset] _SpecMap ("Specular Map", 2D) = "white" {}
//      [NoScaleOffset] _SpecMap ("Specular Map", 2D) = "white" {}

        [Header(Roughness)]
//      [Header(Roughness)]
        _Roughness ("Roughness (Microfacet amount)", Range(0.001, 1.0)) = 0.2
//      _Roughness ("Roughness (Microfacet amount)", Range(0.001, 1.0)) = 0.2
        [Toggle(_USE_ROUGHNESS_TEXTURE)] _UseRoughnessTexture("Use Roughness Texture", Float) = 1
//      [Toggle(_USE_ROUGHNESS_TEXTURE)] _UseRoughnessTexture("Use Roughness Texture", Float) = 1
        [NoScaleOffset] _RoughnessMap ("Roughness Map (R)", 2D) = "white" {}
//      [NoScaleOffset] _RoughnessMap ("Roughness Map (R)", 2D) = "white" {}

        _IOR ("Index of Refraction", Range(1.0, 3.0)) = 1.4
//      _IOR ("Index of Refraction", Range(1.0, 3.0)) = 1.4

        _Exposure ("Overall Brightness (Exposure)", Range(0.1, 5.0)) = 1.0
//      _Exposure ("Overall Brightness (Exposure)", Range(0.1, 5.0)) = 1.0
        _AmbientStrength ("Ambient Light Strength", Range(0.0, 1.0)) = 0.5
//      _AmbientStrength ("Ambient Light Strength", Range(0.0, 1.0)) = 0.5
        [Toggle(_USE_SHADERTOY_RIM)] _UseShadertoyRim("Use Shadertoy Rim Light", Float) = 1
//      [Toggle(_USE_SHADERTOY_RIM)] _UseShadertoyRim("Use Shadertoy Rim Light", Float) = 1
        _ShadertoyRim ("Simulate Shadertoy Rim Light", Range(0.0, 1.0)) = 0.5
//      _ShadertoyRim ("Simulate Shadertoy Rim Light", Range(0.0, 1.0)) = 0.5
        _CheeksRim ("Cheeks Rim Light", Range(0.0, 1.0)) = 0.3
//      _CheeksRim ("Cheeks Rim Light", Range(0.0, 1.0)) = 0.3
    }
    SubShader
    {
        Tags
        {
            "RenderType" = "Opaque"
//          "RenderType" = "Opaque"
            "RenderPipeline" = "UniversalPipeline"
//          "RenderPipeline" = "UniversalPipeline"
            "Queue" = "Geometry"
//          "Queue" = "Geometry"
        }

        Pass
        {
            Name "ForwardLit"
//          Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
//          Tags { "LightMode" = "UniversalForward" }
            HLSLPROGRAM

            #pragma vertex ForwardVertex
//          #pragma vertex ForwardVertex
            #pragma fragment ForwardFragment
//          #pragma fragment ForwardFragment

            // URP standard multi_compiles required for proper lighting, shadows, and fog integration
            // URP standard multi_compiles required for proper lighting, shadows, and fog integration
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
//          #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
//          #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile _ _FORWARD_PLUS
//          #pragma multi_compile _ _FORWARD_PLUS
            #pragma multi_compile _ _LIGHT_COOKIES
//          #pragma multi_compile _ _LIGHT_COOKIES
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
//          #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
//          #pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH

            #pragma multi_compile_fog
//          #pragma multi_compile_fog
            #pragma multi_compile_instancing
//          #pragma multi_compile_instancing

            // Local Material Keywords allowing shader variant stripping to optimize build size
            // Local Material Keywords allowing shader variant stripping to optimize build size
            #pragma shader_feature_local _SSSTYPE_EXPONENTIAL _SSSTYPE_GAUSSIAN _SSSTYPE_RANDOMWALK
//          #pragma shader_feature_local _SSSTYPE_EXPONENTIAL _SSSTYPE_GAUSSIAN _SSSTYPE_RANDOMWALK
            #pragma shader_feature_local _USE_ALBEDO_TEXTURE
//          #pragma shader_feature_local _USE_ALBEDO_TEXTURE
            #pragma shader_feature_local _USE_SPECULAR_TEXTURE
//          #pragma shader_feature_local _USE_SPECULAR_TEXTURE
            #pragma shader_feature_local _USE_ROUGHNESS_TEXTURE
//          #pragma shader_feature_local _USE_ROUGHNESS_TEXTURE
            #pragma shader_feature_local _USE_NORMAL_MAP
//          #pragma shader_feature_local _USE_NORMAL_MAP
            #pragma shader_feature_local _USE_SHADERTOY_RIM
//          #pragma shader_feature_local _USE_SHADERTOY_RIM

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
//          #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
//          #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            // Small epsilon to prevent division by zero (half-precision safe)
            // Small epsilon to prevent division by zero (half-precision safe)
            // Ensures mathematical stability across different GPU architectures
            // Ensures mathematical stability across different GPU architectures
            // and precision limitations, specifically when calculating inverse profiles.
            // and precision limitations, specifically when calculating inverse profiles.
            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            #define SSS_EPS half(0.0001)

            // Defines the input structure for the vertex shader containing mesh data
            // Defines the input structure for the vertex shader containing mesh data
            struct ForwardVertexInput
            {
                float4 objectSpacePosition : POSITION;
//              float4 objectSpacePosition : POSITION;
                float3 objectSpaceNormal   : NORMAL;
//              float3 objectSpaceNormal   : NORMAL;
                float4 objectSpaceTangent  : TANGENT;
//              float4 objectSpaceTangent  : TANGENT;
                float2 textureCoordinates  : TEXCOORD0;
//              float2 textureCoordinates  : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
//              UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            // Defines the output from the vertex shader, passing interpolated data to the fragment shader
            // Defines the output from the vertex shader, passing interpolated data to the fragment shader
            struct ForwardVertexOutput
            {
                float4 clipSpacePosition         : SV_POSITION;
//              float4 clipSpacePosition         : SV_POSITION;
                float2 textureCoordinates        : TEXCOORD0;
//              float2 textureCoordinates        : TEXCOORD0;
                half3  worldSpaceNormal          : TEXCOORD1;
//              half3  worldSpaceNormal          : TEXCOORD1;
                half3  worldSpaceTangent         : TEXCOORD2;
//              half3  worldSpaceTangent         : TEXCOORD2;
                half4  worldSpaceBitangentAndFog : TEXCOORD3;   // Compactly packs xyz = bitangent, w = fogFactor into a single interpolator for performance optimization
//              half4  worldSpaceBitangentAndFog : TEXCOORD3;   // Compactly packs xyz = bitangent, w = fogFactor into a single interpolator for performance optimization
                float3 worldSpacePosition        : TEXCOORD4;
//              float3 worldSpacePosition        : TEXCOORD4;
                float4 shadowCoordinates         : TEXCOORD5;
//              float4 shadowCoordinates         : TEXCOORD5;
                UNITY_VERTEX_OUTPUT_STEREO
//              UNITY_VERTEX_OUTPUT_STEREO
            };

            TEXTURE2D(_BaseMap);       SAMPLER(sampler_BaseMap);
//          TEXTURE2D(_BaseMap);       SAMPLER(sampler_BaseMap);
            TEXTURE2D(_NormalMap);     SAMPLER(sampler_NormalMap);
//          TEXTURE2D(_NormalMap);     SAMPLER(sampler_NormalMap);
            TEXTURE2D(_SpecMap);       SAMPLER(sampler_SpecMap);
//          TEXTURE2D(_SpecMap);       SAMPLER(sampler_SpecMap);
            TEXTURE2D(_RoughnessMap);  SAMPLER(sampler_RoughnessMap);
//          TEXTURE2D(_RoughnessMap);  SAMPLER(sampler_RoughnessMap);

            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
//              float4 _BaseMap_ST;
                half4  _BaseColor;
//              half4  _BaseColor;
                half4  _SSSColor;
//              half4  _SSSColor;
                half4  _SSSRadius;
//              half4  _SSSRadius;
                half4  _SSSSpecColor;
//              half4  _SSSSpecColor;
                half   _Roughness;
//              half   _Roughness;
                half   _IOR;
//              half   _IOR;
                half   _Exposure;
//              half   _Exposure;
                half   _AmbientStrength;
//              half   _AmbientStrength;
                half   _ShadertoyRim;
//              half   _ShadertoyRim;
                half   _CheeksRim;
//              half   _CheeksRim;
                half   _NormalStrength;
//              half   _NormalStrength;
                half   _Thickness;
//              half   _Thickness;
            CBUFFER_END

            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            // Vertex Shader
            // Vertex Shader
            // Transforms object space data into world and clip space. Calculates
            // Transforms object space data into world and clip space. Calculates
            // required vectors (normal, tangent, bitangent) and shadow coordinates.
            // required vectors (normal, tangent, bitangent) and shadow coordinates.
            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            ForwardVertexOutput ForwardVertex(ForwardVertexInput input)
//          ForwardVertexOutput ForwardVertex(ForwardVertexInput input)
            {
                ForwardVertexOutput output = (ForwardVertexOutput)0;
//              ForwardVertexOutput output = (ForwardVertexOutput)0;
                UNITY_SETUP_INSTANCE_ID(input);
//              UNITY_SETUP_INSTANCE_ID(input);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
//              UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

                VertexPositionInputs positionInputs = GetVertexPositionInputs(input.objectSpacePosition.xyz);
//              VertexPositionInputs positionInputs = GetVertexPositionInputs(input.objectSpacePosition.xyz);
                VertexNormalInputs normalInputs = GetVertexNormalInputs(input.objectSpaceNormal, input.objectSpaceTangent);
//              VertexNormalInputs normalInputs = GetVertexNormalInputs(input.objectSpaceNormal, input.objectSpaceTangent);

                output.clipSpacePosition         = positionInputs.positionCS;
//              output.clipSpacePosition         = positionInputs.positionCS;
                output.worldSpacePosition        = positionInputs.positionWS;
//              output.worldSpacePosition        = positionInputs.positionWS;
                output.textureCoordinates        = input.textureCoordinates * _BaseMap_ST.xy + _BaseMap_ST.zw;
//              output.textureCoordinates        = input.textureCoordinates * _BaseMap_ST.xy + _BaseMap_ST.zw;
                output.worldSpaceNormal          = half3(normalInputs.normalWS);
//              output.worldSpaceNormal          = half3(normalInputs.normalWS);
                output.worldSpaceTangent         = half3(normalInputs.tangentWS);
//              output.worldSpaceTangent         = half3(normalInputs.tangentWS);
                // Precompute the bitangent and fog factor at the vertex level, packing them together to save on interpolator count.
                // Precompute the bitangent and fog factor at the vertex level, packing them together to save on interpolator count.
                output.worldSpaceBitangentAndFog = half4(normalInputs.bitangentWS, ComputeFogFactor(positionInputs.positionCS.z));
//              output.worldSpaceBitangentAndFog = half4(normalInputs.bitangentWS, ComputeFogFactor(positionInputs.positionCS.z));
                output.shadowCoordinates         = GetShadowCoord(positionInputs);
//              output.shadowCoordinates         = GetShadowCoord(positionInputs);

                return output;
//              return output;
            }

            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            // SSS and Surface Data Structures
            // SSS and Surface Data Structures
            // Encapsulates surface properties and precalculated subsurface
            // Encapsulates surface properties and precalculated subsurface
            // scattering variables for clean and modular function passing.
            // scattering variables for clean and modular function passing.
            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────

            // Contains final material properties after texture sampling and modifications
            // Contains final material properties after texture sampling and modifications
            struct CustomSurfaceData
            {
                half3 albedo;
//              half3 albedo;
                half3 specularTint;
//              half3 specularTint;
                half  roughnessSquared;
//              half  roughnessSquared;
                half  fresnelZero;
//              half  fresnelZero;
                half  thickness;
//              half  thickness;
            };

            // Holds precomputed inverse values for the selected SSS profile to
            // Holds precomputed inverse values for the selected SSS profile to
            // replace expensive divisions with cheaper multiplications in the fragment shader.
            // replace expensive divisions with cheaper multiplications in the fragment shader.
            struct SSSData
            {
                half3 scatterProfile;
//              half3 scatterProfile;
                half3 inverseScatterProfile;
//              half3 inverseScatterProfile;

                #if defined(_SSSTYPE_EXPONENTIAL)
                    half3 inverseProfileTimesThree;
//                  half3 inverseProfileTimesThree;
                    half3 sssDiffuseScale;
//                  half3 sssDiffuseScale;
                #elif defined(_SSSTYPE_GAUSSIAN)
                    half3 inverseSqrtTwoProfile;
//                  half3 inverseSqrtTwoProfile;
                    half3 inverseProfileSquaredTimesTwo;
//                  half3 inverseProfileSquaredTimesTwo;
                    half3 sssDiffuseScale;
//                  half3 sssDiffuseScale;
                #else // _SSSTYPE_RANDOMWALK
                    half3 inverseQuarterProfile;
//                  half3 inverseQuarterProfile;
                    half3 inverseTripleProfile;
//                  half3 inverseTripleProfile;
                    half3 sssDiffuseScale;
//                  half3 sssDiffuseScale;
                #endif
            };

            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            // Precompute SSS Data (Uniform across lights)
            // Precompute SSS Data (Uniform across lights)
            // Evaluates mathematical constants for the selected scattering profile.
            // Evaluates mathematical constants for the selected scattering profile.
            // This setup avoids redundant calculations inside the per-light loop.
            // This setup avoids redundant calculations inside the per-light loop.
            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            SSSData InitializeSSSData(half3 scatterProfile)
//          SSSData InitializeSSSData(half3 scatterProfile)
            {
                SSSData d = (SSSData)0;
//              SSSData d = (SSSData)0;
                d.scatterProfile = scatterProfile;
//              d.scatterProfile = scatterProfile;
                d.inverseScatterProfile = rcp(scatterProfile + SSS_EPS);
//              d.inverseScatterProfile = rcp(scatterProfile + SSS_EPS);

                #if defined(_SSSTYPE_EXPONENTIAL)
                    // Precompute factors for the exponential falloff model
                    // Precompute factors for the exponential falloff model
                    half3 profileTimesThree = scatterProfile * half(3.0);
//                  half3 profileTimesThree = scatterProfile * half(3.0);
                    d.inverseProfileTimesThree = rcp(profileTimesThree + SSS_EPS);
//                  d.inverseProfileTimesThree = rcp(profileTimesThree + SSS_EPS);

                    // Normalize the peak to ensure energy conservation
                    // Normalize the peak to ensure energy conservation
                    half3 normalizationPeak = half(1.0)
//                  half3 normalizationPeak = half(1.0)
                                            + half(0.125) * scatterProfile * exp(-d.inverseScatterProfile)
//                                          + half(0.125) * scatterProfile * exp(-d.inverseScatterProfile)
                                            + half(1.125) * scatterProfile * exp(-d.inverseProfileTimesThree);
//                                          + half(1.125) * scatterProfile * exp(-d.inverseProfileTimesThree);
                    d.sssDiffuseScale = rcp(normalizationPeak);
//                  d.sssDiffuseScale = rcp(normalizationPeak);

                #elif defined(_SSSTYPE_GAUSSIAN)
                    // Precompute factors for the gaussian blur approximation model
                    // Precompute factors for the gaussian blur approximation model
                    d.inverseSqrtTwoProfile = rcp(scatterProfile * half(1.41421356) + SSS_EPS);
//                  d.inverseSqrtTwoProfile = rcp(scatterProfile * half(1.41421356) + SSS_EPS);
                    d.inverseProfileSquaredTimesTwo = rcp(half(2.0) * scatterProfile * scatterProfile + SSS_EPS);
//                  d.inverseProfileSquaredTimesTwo = rcp(half(2.0) * scatterProfile * scatterProfile + SSS_EPS);

                    // Calculate normalization peak using Gaussian error function to maintain energy bounds
                    // Calculate normalization peak using Gaussian error function to maintain energy bounds
                    half3 peakErrorFunction = sign(d.inverseSqrtTwoProfile) * sqrt(half(1.0) - exp(half(-1.239) * d.inverseSqrtTwoProfile * d.inverseSqrtTwoProfile));
//                  half3 peakErrorFunction = sign(d.inverseSqrtTwoProfile) * sqrt(half(1.0) - exp(half(-1.239) * d.inverseSqrtTwoProfile * d.inverseSqrtTwoProfile));
                    half3 peakGaussian = half(0.39894228) * scatterProfile * exp(-d.inverseProfileSquaredTimesTwo);
//                  half3 peakGaussian = half(0.39894228) * scatterProfile * exp(-d.inverseProfileSquaredTimesTwo);
                    half3 normalizationPeak = (half(1.0) + peakErrorFunction) + peakGaussian;
//                  half3 normalizationPeak = (half(1.0) + peakErrorFunction) + peakGaussian;
                    d.sssDiffuseScale = rcp(normalizationPeak);
//                  d.sssDiffuseScale = rcp(normalizationPeak);

                #else // _SSSTYPE_RANDOMWALK
                    // Precompute factors for normalized diffusion (random walk) approach
                    // Precompute factors for normalized diffusion (random walk) approach
                    half3 quarterProfile = scatterProfile * half(0.25);
//                  half3 quarterProfile = scatterProfile * half(0.25);
                    half3 tripleProfile = scatterProfile * half(3.0);
//                  half3 tripleProfile = scatterProfile * half(3.0);
                    d.inverseQuarterProfile = rcp(quarterProfile + SSS_EPS);
//                  d.inverseQuarterProfile = rcp(quarterProfile + SSS_EPS);
                    d.inverseTripleProfile = rcp(tripleProfile + SSS_EPS);
//                  d.inverseTripleProfile = rcp(tripleProfile + SSS_EPS);

                    // Normalize peak based on the sum of core and tail scattering lobes
                    // Normalize peak based on the sum of core and tail scattering lobes
                    half3 normalizationPeak = half(1.0)
//                  half3 normalizationPeak = half(1.0)
                                            + half(0.25) * scatterProfile * exp(-d.inverseQuarterProfile)
//                                          + half(0.25) * scatterProfile * exp(-d.inverseQuarterProfile)
                                            + half(0.75) * scatterProfile * exp(-d.inverseTripleProfile);
//                                          + half(0.75) * scatterProfile * exp(-d.inverseTripleProfile);
                    d.sssDiffuseScale = rcp(normalizationPeak);
//                  d.sssDiffuseScale = rcp(normalizationPeak);
                #endif

                return d;
//              return d;
            }

            /*
            /*
            =================================================================================================
//          =================================================================================================
            Mathematical Proof: Non-PBR SSS vs The Rendering Equation
//          Mathematical Proof: Non-PBR SSS vs The Rendering Equation
            =================================================================================================
//          =================================================================================================
            The general Rendering Equation with Subsurface Scattering (BSSRDF) is defined as:
//          The general Rendering Equation with Subsurface Scattering (BSSRDF) is defined as:
               L_o(x_o, w_o) = ∫_A ∫_Ω S(x_i, w_i, x_o, w_o) L_i(x_i, w_i) (N_i · w_i) dw_i dA
//             L_o(x_o, w_o) = ∫_A ∫_Ω S(x_i, w_i, x_o, w_o) L_i(x_i, w_i) (N_i · w_i) dw_i dA

            Where:
//          Where:
               - x_o, w_o: Outgoing point and direction
//             - x_o, w_o: Outgoing point and direction
               - x_i, w_i: Incoming point and direction
//             - x_i, w_i: Incoming point and direction
               - S: The BSSRDF, which can be approximated as a spatial diffusion profile R(||x_i - x_o||)
//             - S: The BSSRDF, which can be approximated as a spatial diffusion profile R(||x_i - x_o||)

            Exact evaluation requires integrating over the surface area A, which is computationally
//          Exact evaluation requires integrating over the surface area A, which is computationally
            infeasible in real-time without screen-space techniques (Screen Space SSS).
//          infeasible in real-time without screen-space techniques (Screen Space SSS).

            This shader employs a Local Illumination Approximation. We make the assumption that:
//          This shader employs a Local Illumination Approximation. We make the assumption that:
            1. The local curvature is smooth.
//          1. The local curvature is smooth.
            2. The irradiance gradient is smooth.
//          2. The irradiance gradient is smooth.

            Under these assumptions, the spatial convolution ∫_A R(||x_i - x_o||) L_i(x_i) dA can be
//          Under these assumptions, the spatial convolution ∫_A R(||x_i - x_o||) L_i(x_i) dA can be
            mapped to an angular space modification of the diffuse lighting term (N · L).
//          mapped to an angular space modification of the diffuse lighting term (N · L).

            Proof of Approximation:
//          Proof of Approximation:
            Let normalDotLight = N · L. Standard Lambertian diffuse is max(0, N · L).
//          Let normalDotLight = N · L. Standard Lambertian diffuse is max(0, N · L).
            A spatial diffusion profile R(r) implies light bleeds into shadowed regions. In angular space,
//          A spatial diffusion profile R(r) implies light bleeds into shadowed regions. In angular space,
            this is equivalent to shifting and softening the diffuse term:
//          this is equivalent to shifting and softening the diffuse term:
               f_diffuse ≈ ∫_Ω D(N · L) L_i(w_i) dw_i
//             f_diffuse ≈ ∫_Ω D(N · L) L_i(w_i) dw_i

            Where D(N · L) is our custom diffuse profile.
//          Where D(N · L) is our custom diffuse profile.

            1. Exponential Profile:
//          1. Exponential Profile:
               Approximates R(r) ≈ e^(-r/d). In angular space, we use a sum of exponentials based on
//             Approximates R(r) ≈ e^(-r/d). In angular space, we use a sum of exponentials based on
               |N · L| to simulate the falloff of light penetrating the surface.
//             |N · L| to simulate the falloff of light penetrating the surface.

            2. Gaussian Profile:
//          2. Gaussian Profile:
               Approximates R(r) ≈ e^(-r^2 / 2v). Transferred to angular space via a Gaussian error
//             Approximates R(r) ≈ e^(-r^2 / 2v). Transferred to angular space via a Gaussian error
               function over (N · L).
//             function over (N · L).

            3. Random Walk:
//          3. Random Walk:
               Based on the Normalized Diffusion model (Burley 2015), R(r) is derived from volumetric
//             Based on the Normalized Diffusion model (Burley 2015), R(r) is derived from volumetric
               Monte Carlo random walks. We approximate this locally using a core and tail exponential
//             Monte Carlo random walks. We approximate this locally using a core and tail exponential
               falloff based on |N · L|, plus a thickness-based volumetric transmission term for backlighting.
//             falloff based on |N · L|, plus a thickness-based volumetric transmission term for backlighting.
               T = e^(-thickness / scatter_distance)
//             T = e^(-thickness / scatter_distance)

            Conclusion:
//          Conclusion:
            This shader reduces the O(N) spatial integration (where N is neighboring pixels/texels)
//          This shader reduces the O(N) spatial integration (where N is neighboring pixels/texels)
            to an O(1) analytical evaluation per light. It is NOT physically correct (hence "NonPBR")
//          to an O(1) analytical evaluation per light. It is NOT physically correct (hence "NonPBR")
            because it ignores actual geometric thickness (except for the backlight scalar) and high-frequency
//          because it ignores actual geometric thickness (except for the backlight scalar) and high-frequency
            irradiance details, but it achieves visually plausible energy-conserving diffuse profiles
//          irradiance details, but it achieves visually plausible energy-conserving diffuse profiles
            that mathematically mirror the analytical BSSRDF integrals for a semi-infinite plane.
//          that mathematically mirror the analytical BSSRDF integrals for a semi-infinite plane.
            =================================================================================================
//          =================================================================================================
            */
//          */

            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            // SSS Diffuse Profile — compile-time selected via keywords
            // SSS Diffuse Profile — compile-time selected via keywords
            // Computes the custom subsurface diffuse response for a specific light,
            // Computes the custom subsurface diffuse response for a specific light,
            // mapping spatial diffusion effects into angular domain evaluations.
            // mapping spatial diffusion effects into angular domain evaluations.
            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            half3 CalculateSubsurfaceScatteringProfile(half normalDotLight, half3 worldSpaceViewDirection, half3 worldSpaceLightDirection, CustomSurfaceData surf, SSSData sss)
//          half3 CalculateSubsurfaceScatteringProfile(half normalDotLight, half3 worldSpaceViewDirection, half3 worldSpaceLightDirection, CustomSurfaceData surf, SSSData sss)
            {
                half absoluteNormalDotLight = abs(normalDotLight);
//              half absoluteNormalDotLight = abs(normalDotLight);

                #if defined(_SSSTYPE_EXPONENTIAL)
                    // Computes the narrow and wide scattering lobes simulating exponential falloff.
                    // Computes the narrow and wide scattering lobes simulating exponential falloff.
                    half3 narrowLobe = half(0.125) * sss.scatterProfile * exp(-absoluteNormalDotLight * sss.inverseScatterProfile);
//                  half3 narrowLobe = half(0.125) * sss.scatterProfile * exp(-absoluteNormalDotLight * sss.inverseScatterProfile);
                    half3 wideLobe = half(1.125) * sss.scatterProfile * exp(-absoluteNormalDotLight * sss.inverseProfileTimesThree);
//                  half3 wideLobe = half(1.125) * sss.scatterProfile * exp(-absoluteNormalDotLight * sss.inverseProfileTimesThree);
                    half3 diffuseLobe = max(normalDotLight, half(0.0));
//                  half3 diffuseLobe = max(normalDotLight, half(0.0));

                    half3 sssDiffuse = diffuseLobe + narrowLobe + wideLobe;
//                  half3 sssDiffuse = diffuseLobe + narrowLobe + wideLobe;
                    return max(half3(0,0,0), sssDiffuse * sss.sssDiffuseScale);
//                  return max(half3(0,0,0), sssDiffuse * sss.sssDiffuseScale);

                #elif defined(_SSSTYPE_GAUSSIAN)
                    // Simulates a Gaussian distribution utilizing error function approximation for softer transitions.
                    // Simulates a Gaussian distribution utilizing error function approximation for softer transitions.
                    half3 errorFunctionArgument = normalDotLight * sss.inverseSqrtTwoProfile;
//                  half3 errorFunctionArgument = normalDotLight * sss.inverseSqrtTwoProfile;
                    half3 errorFunctionValue = sign(errorFunctionArgument) * sqrt(half(1.0) - exp(half(-1.239) * errorFunctionArgument * errorFunctionArgument));
//                  half3 errorFunctionValue = sign(errorFunctionArgument) * sqrt(half(1.0) - exp(half(-1.239) * errorFunctionArgument * errorFunctionArgument));
                    half3 gaussianLobe = half(0.39894228) * sss.scatterProfile * exp(-(normalDotLight * normalDotLight) * sss.inverseProfileSquaredTimesTwo);
//                  half3 gaussianLobe = half(0.39894228) * sss.scatterProfile * exp(-(normalDotLight * normalDotLight) * sss.inverseProfileSquaredTimesTwo);

                    half3 sssDiffuse = mad(normalDotLight, half(0.5), half(0.5)) * (half(1.0) + errorFunctionValue) + gaussianLobe;
//                  half3 sssDiffuse = mad(normalDotLight, half(0.5), half(0.5)) * (half(1.0) + errorFunctionValue) + gaussianLobe;
                    return max(half3(0,0,0), sssDiffuse * sss.sssDiffuseScale);
//                  return max(half3(0,0,0), sssDiffuse * sss.sssDiffuseScale);

                #else // _SSSTYPE_RANDOMWALK (default)
                    // Evaluates normalized diffusion by splitting the profile into core and tail exponential functions.
                    // Evaluates normalized diffusion by splitting the profile into core and tail exponential functions.
                    half3 randomWalkCore = half(0.25) * sss.scatterProfile * exp(-absoluteNormalDotLight * sss.inverseQuarterProfile);
//                  half3 randomWalkCore = half(0.25) * sss.scatterProfile * exp(-absoluteNormalDotLight * sss.inverseQuarterProfile);
                    half3 randomWalkTail = half(0.75) * sss.scatterProfile * exp(-(absoluteNormalDotLight * sqrt(absoluteNormalDotLight)) * sss.inverseTripleProfile);
//                  half3 randomWalkTail = half(0.75) * sss.scatterProfile * exp(-(absoluteNormalDotLight * sqrt(absoluteNormalDotLight)) * sss.inverseTripleProfile);
                    half3 diffuseLobe = max(normalDotLight, half(0.0));
//                  half3 diffuseLobe = max(normalDotLight, half(0.0));

                    half3 sssDiffuse = (diffuseLobe + randomWalkCore + randomWalkTail) * sss.sssDiffuseScale;
//                  half3 sssDiffuse = (diffuseLobe + randomWalkCore + randomWalkTail) * sss.sssDiffuseScale;

                    // Volumetric back-transmission: simulates light passing completely through thin geometries.
                    // Volumetric back-transmission: simulates light passing completely through thin geometries.
                    half backlightScattering = saturate(dot(worldSpaceViewDirection, -worldSpaceLightDirection) * half(0.5) + half(0.5));
//                  half backlightScattering = saturate(dot(worldSpaceViewDirection, -worldSpaceLightDirection) * half(0.5) + half(0.5));
                    half3 transmissionPower = surf.thickness * half(10.0) * sss.inverseScatterProfile;
//                  half3 transmissionPower = surf.thickness * half(10.0) * sss.inverseScatterProfile;

                    // Optimized calculation of pow(backlightScattering, transmissionPower) leveraging log2 and exp2 for better GPU performance.
                    // Optimized calculation of pow(backlightScattering, transmissionPower) leveraging log2 and exp2 for better GPU performance.
                    half log2Backlight = log2(max(backlightScattering, half(0.00001)));
//                  half log2Backlight = log2(max(backlightScattering, half(0.00001)));
                    half3 volumetricScattering = exp2(log2Backlight * transmissionPower) * sss.scatterProfile * half(2.0);
//                  half3 volumetricScattering = exp2(log2Backlight * transmissionPower) * sss.scatterProfile * half(2.0);

                    // Adds the volumetric transmission strictly to surfaces facing away from the light.
                    // Adds the volumetric transmission strictly to surfaces facing away from the light.
                    sssDiffuse += volumetricScattering * saturate(-normalDotLight * half(2.0));
//                  sssDiffuse += volumetricScattering * saturate(-normalDotLight * half(2.0));
                    return max(half3(0,0,0), sssDiffuse);
//                  return max(half3(0,0,0), sssDiffuse);
                #endif
            }

            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            // GGX NDF + Schlick Fresnel (shared specular, no branching)
            // GGX NDF + Schlick Fresnel (shared specular, no branching)
            // Calculates physically based specular reflections utilizing microfacet
            // Calculates physically based specular reflections utilizing microfacet
            // theory. Optimized for mobile and VR by reducing divergent paths.
            // theory. Optimized for mobile and VR by reducing divergent paths.
            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            half CalculateSpecularBRDF(half3 worldSpaceNormal, half3 worldSpaceLightDirection, half3 worldSpaceViewDirection, CustomSurfaceData surf)
//          half CalculateSpecularBRDF(half3 worldSpaceNormal, half3 worldSpaceLightDirection, half3 worldSpaceViewDirection, CustomSurfaceData surf)
            {
                half3 halfVector = SafeNormalize(worldSpaceLightDirection + worldSpaceViewDirection);
//              half3 halfVector = SafeNormalize(worldSpaceLightDirection + worldSpaceViewDirection);
                half normalDotHalf = saturate(dot(worldSpaceNormal, halfVector));
//              half normalDotHalf = saturate(dot(worldSpaceNormal, halfVector));
                half halfDotLight = saturate(dot(halfVector, worldSpaceLightDirection));
//              half halfDotLight = saturate(dot(halfVector, worldSpaceLightDirection));

                // GGX Normal Distribution Function: evaluates the statistical distribution of microfacets aligning with the half-vector.
                // GGX Normal Distribution Function: evaluates the statistical distribution of microfacets aligning with the half-vector.
                half ggxDenominator = mad(normalDotHalf * normalDotHalf, surf.roughnessSquared - half(1.0), half(1.0));
//              half ggxDenominator = mad(normalDotHalf * normalDotHalf, surf.roughnessSquared - half(1.0), half(1.0));
                half normalDistributionFunction = surf.roughnessSquared * rcp(PI * ggxDenominator * ggxDenominator);
//              half normalDistributionFunction = surf.roughnessSquared * rcp(PI * ggxDenominator * ggxDenominator);

                // Schlick's Approximation for Fresnel Reflectance: calculates the proportion of light reflected versus refracted at glancing angles.
                // Schlick's Approximation for Fresnel Reflectance: calculates the proportion of light reflected versus refracted at glancing angles.
                half oneMinusHalfDotLight = half(1.0) - halfDotLight;
//              half oneMinusHalfDotLight = half(1.0) - halfDotLight;
                half oneMinusHalfDotLightSquared = oneMinusHalfDotLight * oneMinusHalfDotLight;
//              half oneMinusHalfDotLightSquared = oneMinusHalfDotLight * oneMinusHalfDotLight;
                half oneMinusHalfDotLightToFifth = oneMinusHalfDotLightSquared * oneMinusHalfDotLightSquared * oneMinusHalfDotLight;
//              half oneMinusHalfDotLightToFifth = oneMinusHalfDotLightSquared * oneMinusHalfDotLightSquared * oneMinusHalfDotLight;
                half fresnelReflectance = surf.fresnelZero + (half(1.0) - surf.fresnelZero) * oneMinusHalfDotLightToFifth;
//              half fresnelReflectance = surf.fresnelZero + (half(1.0) - surf.fresnelZero) * oneMinusHalfDotLightToFifth;

                return fresnelReflectance * normalDistributionFunction;
//              return fresnelReflectance * normalDistributionFunction;
            }

            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            // Combined SSS + Specular lighting for a single light
            // Combined SSS + Specular lighting for a single light
            // Integrates custom subsurface scattering diffusion and specular
            // Integrates custom subsurface scattering diffusion and specular
            // reflections with the specific light's incoming radiance.
            // reflections with the specific light's incoming radiance.
            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            half3 CalculateDirectLighting(half3 worldSpaceNormal, half3 worldSpaceLightDirection, half3 worldSpaceViewDirection,
//          half3 CalculateDirectLighting(half3 worldSpaceNormal, half3 worldSpaceLightDirection, half3 worldSpaceViewDirection,
                                          half3 lightRadiance, CustomSurfaceData surf, SSSData sss)
//                                        half3 lightRadiance, CustomSurfaceData surf, SSSData sss)
            {
                half normalDotLight = dot(worldSpaceNormal, worldSpaceLightDirection);
//              half normalDotLight = dot(worldSpaceNormal, worldSpaceLightDirection);
                half clampedNormalDotLight = saturate(normalDotLight);
//              half clampedNormalDotLight = saturate(normalDotLight);

                half3 sssDiffuse = CalculateSubsurfaceScatteringProfile(normalDotLight, worldSpaceViewDirection, worldSpaceLightDirection, surf, sss);
//              half3 sssDiffuse = CalculateSubsurfaceScatteringProfile(normalDotLight, worldSpaceViewDirection, worldSpaceLightDirection, surf, sss);
                half specularReflection = CalculateSpecularBRDF(worldSpaceNormal, worldSpaceLightDirection, worldSpaceViewDirection, surf);
//              half specularReflection = CalculateSpecularBRDF(worldSpaceNormal, worldSpaceLightDirection, worldSpaceViewDirection, surf);

                return lightRadiance * (sssDiffuse * surf.albedo + clampedNormalDotLight * specularReflection * surf.specularTint);
//              return lightRadiance * (sssDiffuse * surf.albedo + clampedNormalDotLight * specularReflection * surf.specularTint);
            }

            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            // Fragment Shader
            // Fragment Shader
            // Core pixel shader execution. Processes texture sampling, assembles
            // Core pixel shader execution. Processes texture sampling, assembles
            // surface data, iterates through directional/punctual lights, and
            // surface data, iterates through directional/punctual lights, and
            // compiles the final visual output considering scattering and fog.
            // compiles the final visual output considering scattering and fog.
            // ──────────────────────────────────────────────────────────────
            // ──────────────────────────────────────────────────────────────
            half4 ForwardFragment(ForwardVertexOutput input) : SV_Target
//          half4 ForwardFragment(ForwardVertexOutput input) : SV_Target
            {
                // ── Normal mapping ──
                // ── Normal mapping ──
                // Unpacks tangent-space normals from texture and converts to world-space coordinates.
                // Unpacks tangent-space normals from texture and converts to world-space coordinates.
                #if defined(_USE_NORMAL_MAP)
                    half4 normalMapSample = SAMPLE_TEXTURE2D(_NormalMap, sampler_NormalMap, input.textureCoordinates);
//                  half4 normalMapSample = SAMPLE_TEXTURE2D(_NormalMap, sampler_NormalMap, input.textureCoordinates);
                    half3 tangentSpaceNormal = UnpackNormalScale(normalMapSample, _NormalStrength);
//                  half3 tangentSpaceNormal = UnpackNormalScale(normalMapSample, _NormalStrength);
                    half3 worldSpaceTangent = normalize(input.worldSpaceTangent);
//                  half3 worldSpaceTangent = normalize(input.worldSpaceTangent);
                    half3 worldSpaceBitangent = normalize(input.worldSpaceBitangentAndFog.xyz);
//                  half3 worldSpaceBitangent = normalize(input.worldSpaceBitangentAndFog.xyz);
                    half3 worldSpaceVertexNormal = normalize(input.worldSpaceNormal);
//                  half3 worldSpaceVertexNormal = normalize(input.worldSpaceNormal);
                    half3 worldSpaceNormal = normalize(tangentSpaceNormal.x * worldSpaceTangent + tangentSpaceNormal.y * worldSpaceBitangent + tangentSpaceNormal.z * worldSpaceVertexNormal);
//                  half3 worldSpaceNormal = normalize(tangentSpaceNormal.x * worldSpaceTangent + tangentSpaceNormal.y * worldSpaceBitangent + tangentSpaceNormal.z * worldSpaceVertexNormal);
                #else
                    half3 worldSpaceNormal = normalize(input.worldSpaceNormal);
//                  half3 worldSpaceNormal = normalize(input.worldSpaceNormal);
                #endif
                half3 worldSpaceViewDirection = half3(normalize(GetCameraPositionWS() - input.worldSpacePosition));
//              half3 worldSpaceViewDirection = half3(normalize(GetCameraPositionWS() - input.worldSpacePosition));

                // ── InputData (minimal init for GetMainLight / Forward+) ──
                // ── InputData (minimal init for GetMainLight / Forward+) ──
                // Structures Unity's Universal Render Pipeline required global input data.
                // Structures Unity's Universal Render Pipeline required global input data.
                InputData inputData = (InputData)0;
//              InputData inputData = (InputData)0;
                inputData.positionWS             = input.worldSpacePosition;
//              inputData.positionWS             = input.worldSpacePosition;
                inputData.positionCS             = input.clipSpacePosition;
//              inputData.positionCS             = input.clipSpacePosition;
                inputData.normalWS               = worldSpaceNormal;
//              inputData.normalWS               = worldSpaceNormal;
                inputData.viewDirectionWS        = worldSpaceViewDirection;
//              inputData.viewDirectionWS        = worldSpaceViewDirection;
                inputData.shadowCoord            = input.shadowCoordinates;
//              inputData.shadowCoord            = input.shadowCoordinates;
                inputData.fogCoord               = input.worldSpaceBitangentAndFog.w;
//              inputData.fogCoord               = input.worldSpaceBitangentAndFog.w;
                inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.clipSpacePosition);
//              inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(input.clipSpacePosition);

                // ── Precompute Surface and SSS Data ──
                // ── Precompute Surface and SSS Data ──
                // Samples textures based on keywords and prepares surface structure with final PBR values.
                // Samples textures based on keywords and prepares surface structure with final PBR values.
                CustomSurfaceData surf;
//              CustomSurfaceData surf;
                #if defined(_USE_ALBEDO_TEXTURE)
                    surf.albedo = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, input.textureCoordinates).rgb * _BaseColor.rgb;
//                  surf.albedo = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, input.textureCoordinates).rgb * _BaseColor.rgb;
                #else
                    surf.albedo = _BaseColor.rgb;
//                  surf.albedo = _BaseColor.rgb;
                #endif

                #if defined(_USE_ROUGHNESS_TEXTURE)
                    half surfaceRoughness = SAMPLE_TEXTURE2D(_RoughnessMap, sampler_RoughnessMap, input.textureCoordinates).r * _Roughness;
//                  half surfaceRoughness = SAMPLE_TEXTURE2D(_RoughnessMap, sampler_RoughnessMap, input.textureCoordinates).r * _Roughness;
                #else
                    half surfaceRoughness = _Roughness;
//                  half surfaceRoughness = _Roughness;
                #endif
                surf.roughnessSquared = max(surfaceRoughness * surfaceRoughness, SSS_EPS);
//              surf.roughnessSquared = max(surfaceRoughness * surfaceRoughness, SSS_EPS);

                #if defined(_USE_SPECULAR_TEXTURE)
                    surf.specularTint = SAMPLE_TEXTURE2D(_SpecMap, sampler_SpecMap, input.textureCoordinates).rgb * _SSSSpecColor.rgb;
//                  surf.specularTint = SAMPLE_TEXTURE2D(_SpecMap, sampler_SpecMap, input.textureCoordinates).rgb * _SSSSpecColor.rgb;
                #else
                    surf.specularTint = _SSSSpecColor.rgb;
//                  surf.specularTint = _SSSSpecColor.rgb;
                #endif

                // Translates the Index of Refraction (IOR) into Fresnel reflectance at normal incidence (F0).
                // Translates the Index of Refraction (IOR) into Fresnel reflectance at normal incidence (F0).
                half f0 = (_IOR - half(1.0)) * rcp(_IOR + half(1.0));
//              half f0 = (_IOR - half(1.0)) * rcp(_IOR + half(1.0));
                surf.fresnelZero = f0 * f0;
//              surf.fresnelZero = f0 * f0;
                surf.thickness = _Thickness;
//              surf.thickness = _Thickness;

                SSSData sss = InitializeSSSData(_SSSRadius.rgb * _SSSColor.rgb);
//              SSSData sss = InitializeSSSData(_SSSRadius.rgb * _SSSColor.rgb);

                // ── Main Light ──
                // ── Main Light ──
                // Evaluates shading contribution from the primary directional light (e.g. the sun).
                // Evaluates shading contribution from the primary directional light (e.g. the sun).
                half3 finalRadiance = half3(0, 0, 0);
//              half3 finalRadiance = half3(0, 0, 0);
                Light mainLight = GetMainLight(inputData.shadowCoord, inputData.positionWS, half4(1, 1, 1, 1));
//              Light mainLight = GetMainLight(inputData.shadowCoord, inputData.positionWS, half4(1, 1, 1, 1));
                half3 mainLightRadiance = half3(mainLight.color) * half(mainLight.distanceAttenuation * mainLight.shadowAttenuation);
//              half3 mainLightRadiance = half3(mainLight.color) * half(mainLight.distanceAttenuation * mainLight.shadowAttenuation);
                finalRadiance += CalculateDirectLighting(worldSpaceNormal, half3(mainLight.direction), worldSpaceViewDirection,
//              finalRadiance += CalculateDirectLighting(worldSpaceNormal, half3(mainLight.direction), worldSpaceViewDirection,
                                                         mainLightRadiance, surf, sss);
//                                                       mainLightRadiance, surf, sss);

                // ── Additional Lights ──
                // ── Additional Lights ──
                // Loops through secondary punctual lights (point, spot) contributing to the fragment.
                // Loops through secondary punctual lights (point, spot) contributing to the fragment.
                #if defined(_ADDITIONAL_LIGHTS) || defined(_ADDITIONAL_LIGHTS_VERTEX) || defined(_FORWARD_PLUS)
                    uint additionalLightCount = GetAdditionalLightsCount();
//                  uint additionalLightCount = GetAdditionalLightsCount();
                    LIGHT_LOOP_BEGIN(additionalLightCount)
//                  LIGHT_LOOP_BEGIN(additionalLightCount)
                        Light additionalLight = GetAdditionalLight(lightIndex, inputData.positionWS, half4(1, 1, 1, 1));
//                      Light additionalLight = GetAdditionalLight(lightIndex, inputData.positionWS, half4(1, 1, 1, 1));
                        half3 additionalLightRadiance = half3(additionalLight.color) * half(additionalLight.distanceAttenuation * additionalLight.shadowAttenuation);
//                      half3 additionalLightRadiance = half3(additionalLight.color) * half(additionalLight.distanceAttenuation * additionalLight.shadowAttenuation);
                        finalRadiance += CalculateDirectLighting(worldSpaceNormal, half3(additionalLight.direction), worldSpaceViewDirection,
//                      finalRadiance += CalculateDirectLighting(worldSpaceNormal, half3(additionalLight.direction), worldSpaceViewDirection,
                                                                 additionalLightRadiance, surf, sss);
//                                                               additionalLightRadiance, surf, sss);
                    LIGHT_LOOP_END
//                  LIGHT_LOOP_END
                #endif

                // ── Shadertoy-style rim lights ──
                // ── Shadertoy-style rim lights ──
                // Simulates artistic off-camera rim lights to accentuate silhouette details independently of scene lights.
                // Simulates artistic off-camera rim lights to accentuate silhouette details independently of scene lights.
                #if defined(_USE_SHADERTOY_RIM)
                {
                    half3 rimLightColor = half3(1.0, 1.0, 1.0) * _ShadertoyRim;
//                  half3 rimLightColor = half3(1.0, 1.0, 1.0) * _ShadertoyRim;
                    half3 cheeksRimColor = half3(1.0, 0.8, 0.8) * _CheeksRim;
//                  half3 cheeksRimColor = half3(1.0, 0.8, 0.8) * _CheeksRim;
                    half3 leftRimDirection  = SafeNormalize(half3(-1.0, 0.4, 0.5) - half(0.1) * worldSpaceViewDirection);
//                  half3 leftRimDirection  = SafeNormalize(half3(-1.0, 0.4, 0.5) - half(0.1) * worldSpaceViewDirection);
                    half3 rightRimDirection = SafeNormalize(half3( 1.0, 0.4, 0.5) - half(0.1) * worldSpaceViewDirection);
//                  half3 rightRimDirection = SafeNormalize(half3( 1.0, 0.4, 0.5) - half(0.1) * worldSpaceViewDirection);
                    half3 cheeksRimDirection = SafeNormalize(half3(0.0, -0.6, 0.6) - half(0.1) * worldSpaceViewDirection);
//                  half3 cheeksRimDirection = SafeNormalize(half3(0.0, -0.6, 0.6) - half(0.1) * worldSpaceViewDirection);
                    finalRadiance += CalculateDirectLighting(worldSpaceNormal, leftRimDirection, worldSpaceViewDirection,
//                  finalRadiance += CalculateDirectLighting(worldSpaceNormal, leftRimDirection, worldSpaceViewDirection,
                                                             rimLightColor, surf, sss);
//                                                           rimLightColor, surf, sss);
                    finalRadiance += CalculateDirectLighting(worldSpaceNormal, rightRimDirection, worldSpaceViewDirection,
//                  finalRadiance += CalculateDirectLighting(worldSpaceNormal, rightRimDirection, worldSpaceViewDirection,
                                                             rimLightColor, surf, sss);
//                                                           rimLightColor, surf, sss);
                    finalRadiance += CalculateDirectLighting(worldSpaceNormal, cheeksRimDirection, worldSpaceViewDirection,
//                  finalRadiance += CalculateDirectLighting(worldSpaceNormal, cheeksRimDirection, worldSpaceViewDirection,
                                                             cheeksRimColor, surf, sss);
//                                                           cheeksRimColor, surf, sss);
                }
                #endif

                // ── Ambient + final ──
                // ── Ambient + final ──
                // Integrates spherical harmonics environmental lighting, applies exposure, and mixes depth fog.
                // Integrates spherical harmonics environmental lighting, applies exposure, and mixes depth fog.
                finalRadiance += SampleSH(worldSpaceNormal) * (_AmbientStrength * surf.albedo);
//              finalRadiance += SampleSH(worldSpaceNormal) * (_AmbientStrength * surf.albedo);
                finalRadiance *= _Exposure;
//              finalRadiance *= _Exposure;
                finalRadiance  = MixFog(finalRadiance, input.worldSpaceBitangentAndFog.w);
//              finalRadiance  = MixFog(finalRadiance, input.worldSpaceBitangentAndFog.w);

                // ── PBR Neutral Tonemapping ──
//              // ── PBR Neutral Tonemapping ──
                const half startCompression = half(0.8 - 0.04);
//              const half startCompression = half(0.8 - 0.04);
                const half desaturation = half(0.15);
//              const half desaturation = half(0.15);
                half x = min(finalRadiance.r, min(finalRadiance.g, finalRadiance.b));
//              half x = min(finalRadiance.r, min(finalRadiance.g, finalRadiance.b));
                half offset = x < half(0.08) ? x - half(6.25) * x * x : half(0.04);
//              half offset = x < half(0.08) ? x - half(6.25) * x * x : half(0.04);
                finalRadiance -= offset;
//              finalRadiance -= offset;
                half peak = max(finalRadiance.r, max(finalRadiance.g, finalRadiance.b));
//              half peak = max(finalRadiance.r, max(finalRadiance.g, finalRadiance.b));
                if (peak >= startCompression)
//              if (peak >= startCompression)
                {
//              {
                    half d = half(1.0) - startCompression;
//                  half d = half(1.0) - startCompression;
                    half newPeak = half(1.0) - d * d / (peak + d - startCompression);
//                  half newPeak = half(1.0) - d * d / (peak + d - startCompression);
                    finalRadiance *= newPeak / peak;
//                  finalRadiance *= newPeak / peak;
                    half g = half(1.0) - half(1.0) / (desaturation * (peak - newPeak) + half(1.0));
//                  half g = half(1.0) - half(1.0) / (desaturation * (peak - newPeak) + half(1.0));
                    finalRadiance = lerp(finalRadiance, half3(newPeak, newPeak, newPeak), g);
//                  finalRadiance = lerp(finalRadiance, half3(newPeak, newPeak, newPeak), g);
                }
//              }

                return half4(finalRadiance, 1.0);
//              return half4(finalRadiance, 1.0);
            }
            ENDHLSL
        }

        Pass
        {
            Name "ShadowCaster"
//          Name "ShadowCaster"
            Tags { "LightMode" = "ShadowCaster" }
//          Tags { "LightMode" = "ShadowCaster" }
            ZWrite On
//          ZWrite On
            ColorMask 0
//          ColorMask 0

            HLSLPROGRAM
            #pragma vertex ShadowCasterVertex
//          #pragma vertex ShadowCasterVertex
            #pragma fragment ShadowCasterFragment
//          #pragma fragment ShadowCasterFragment
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
//          #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            #pragma multi_compile_instancing
//          #pragma multi_compile_instancing

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
//          #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
//          #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"
//          #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"

            float3 _LightDirection;
//          float3 _LightDirection;
            float3 _LightPosition;
//          float3 _LightPosition;

            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
//              float4 _BaseMap_ST;
                half4  _BaseColor;
//              half4  _BaseColor;
                half4  _SSSColor;
//              half4  _SSSColor;
                half4  _SSSRadius;
//              half4  _SSSRadius;
                half4  _SSSSpecColor;
//              half4  _SSSSpecColor;
                half   _Roughness;
//              half   _Roughness;
                half   _IOR;
//              half   _IOR;
                half   _Exposure;
//              half   _Exposure;
                half   _AmbientStrength;
//              half   _AmbientStrength;
                half   _ShadertoyRim;
//              half   _ShadertoyRim;
                half   _CheeksRim;
//              half   _CheeksRim;
                half   _NormalStrength;
//              half   _NormalStrength;
                half   _Thickness;
//              half   _Thickness;
            CBUFFER_END

            // Defines input data needed for casting shadows, capturing position and normal.
            // Defines input data needed for casting shadows, capturing position and normal.
            struct ShadowCasterVertexInput
            {
                float4 objectSpacePosition : POSITION;
//              float4 objectSpacePosition : POSITION;
                float3 objectSpaceNormal   : NORMAL;
//              float3 objectSpaceNormal   : NORMAL;
                UNITY_VERTEX_INPUT_INSTANCE_ID
//              UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            // Defines output data required for the shadow pass, transferring clip space position.
            // Defines output data required for the shadow pass, transferring clip space position.
            struct ShadowCasterVertexOutput
            {
                float4 clipSpacePosition : SV_POSITION;
//              float4 clipSpacePosition : SV_POSITION;
                UNITY_VERTEX_OUTPUT_STEREO
//              UNITY_VERTEX_OUTPUT_STEREO
            };

            // Processes the vertex to generate shadow maps, applying required shadow biases to prevent acne.
            // Processes the vertex to generate shadow maps, applying required shadow biases to prevent acne.
            ShadowCasterVertexOutput ShadowCasterVertex(ShadowCasterVertexInput input)
//          ShadowCasterVertexOutput ShadowCasterVertex(ShadowCasterVertexInput input)
            {
                ShadowCasterVertexOutput output = (ShadowCasterVertexOutput)0;
//              ShadowCasterVertexOutput output = (ShadowCasterVertexOutput)0;
                UNITY_SETUP_INSTANCE_ID(input);
//              UNITY_SETUP_INSTANCE_ID(input);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
//              UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

                float3 worldSpacePosition = TransformObjectToWorld(input.objectSpacePosition.xyz);
//              float3 worldSpacePosition = TransformObjectToWorld(input.objectSpacePosition.xyz);
                float3 worldSpaceNormal = TransformObjectToWorldNormal(input.objectSpaceNormal);
//              float3 worldSpaceNormal = TransformObjectToWorldNormal(input.objectSpaceNormal);

                #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
                    float3 worldSpaceLightDirection = normalize(_LightPosition.xyz - worldSpacePosition);
//                  float3 worldSpaceLightDirection = normalize(_LightPosition.xyz - worldSpacePosition);
                #else
                    float3 worldSpaceLightDirection = _LightDirection;
//                  float3 worldSpaceLightDirection = _LightDirection;
                #endif

                float4 clipSpacePosition = TransformWorldToHClip(ApplyShadowBias(worldSpacePosition, worldSpaceNormal, worldSpaceLightDirection));
//              float4 clipSpacePosition = TransformWorldToHClip(ApplyShadowBias(worldSpacePosition, worldSpaceNormal, worldSpaceLightDirection));

                #if UNITY_REVERSED_Z
                    clipSpacePosition.z = min(clipSpacePosition.z, clipSpacePosition.w * UNITY_NEAR_CLIP_VALUE);
//                  clipSpacePosition.z = min(clipSpacePosition.z, clipSpacePosition.w * UNITY_NEAR_CLIP_VALUE);
                #else
                    clipSpacePosition.z = max(clipSpacePosition.z, clipSpacePosition.w * UNITY_NEAR_CLIP_VALUE);
//                  clipSpacePosition.z = max(clipSpacePosition.z, clipSpacePosition.w * UNITY_NEAR_CLIP_VALUE);
                #endif

                output.clipSpacePosition = clipSpacePosition;
//              output.clipSpacePosition = clipSpacePosition;
                return output;
//              return output;
            }

            // Simple fragment shader for shadow casting; depth is handled automatically, so we return 0.
            // Simple fragment shader for shadow casting; depth is handled automatically, so we return 0.
            half4 ShadowCasterFragment(ShadowCasterVertexOutput input) : SV_Target
//          half4 ShadowCasterFragment(ShadowCasterVertexOutput input) : SV_Target
            {
                return 0;
//              return 0;
            }
            ENDHLSL
        }

        Pass
        {
            Name "DepthNormals"
//          Name "DepthNormals"
            Tags { "LightMode" = "DepthNormals" }
//          Tags { "LightMode" = "DepthNormals" }
            ZWrite On
//          ZWrite On
            Cull Back
//          Cull Back

            HLSLPROGRAM
            #pragma vertex DepthNormalsVertex
//          #pragma vertex DepthNormalsVertex
            #pragma fragment DepthNormalsFragment
//          #pragma fragment DepthNormalsFragment
            #pragma multi_compile_instancing
//          #pragma multi_compile_instancing
            #pragma shader_feature_local _USE_NORMAL_MAP
//          #pragma shader_feature_local _USE_NORMAL_MAP

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
//          #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            TEXTURE2D(_NormalMap);     SAMPLER(sampler_NormalMap);
//          TEXTURE2D(_NormalMap);     SAMPLER(sampler_NormalMap);

            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
//              float4 _BaseMap_ST;
                half4  _BaseColor;
//              half4  _BaseColor;
                half4  _SSSColor;
//              half4  _SSSColor;
                half4  _SSSRadius;
//              half4  _SSSRadius;
                half4  _SSSSpecColor;
//              half4  _SSSSpecColor;
                half   _Roughness;
//              half   _Roughness;
                half   _IOR;
//              half   _IOR;
                half   _Exposure;
//              half   _Exposure;
                half   _AmbientStrength;
//              half   _AmbientStrength;
                half   _ShadertoyRim;
//              half   _ShadertoyRim;
                half   _CheeksRim;
//              half   _CheeksRim;
                half   _NormalStrength;
//              half   _NormalStrength;
                half   _Thickness;
//              half   _Thickness;
            CBUFFER_END

            // Input structure for generating depth and normal textures. Requires tangents for proper normal mapping.
            // Input structure for generating depth and normal textures. Requires tangents for proper normal mapping.
            struct DepthNormalsVertexInput
            {
                float4 objectSpacePosition : POSITION;
//              float4 objectSpacePosition : POSITION;
                float3 objectSpaceNormal   : NORMAL;
//              float3 objectSpaceNormal   : NORMAL;
                float4 objectSpaceTangent  : TANGENT;
//              float4 objectSpaceTangent  : TANGENT;
                float2 textureCoordinates  : TEXCOORD0;
//              float2 textureCoordinates  : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
//              UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            // Output structure passing necessary vectors to render accurate surface normals to screen buffers.
            // Output structure passing necessary vectors to render accurate surface normals to screen buffers.
            struct DepthNormalsVertexOutput
            {
                float4 clipSpacePosition   : SV_POSITION;
//              float4 clipSpacePosition   : SV_POSITION;
                float2 textureCoordinates  : TEXCOORD0;
//              float2 textureCoordinates  : TEXCOORD0;
                half3  worldSpaceNormal    : TEXCOORD1;
//              half3  worldSpaceNormal    : TEXCOORD1;
                half3  worldSpaceTangent   : TEXCOORD2;
//              half3  worldSpaceTangent   : TEXCOORD2;
                half3  worldSpaceBitangent : TEXCOORD3;
//              half3  worldSpaceBitangent : TEXCOORD3;
                UNITY_VERTEX_OUTPUT_STEREO
//              UNITY_VERTEX_OUTPUT_STEREO
            };

            // Computes tangent space basis vectors for normal mapping in the depth-normals prepass.
            // Computes tangent space basis vectors for normal mapping in the depth-normals prepass.
            DepthNormalsVertexOutput DepthNormalsVertex(DepthNormalsVertexInput input)
//          DepthNormalsVertexOutput DepthNormalsVertex(DepthNormalsVertexInput input)
            {
                DepthNormalsVertexOutput output = (DepthNormalsVertexOutput)0;
//              DepthNormalsVertexOutput output = (DepthNormalsVertexOutput)0;
                UNITY_SETUP_INSTANCE_ID(input);
//              UNITY_SETUP_INSTANCE_ID(input);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
//              UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);

                float3 worldSpaceNormal    = TransformObjectToWorldNormal(input.objectSpaceNormal);
//              float3 worldSpaceNormal    = TransformObjectToWorldNormal(input.objectSpaceNormal);
                float3 worldSpaceTangent   = TransformObjectToWorldDir(input.objectSpaceTangent.xyz);
//              float3 worldSpaceTangent   = TransformObjectToWorldDir(input.objectSpaceTangent.xyz);
                float  tangentSign         = input.objectSpaceTangent.w * GetOddNegativeScale();
//              float  tangentSign         = input.objectSpaceTangent.w * GetOddNegativeScale();
                float3 worldSpaceBitangent = cross(worldSpaceNormal, worldSpaceTangent) * tangentSign;
//              float3 worldSpaceBitangent = cross(worldSpaceNormal, worldSpaceTangent) * tangentSign;

                output.clipSpacePosition   = TransformObjectToHClip(input.objectSpacePosition.xyz);
//              output.clipSpacePosition   = TransformObjectToHClip(input.objectSpacePosition.xyz);
                output.textureCoordinates  = input.textureCoordinates * _BaseMap_ST.xy + _BaseMap_ST.zw;
//              output.textureCoordinates  = input.textureCoordinates * _BaseMap_ST.xy + _BaseMap_ST.zw;
                output.worldSpaceNormal    = half3(worldSpaceNormal);
//              output.worldSpaceNormal    = half3(worldSpaceNormal);
                output.worldSpaceTangent   = half3(worldSpaceTangent);
//              output.worldSpaceTangent   = half3(worldSpaceTangent);
                output.worldSpaceBitangent = half3(worldSpaceBitangent);
//              output.worldSpaceBitangent = half3(worldSpaceBitangent);
                return output;
//              return output;
            }

            // Outputs the calculated normal for use by screen-space effects like SSAO or SSR.
            // Outputs the calculated normal for use by screen-space effects like SSAO or SSR.
            half4 DepthNormalsFragment(DepthNormalsVertexOutput input) : SV_Target
//          half4 DepthNormalsFragment(DepthNormalsVertexOutput input) : SV_Target
            {
                #if defined(_USE_NORMAL_MAP)
                    half4 normalMapSample = SAMPLE_TEXTURE2D(_NormalMap, sampler_NormalMap, input.textureCoordinates);
//                  half4 normalMapSample = SAMPLE_TEXTURE2D(_NormalMap, sampler_NormalMap, input.textureCoordinates);
                    half3 tangentSpaceNormal = UnpackNormalScale(normalMapSample, _NormalStrength);
//                  half3 tangentSpaceNormal = UnpackNormalScale(normalMapSample, _NormalStrength);
                    half3 T = normalize(input.worldSpaceTangent);
//                  half3 T = normalize(input.worldSpaceTangent);
                    half3 B = normalize(input.worldSpaceBitangent);
//                  half3 B = normalize(input.worldSpaceBitangent);
                    half3 N = normalize(input.worldSpaceNormal);
//                  half3 N = normalize(input.worldSpaceNormal);
                    half3 worldSpaceNormal = normalize(tangentSpaceNormal.x * T + tangentSpaceNormal.y * B + tangentSpaceNormal.z * N);
//                  half3 worldSpaceNormal = normalize(tangentSpaceNormal.x * T + tangentSpaceNormal.y * B + tangentSpaceNormal.z * N);
                #else
                    half3 worldSpaceNormal = normalize(input.worldSpaceNormal);
//                  half3 worldSpaceNormal = normalize(input.worldSpaceNormal);
                #endif
                return half4(worldSpaceNormal, 0.0);
//              return half4(worldSpaceNormal, 0.0);
            }
            ENDHLSL
        }

        Pass
        {
            Name "DepthOnly"
//          Name "DepthOnly"
            Tags { "LightMode" = "DepthOnly" }
//          Tags { "LightMode" = "DepthOnly" }
            ZWrite On
//          ZWrite On
            ColorMask 0
//          ColorMask 0

            HLSLPROGRAM
            #pragma vertex DepthOnlyVertex
//          #pragma vertex DepthOnlyVertex
            #pragma fragment DepthOnlyFragment
//          #pragma fragment DepthOnlyFragment
            #pragma multi_compile_instancing
//          #pragma multi_compile_instancing

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
//          #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
//              float4 _BaseMap_ST;
                half4  _BaseColor;
//              half4  _BaseColor;
                half4  _SSSColor;
//              half4  _SSSColor;
                half4  _SSSRadius;
//              half4  _SSSRadius;
                half4  _SSSSpecColor;
//              half4  _SSSSpecColor;
                half   _Roughness;
//              half   _Roughness;
                half   _IOR;
//              half   _IOR;
                half   _Exposure;
//              half   _Exposure;
                half   _AmbientStrength;
//              half   _AmbientStrength;
                half   _ShadertoyRim;
//              half   _ShadertoyRim;
                half   _CheeksRim;
//              half   _CheeksRim;
                half   _NormalStrength;
//              half   _NormalStrength;
                half   _Thickness;
//              half   _Thickness;
            CBUFFER_END

            // Defines input data necessary just to output depth values.
            // Defines input data necessary just to output depth values.
            struct DepthOnlyVertexInput
            {
                float4 objectSpacePosition : POSITION;
//              float4 objectSpacePosition : POSITION;
                UNITY_VERTEX_INPUT_INSTANCE_ID
//              UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            // Outputs only clip space position to render object depth.
            // Outputs only clip space position to render object depth.
            struct DepthOnlyVertexOutput
            {
                float4 clipSpacePosition : SV_POSITION;
//              float4 clipSpacePosition : SV_POSITION;
                UNITY_VERTEX_OUTPUT_STEREO
//              UNITY_VERTEX_OUTPUT_STEREO
            };

            // Calculates the clip space position for depth writing purposes.
            // Calculates the clip space position for depth writing purposes.
            DepthOnlyVertexOutput DepthOnlyVertex(DepthOnlyVertexInput input)
//          DepthOnlyVertexOutput DepthOnlyVertex(DepthOnlyVertexInput input)
            {
                DepthOnlyVertexOutput output = (DepthOnlyVertexOutput)0;
//              DepthOnlyVertexOutput output = (DepthOnlyVertexOutput)0;
                UNITY_SETUP_INSTANCE_ID(input);
//              UNITY_SETUP_INSTANCE_ID(input);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
//              UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(output);
                output.clipSpacePosition = TransformObjectToHClip(input.objectSpacePosition.xyz);
//              output.clipSpacePosition = TransformObjectToHClip(input.objectSpacePosition.xyz);
                return output;
//              return output;
            }

            // Blank fragment shader as the goal is only to write to the depth buffer.
            // Blank fragment shader as the goal is only to write to the depth buffer.
            half4 DepthOnlyFragment(DepthOnlyVertexOutput input) : SV_Target
//          half4 DepthOnlyFragment(DepthOnlyVertexOutput input) : SV_Target
            {
                return 0;
//              return 0;
            }
            ENDHLSL
        }
    }
    Fallback "Universal Render Pipeline/Lit"
}