varying vec2 our_uv;
varying vec3 our_norm;
varying vec3 our_pos;
uniform float time;
uniform vec3 lights[3];
uniform vec3 lightColors[3];
uniform vec3 spheres[50];
uniform float lightCount;
uniform float sphereCount;
/*
  O: line origin (tuple/vector x, y, z)
  D: line direction (tuple/vector x, y, z) - should be normalized
  C: sphere center (tuple/vector x, y, z)
  r: sphere radius
*/
float calcR(vec3 O,vec3 P, vec3 C,float r){
  vec3 D=P-O;
  vec3 L=C-O;

  float a = dot(D,D);
  float b = -2.0 * dot(D,L);
  float c = dot(L,L) - (r * r);

  float disc = b * b - 4.0 * a * c;

  if (disc < 0.0) return 1.0e6;
  //else return 0.0;
  float sqrt_disc = sqrt(disc);
  float t1 = (-b - sqrt_disc) / (2.0 * a);
  float t2 = (-b + sqrt_disc) / (2.0 * a);
  vec3 p1 = O+t1*D;
  vec3 p2 = O+t2*D;
  return min(length(p1-C),length(p2-C));
}

void main() {
    vec3 colorTotal;
    int i;
    for (i=0;i<int(lightCount);i++) {
      vec3 dir=(lights[i]-our_pos);
      float ldir=length(dir);
      if (ldir>0.0) {
        float angle=dot(our_norm,dir)/ldir;
        float dfact=1500.0/(ldir*ldir);
        int s;
        float notShaded=1.0;
        for (s=0;s<int(sphereCount);s++){
            float r=calcR(our_pos,lights[i],spheres[s],1.0);
            if (r>=0.0 && r<=1.0) notShaded=0.0;
        }
        colorTotal+=notShaded*lightColors[i]*angle*dfact; //+
          //vec3(fract(our_uv*4.0),0.0)/8.0;
      }
    }
    gl_FragColor=vec4(colorTotal+vec3(0.25,0.25,0.25),1.0);
}