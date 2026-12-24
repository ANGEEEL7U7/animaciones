//¿De qué color es la esquina superior derecha con vec3(uv.x, uv.y, 0.0)?
// color amarillo

void mainImage(out vec4 pixelColor, in vec2 pixelCoord) {
    vec2 uv = pixelCoord / iResolution.xy;
    pixelColor = vec4(uv.x,uv.y,0.0,1);
}