#version 460 compatibility

#include "/lib/common.glsl"

uniform sampler2D lightmap;
uniform sampler2D gtexture;
uniform vec4 entityColor;

layout(location = 0) in vec2 texcoord;
layout(location = 1) in vec2 lmcoord;
layout(location = 2) in vec4 glcolor;

layout(location = 0) out vec4 color;

void main() {
    vec4 diffuse = texture(gtexture, texcoord) * glcolor;
    diffuse.rgb = mix(diffuse.rgb, entityColor.rgb, entityColor.a);
    vec4 lighting = texture(lightmap, lmcoord);
    color = diffuse * lighting;
    
    if (color.a < ALPHA_TEST_REF) discard;
}