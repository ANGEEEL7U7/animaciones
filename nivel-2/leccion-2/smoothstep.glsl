void mainImage(out vec4 color, in vec2 posicion) {
    vec2 uv = posicion / iResolution.xy;

    float t = smoothstep(0.4, 0.6, uv.x);
    vec3 resultado = mix(vec3(1.0, 0.0, 1.0), vec3(0.0, 0.8, 1.0), t);

    color = vec4(resultado, 1.0);
}