shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_linear_mipmap;
uniform float pupil : hint_range(0.0, 1.0) = 0.5;

void fragment() {
    float over = smoothstep(0.5, 0.65, pupil);
    float under = 1.0 - smoothstep(0.35, 0.5, pupil);
    float off_center = abs(pupil - 0.5) * 2.0;

    float blur_lod = smoothstep(0.0, 1.0, off_center) * 4.0;
    vec3 picture = textureLod(screen_tex, SCREEN_UV, blur_lod).rgb;

    picture = pow(picture, vec3(mix(1.0, 3.0, under)));
    float black = under * 0.15;
    picture = max(picture - black, 0.0) / (1.0 - black);

    vec3 soft = textureLod(screen_tex, SCREEN_UV, 4.0).rgb;
    float brightness = max(soft.r, max(soft.g, soft.b));
    float threshold = mix(0.8, 0.15, over);
    float glow = max(brightness - threshold, 0.0);
    float strength = mix(0.0, 6.0, over);

    COLOR = vec4(picture + soft * glow * strength, 1.0);
}