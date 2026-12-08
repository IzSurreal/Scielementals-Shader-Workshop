sampler uImage0 : register(s0);
sampler uImage1 : register(s1);
sampler uImage2 : register(s2);
sampler uImage3 : register(s3);

float3 uColor;
float3 uSecondaryColor;

float2 uScreenResolution;
float2 uScreenPosition;
float2 uTargetPosition;
float2 uDirection;

float uOpacity;
float uTime;
float uIntensity;
float uProgress;

float2 uImageSize1;
float2 uImageSize2;
float2 uImageSize3;
float2 uImageOffset;

float uSaturation;
float4 uSourceRect;
float2 uZoom;

float4 ConstellationShockwave(float2 coords : TEXCOORD0) : COLOR0
{
    float2 target = (uTargetPosition - uScreenPosition) / uScreenResolution;

    float2 delta = coords - target;
    delta.x *= uScreenResolution.x / uScreenResolution.y;

    float distanceFromCenter = length(delta) * uScreenResolution.y;
    float waveRadius = uProgress * uColor.x;

    float ring = saturate(1.0 - abs(distanceFromCenter - waveRadius) / uColor.y);

    float distortion = ring * uColor.z * uOpacity;

    float2 direction = normalize(delta + float2(0.0001, 0.0001));

    float2 distortedCoords = coords - direction * distortion / uScreenResolution;

    return tex2D(uImage0, distortedCoords);
}

technique Technique1
{
    pass ConstellationShockwave
    {
        PixelShader = compile ps_2_0 ConstellationShockwave();
    }
}
