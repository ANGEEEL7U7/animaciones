void mainImage(out vec4 color,in vec2 coordenadas) {
    vec2 uv = coordenadas / iResolution.xy;

    color = vec4(
        vec3(0,0,(uv.y - 0.25) / 0.75),
        1
    );
}