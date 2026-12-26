void mainImage(out vec4 color, in vec2 posicion) {
    vec2 uv = posicion / iResolution.xy;
    
    float division = smoothstep(
        sin(0.5 + iTime),
        sin(0.5 + iTime),
        uv.x
    );
    vec3 resultado = mix(
        vec3(0,0,1),
        vec3(1,0,0),
        division
    );
    color = vec4(resultado,1);
}

//correccion
/*
void mainImage(out vec4 color, in vec2 posicion) {
    vec2 uv = posicion / iResolution.xy;
    
    float borde = sin(iTime) * 0.5 + 0.5;

    float division = smoothstep(
        borde - 0.01, 
        borde + 0.01, 
        uv.x
    );
    vec3 resultado = mix(
        vec3(0,0,1),
        vec3(1,0,0),
        division
    );
    color = vec4(resultado,1);
}

*/