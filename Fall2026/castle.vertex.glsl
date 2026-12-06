varying vec2 our_uv;
varying vec3 our_norm;
varying vec3 our_pos;

void main() {
    our_uv   = uv;
    our_norm = normalize(mat3(modelMatrix) * normal);          // world-space normal
    our_pos  = (modelMatrix * vec4(position, 1.0)).xyz;        // world-space position
    gl_Position = projectionMatrix * modelViewMatrix * vec4(position, 1.0);
}
