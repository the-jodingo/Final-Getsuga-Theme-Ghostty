// Fades and glides the terminal in when a tab, split or window becomes active.
const float DURATION = 0.28; // seconds
const float GLIDE = 14.0;    // pixels

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    float p = 1.0;
    if (iFocus > 0) p = clamp((iTime - iTimeFocus) / DURATION, 0.0, 1.0);
    float e = 1.0 - pow(1.0 - p, 3.0); // fast start, soft landing
    vec2 uv = fragCoord / iResolution.xy;
    uv.x = clamp(uv.x + (1.0 - e) * GLIDE / iResolution.x, 0.0, 1.0);
    vec4 c = texture(iChannel0, uv);
    fragColor = vec4(c.rgb * mix(0.35, 1.0, e), c.a);
}
