/*
Reto: que la mitad izquierda quede completamente 
negra y de ahí el rojo empiece a subir. Con lo que 
descubriste ya puedes.
*/
void mainImage(out vec4 pixelColor, in vec2 posicion) {
    vec2 uv = posicion / iResolution.xy;

    pixelColor = vec4(
        vec3((uv.x - 0.4) * 2.0,0,0),
        1.0
    );
}