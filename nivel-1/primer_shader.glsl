/*
===============================================================================
 GUÍA RÁPIDA DE GLSL (SHADERTOY): mainImage, fragCoord, fragColor y vec
===============================================================================

 1. mainImage
 ------------------------------------------------------------------------------
 Es el punto de entrada de un fragment shader en plataformas como Shadertoy
 (no es una función nativa del estándar de GLSL). La GPU la ejecuta en paralelo
 una vez por cada píxel de la pantalla para decidir su color.

 Firma:
   void mainImage( out vec4 fragColor, in vec2 fragCoord )

 En GLSL puro (OpenGL, WebGL, Vulkan), todo shader arranca en void main().
 Shadertoy envuelve tu código dentro de un main() propio que inyecta variables
 globales (uniforms) como iResolution e iTime, y luego llama a mainImage.

 Ejemplo para adaptar un shader de Shadertoy a GLSL estándar (WebGL 1):
   uniform vec3 iResolution;
   uniform float iTime;

   void mainImage(out vec4 fragColor, in vec2 fragCoord) {
       vec2 uv = fragCoord / iResolution.xy;
       fragColor = vec4(uv, 0.5 + 0.5 * sin(iTime), 1.0);
   }

   void main() {
       mainImage(gl_FragColor, gl_FragCoord.xy);
   }
   // Nota: en WebGL 2 / GLSL ES 3.00 se declara "out vec4 outColor;" y se
   // llama con: mainImage(outColor, gl_FragCoord.xy);

 2. fragCoord (in vec2 -> entrada, solo lectura)
 ------------------------------------------------------------------------------
 Guarda la posición (x, y) en píxeles reales del píxel que la GPU está
 calculando en esa ejecución. El origen (0, 0) está abajo a la izquierda;
 x crece hacia la derecha y y crece hacia arriba.

 Lleva .5 porque la GPU evalúa el centro de cada píxel (un cuadro de 1 x 1):
 el primer píxel ocupa de 0.0 a 1.0, así que su centro es 0.5.

 Ejemplo en un lienzo de 800 x 600 (480,000 llamadas paralelas):
   - Abajo a la izquierda:  (0.5, 0.5)
   - Abajo a la derecha:    (799.5, 0.5)
   - Arriba a la izquierda: (0.5, 599.5)
   - Arriba a la derecha:   (799.5, 599.5)
   - Centro aproximado:     (400.5, 300.5) o (399.5, 299.5)

 Normalización habitual al rango [0.0, 1.0]:
   vec2 uv = fragCoord / iResolution.xy;
   // (0.0, 0.0) = abajo a la izquierda
   // (0.5, 0.5) = centro exacto
   // (1.0, 1.0) = arriba a la derecha

 3. fragColor (out vec4 -> salida)
 ------------------------------------------------------------------------------
 Vector donde debes guardar el color RGBA final del píxel antes de salir de la
 función (si no se asigna en alguna rama, queda con valor indefinido).
 Sus componentes van de 0.0 a 1.0 (no de 0 a 255):
   - Rojo puro opaco: vec4(1.0, 0.0, 0.0, 1.0)
   - Negro opaco:     vec4(0.0, 0.0, 0.0, 1.0)
   - Blanco opaco:    vec4(1.0)

 4. vec (vectores de números decimales float)
 ------------------------------------------------------------------------------
 Agrupa 2, 3 o 4 floats que la GPU procesa de golpe:
   - vec2: coordenadas 2D (fragCoord, uv)
   - vec3: posiciones 3D (x, y, z) o colores RGB (r, g, b)
   - vec4: colores RGBA (r, g, b, a) como fragColor
 Otras variantes por tipo: ivec (int), uvec (uint), bvec (bool).

 Creación y combinación:
   vec2 uv = vec2(0.2, 0.8);
   vec3 rojo = vec3(1.0, 0.0, 0.0);
   vec3 gris = vec3(0.5);         // Atajo: vec3(0.5, 0.5, 0.5)
   vec4 color = vec4(rojo, 1.0);  // Combina vec3 + 1 float = vec4

 Letras equivalentes y swizzling (reordenar o repetir componentes):
   - Posición: .x, .y, .z, .w
   - Color:    .r, .g, .b, .a
   - Textura:  .s, .t, .p, .q

   vec4 c = vec4(0.2, 0.5, 0.9, 1.0);
   vec3 soloRGB   = c.rgb;  // vec3(0.2, 0.5, 0.9)
   vec2 invertido = c.yx;   // vec2(0.5, 0.2)
   vec3 repetido  = c.rrr;  // vec3(0.2, 0.2, 0.2)
   // Sumar o multiplicar vectores del mismo tamaño opera elemento por elemento.

 5. Ejemplos completos en Shadertoy
 ------------------------------------------------------------------------------
 Ejemplo A - Degradado animado:
   void mainImage( out vec4 fragColor, in vec2 fragCoord )
   {
       vec2 uv = fragCoord / iResolution.xy;
       vec3 col = 0.5 + 0.5 * cos(iTime + uv.xyx + vec3(0, 2, 4));
       fragColor = vec4(col, 1.0);
   }

 Ejemplo B - Pintar de rojo el cuadrante inferior izquierdo (en 800 x 600):
   void mainImage(out vec4 fragColor, in vec2 fragCoord) {
       if (fragCoord.x < 400.0 && fragCoord.y < 300.0) {
           fragColor = vec4(1.0, 0.0, 0.0, 1.0); // Rojo: abajo a la izquierda
       } else {
           fragColor = vec4(0.1, 0.1, 0.1, 1.0); // Gris oscuro: el resto
       }
   }
===============================================================================
*/
void mainImage(out vec4 colorPixel, in vec2 posicionPixel) {
    vec2 uv = posicionPixel / iResolution.xy;

    vec3 colores = vec3(uv.x,0,1);
    colorPixel = vec4(colores,1);
}