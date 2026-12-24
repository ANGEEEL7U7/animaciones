//Haz el degradado de negro a verde.
void mainImage(out vec4 pixelColor, in vec2 pixelCoord) {
    vec2 uv = pixelCoord / iResolution.xy;

    vec3 color = vec3(0,uv.x - 0.5,0);
    pixelColor = vec4(color,1);
}