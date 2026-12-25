//Haz que haya más franjas.
//Haz franjas horizontales.

void mainImage(out vec4 colorP,in vec2 coordP) {
    vec2 uv = coordP / iResolution.xy;
    float franjas = sin(uv.x * 30.0 + iTime) * 10.0 + 10.0;

    colorP = vec4(
        vec3(franjas,0,0),
        1
    );
}