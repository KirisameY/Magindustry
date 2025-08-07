shader_type spatial;

uniform sampler2D Tex : source_color, filter_nearest;


void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 uv = UV;
	
	uv.y = mix(uv.y, mix(
		mod(uv.y + TIME / 5., 8.0/9.0),
		mod(uv.y + TIME / 5. - 8.0/9.0, 1.0/9.0) + 8.0/9.0,
		step(8.0/9.0, uv.y)
	), step(0.5, UV.x));
	// mod(TIME / 5.,8./9.) * step(0.5, UV.x);
	ALBEDO = texture(Tex, uv).rgb;
	// ALBEDO = vec3(0.1);
	
	METALLIC = 0.;
	SPECULAR = 0.;
	ROUGHNESS = 1.;
}