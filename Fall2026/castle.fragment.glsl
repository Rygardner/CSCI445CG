varying vec2 our_uv;
varying vec3 our_norm;
varying vec3 our_pos;

// NUM_TORCHES is supplied by the material's `defines` in castle.html
uniform sampler2D map;
uniform vec2  repeat;
uniform float time;
uniform vec3  torchPos[NUM_TORCHES];
uniform float torchOn[NUM_TORCHES];   // 1.0 = lit, 0.0 = off
uniform vec3  torchColor;
uniform float torchRadius;

void main() {
    //Texture color (apply the tiling ourselves)
    vec3 base = texture2D(map, our_uv * repeat).rgb;
    vec3 n    = normalize(our_norm);

    //A little ambient light so the room isn't pitch black
    vec3 light = vec3(0.08);

    //Add the contribution of every torch
    for (int i = 0; i < NUM_TORCHES; i++) {
        float phase = float(i) * 1.7;   // offset so torches don't flicker in sync

        //Flame wobble: move the light source slightly over time
        vec3 lp = torchPos[i] + 0.05 * vec3(sin(time * 5.0 + phase),
                                            sin(time * 7.0 + phase),
                                            cos(time * 4.3 + phase));

        //Flicker: two sine waves at odd frequencies so the pattern doesn't look regular
        float flicker = 0.85 + 0.15 * sin(time * 13.0 + phase) * sin(time * 7.7 + 1.3 + phase);

        //Distance falloff with a hard cutoff at torchRadius
        vec3  toLight = lp - our_pos;
        float d       = length(toLight);
        float atten   = clamp(1.0 - d / torchRadius, 0.0, 1.0);
        atten *= atten; // smoother fade

        // Diffuse (Lambert): surfaces facing the torch get more light
        float diffuse = max(dot(n, toLight / d), 0.0);

        light += torchOn[i] * torchColor * diffuse * atten * flicker * 1.5;
    }

    gl_FragColor = vec4(base * light, 1.0);
    #include <colorspace_fragment>
}
