#include <flutter/runtime_effect.glsl>
uniform vec2 uSize;
uniform vec2 uCenter;
uniform sampler2D uScene;
out vec4 fragColor;
float box(vec2 p) {
  vec2 q = abs(p)-vec2(105.,48.)+vec2(24.);
  return length(max(q,0.))+min(max(q.x,q.y),0.)-24.;
}
void main() {
  vec2 p=FlutterFragCoord().xy;
  vec2 local=p-uCenter;
  float d=box(local);
  float dx=box(local+vec2(1.,0.))-box(local-vec2(1.,0.));
  float dy=box(local+vec2(0.,1.))-box(local-vec2(0.,1.));
  vec2 n=vec2(dx,dy)/max(length(vec2(dx,dy)),0.001);
  float rim=1.-smoothstep(0.,25.,-d);
  vec2 shift=n*rim*18.;
  vec2 uv=clamp((p+shift)/uSize,vec2(0.001),vec2(0.999));
  vec3 color=texture(uScene,uv).rgb;
  color=mix(color,vec3(.77,.85,.92),.075);
  color+=vec3(.16)*rim*max(0.,dot(n,normalize(vec2(-.8,-1.))));
  fragColor=vec4(color,1.-smoothstep(-1.,1.,d));
}
