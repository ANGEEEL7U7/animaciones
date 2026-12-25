void mainImage(out vec4 color, in vec2 posicion) {
    vec2 uv = posicion / iResolution.xy;

    //ondas
    float primerOnda = sin((uv.y - uv.x) + iTime * 3.0) * 0.5 + 0.5;
    float segundaOnda = sin((uv.y - uv.x) + iTime * 2.0) * 0.5 + 0.5;
    //colores
    vec3 primerColor = vec3(primerOnda, 0, 1);
    vec3 segundoColor = vec3(1, segundaOnda, 0);

    //mix
    vec3 combinacion = mix(primerColor, segundoColor, sin(uv.x * 30.0 + iTime) * 0.5 + 0.5);

    color = vec4(combinacion, 1);
}
