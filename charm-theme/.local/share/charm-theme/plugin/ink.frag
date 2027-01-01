#version 440
// Paints a white-on-black picture in the theme's three-colour gradient. wallpaper/btw.py compiles this to ink.frag.qsb.
layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float gradStart;            // place in the gradient at the left edge of this picture, and how much of it the picture covers
    float gradSpan;
    float flow;                 // 0 is the old colours, 1 the new ones. In between the new ones run in from the left
    float shown;                // the picture is drawn up to here (0 to 1, left to right) ...
    float edge;                 // ... with a soft edge this wide
    float sway;                 // pushes the lower part sideways: the tail
    float swayFrom;
    vec4 oldA; vec4 oldB; vec4 oldC;
    vec4 newA; vec4 newB; vec4 newC;
};
layout(binding = 1) uniform sampler2D source;

vec3 ramp(vec3 a, vec3 b, vec3 c, float t) { return t < 0.5 ? mix(a, b, t * 2.0) : mix(b, c, t * 2.0 - 1.0); }

vec3 toLab(vec3 c) {
    c = pow(c, vec3(2.2));
    vec3 l = vec3(dot(c, vec3(0.4122, 0.5363, 0.0515)), dot(c, vec3(0.2119, 0.6807, 0.1074)), dot(c, vec3(0.0883, 0.2817, 0.6300)));
    l = pow(max(l, 0.0), vec3(1.0 / 3.0));
    return vec3(dot(l, vec3(0.2105, 0.7936, -0.0041)), dot(l, vec3(1.9780, -2.4286, 0.4506)), dot(l, vec3(0.0259, 0.7828, -0.8087)));
}
vec3 fromLab(vec3 c) {
    vec3 l = vec3(c.x + 0.3963 * c.y + 0.2158 * c.z, c.x - 0.1056 * c.y - 0.0639 * c.z, c.x - 0.0895 * c.y - 1.2915 * c.z);
    l = l * l * l;
    vec3 o = vec3(dot(l, vec3(4.0767, -3.3077, 0.2310)), dot(l, vec3(-1.2685, 2.6098, -0.3413)), dot(l, vec3(-0.0042, -0.7034, 1.7076)));
    return pow(clamp(o, 0.0, 1.0), vec3(1.0 / 2.2));
}
// A plain mix of opposite colours turns grey halfway, so this keeps them as vivid as the two it goes between.
vec3 blend(vec3 a, vec3 b, float t) {
    if (t <= 0.0) return a;
    if (t >= 1.0) return b;
    vec3 x = toLab(a), y = toLab(b), m = mix(x, y, t);
    m.yz *= mix(length(x.yz), length(y.yz), t) / max(length(m.yz), 0.02);
    return fromLab(m);
}

void main() {
    vec2 uv = qt_TexCoord0;
    float low = max(0.0, uv.y - swayFrom) / (1.0 - swayFrom);
    uv.x -= sway * low * low;
    float ink = texture(source, uv).r;
    ink *= 1.0 - smoothstep(shown - edge, shown, qt_TexCoord0.x);
    float t = clamp(gradStart + qt_TexCoord0.x * gradSpan, 0.0, 1.0);
    const float band = 0.45;
    float turned = smoothstep(0.0, 1.0, (flow * (1.0 + band) - t) / band);
    vec3 c = blend(ramp(oldA.rgb, oldB.rgb, oldC.rgb, t), ramp(newA.rgb, newB.rgb, newC.rgb, t), turned);
    fragColor = vec4(c, 1.0) * ink * qt_Opacity;
}
