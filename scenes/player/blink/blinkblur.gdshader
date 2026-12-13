shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_linear_mipmap;
uniform float blur : hint_range(0.0, 1.0) = 0.0;

void fragment() {
    COLOR = vec4(textureLod(screen_tex, SCREEN_UV, blur * 4.0).rgb, blur);
}