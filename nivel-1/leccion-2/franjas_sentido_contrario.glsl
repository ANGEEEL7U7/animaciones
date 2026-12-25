void mainImage(out vec4 colorP, in vec2 coordP) {
    vec2 uv = coordP / iResolution.xy;
    float ondas = sin(uv.x * 40.0 - iTime * 2.0) * 0.2 + 0.5;

    colorP = vec4(
        vec3(0,ondas,0),
        1
    );
}