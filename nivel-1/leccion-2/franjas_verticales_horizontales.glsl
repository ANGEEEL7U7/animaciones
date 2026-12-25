void mainImage(out vec4 color,in vec2 coordenada) {
    vec2 uv = coordenada / iResolution.xy;
    //franjas verticales
    float ondaVertical = sin(uv.y * 20.0 + iTime) * 10.0 + 1.0;
    //franjas horizontales
    float ondaHorizontal = sin(uv.x * 20.0 + iTime) * 10.0 + 1.0;

    color = vec4(
        vec3(ondaVertical,ondaHorizontal,0),
        1
    );
}