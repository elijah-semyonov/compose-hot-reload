uniform float2 iResolution;
uniform float iTime;
uniform shader content;

const float PI = 3.14159265358979323846;
const float PI2 = PI * 2.0;

half4 main(vec2 fragCoord) {
    // Assuming max iTime is 1.0
    float progress = clamp(iTime, 0.0, 1.0);

    // Make it a bit faster in the beginning
    progress = pow(progress, 0.7);
    float waveWidth = 400.0;

    float maxDistance = length(iResolution) + waveWidth;
    float waveDistance = maxDistance * progress;
    float fragDistance = length(fragCoord);
    float waveDelta = waveDistance - fragDistance;

    // From 0 to 1
    float waveFactor = clamp(waveDelta / waveWidth, 0.0, 1.0);

    // Remap to 0 -> 1 -> 0 via sin wave
    float effectFactor = sin(waveFactor * PI);

    // Make the trailing part more flat
    if (waveFactor > 0.5) {
        effectFactor = pow(effectFactor, 6.0);
    }

    vec2 fragCoordOffset = normalize(fragCoord) * 40.0 * effectFactor;

    half4 highlightColor = half4(1.0);
    half highlightFactor = effectFactor * 0.7;
    half4 color = content.eval(fragCoord + fragCoordOffset);
    color = mix(color, highlightColor, highlightFactor);
    return color;
}