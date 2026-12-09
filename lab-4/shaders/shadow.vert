#version 450
layout(location = 0) in vec3 position;
layout(std140, set = 0, binding = 0) uniform Scene {
    mat4 viewProjection;
    vec4 cameraPosition, ambient, directionalDirection, directionalColorIntensity;
    ivec4 lightCounts;
    mat4 lightViewProjection;
    vec4 shadowParameters;
} scene;
layout(std140, set = 1, binding = 0) uniform Model {
    mat4 model, normalMatrix;
    vec4 albedo, specularShininess;
} object;
void main() {
    gl_Position = scene.lightViewProjection * object.model * vec4(position, 1);
}
