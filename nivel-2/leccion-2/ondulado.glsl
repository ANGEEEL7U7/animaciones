void mainImage(out vec4 color, in vec2 posicion) {
    vec2 uv = posicion / iResolution.xy;

    float efectoOndulado = (
        sin((uv.x * 20.0) + iTime * 2.0) * 0.5 + 0.5
    ) * 0.025;
    float division = smoothstep(
        0.15,
        0.15,
        uv.y + efectoOndulado
    );
    vec3 resultado = mix(
        vec3(0,0,1),
        vec3(0,0,0.5),
        division
    );
    color = vec4(resultado,1);
}