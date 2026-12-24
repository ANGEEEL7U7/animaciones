void mainImage(out vec4 colorP, in vec2 coordP) {
    vec2 uv = coordP / iResolution.xy;
    float onda = sin(uv.x * 10.0 + iTime * 7.0) * 10.0 + 0.1;
    colorP = vec4(
        vec3(0,0,onda),
        1
    );
}