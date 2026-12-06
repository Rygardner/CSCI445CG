 varying vec2 our_uv;
 varying vec3 our_norm;
 varying vec3 our_pos;
uniform float time;
uniform vec3 lights[10];
uniform vec3 lightColors[10];
uniform vec3 spheres[10];

void main() {
    vec3 color=vec3(1.0,1.0,0.0);
    gl_FragColor=vec4(color,0.25);
}