void mainImage(out vec4 color, in vec2 posicion) {
    vec2 uv = posicion / iResolution.xy;
    
    //primera posicion
    float division = smoothstep(0.49,0.51,uv.x);
    //segunda posicion
    float segundaDivision = smoothstep(0.0,0.0,uv.x);
    vec3 resultado = mix(
        vec3(0,0,1),
        vec3(1,0,0),
        segundaDivision
    );
    color = vec4(resultado,1);
}