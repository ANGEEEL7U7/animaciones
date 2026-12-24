void mainImage(out vec4 colorP, in vec2 coorP) {
    vec2 uv = coorP / iResolution.xy;
    float onda = sin(uv.y * 20.0 + iTime) * 0.5 + 0.5;
    colorP = vec4(
        vec3(onda,sin(uv.x * 20.0 + iTime),0),
        1
    );
}