void mainImage(out vec4 color, in vec2 posicion) {
    vec2 uv = posicion /iResolution.xy;

    vec3 morado = vec3(0.25,0,0.75);
    vec3 moradoOscuro = vec3(0.25,0.0,0.30);

    vec3 combinacion = mix(morado,moradoOscuro,uv.x);

    color = vec4(combinacion,1);
}
