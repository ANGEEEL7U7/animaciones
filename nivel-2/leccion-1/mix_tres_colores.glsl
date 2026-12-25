void mainImage(out vec4 color, in vec2 posicion) {
    vec2 uv = posicion / iResolution.xy;

    vec3 primerMix = mix(
        vec3(1,0,1),
        vec3(0.5,1,0),
        uv.x
    );

    vec3 combinacion = mix(
        primerMix,
        vec3(0.0, 0.8, 1.0),
        uv.y
    );

    color = vec4(combinacion,1);
}