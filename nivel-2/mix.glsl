void mainImage(out vec4 color, in vec2 coordenada) {
    vec2 uv = coordenada /iResolution.xy;

    vec3 naranja = vec3(1,0.25,0);
    vec3 morado = vec3(1,0,1);

    vec3 resultado = mix(naranja,morado,uv.y);

    color = vec4(resultado,1);
}
