void mainImage(out vec4 color, in vec2 coordenada) {
    vec2 uv = coordenada / iResolution.xy;

    //resultado onda diagonal
    float ondaDiagonal = sin((uv.y + uv.x) * 30.0 + iTime) * 0.2 + 0.5;

    color = vec4(
        vec3(ondaDiagonal,0,0),
        1
    );
}