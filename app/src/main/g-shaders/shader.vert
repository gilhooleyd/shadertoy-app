#version 310 es
precision highp float;

// Input Position 
layout(location = 0) in vec4 a_Position;

// Output to the fragment shader
layout(location = 0) out vec2 v_TexCoord;

// Uniform Buffer Object (UBO) for Vulkan
// 'FrameData' is the type name, 'Data' is the instance name.
layout(set = 0, binding = 0) uniform FrameData {
    float u_Time;
} Data; // <-- THIS IS THE REQUIRED FIX

void main() {
    // Note: The vertex shader doesn't use u_Time, but the uniform declaration must be present.
    gl_Position = a_Position;

    // Pass the texture/screen coordinates (0.0 to 1.0)
    v_TexCoord = (a_Position.xy + 1.0) * 0.5;
}
