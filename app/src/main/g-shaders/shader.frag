#version 310 es
precision highp float;

// Input from the vertex shader
layout(location = 0) in vec2 v_TexCoord;

// Output color (render target 0)
layout(location = 0) out vec4 fragColor;

// Uniform Buffer Object (UBO) for Vulkan
// 'FrameData' is the type name, 'Data' is the instance name.
layout(set = 0, binding = 0) uniform FrameData {
    float u_Time;
} Data; // <-- THIS IS THE REQUIRED FIX

float colorComponent(float position, float phase) {
    // Access the time variable using the instance name: Data.u_Time
    return 0.5 * (1.0 + sin(position * 20.0 + Data.u_Time + phase));
}

void main() {
    float pos = v_TexCoord.x + v_TexCoord.y;

    // Calculate the RGB components using sine waves
    float r = colorComponent(pos, 0.0);
    float g = colorComponent(pos, 2.0);
    float b = colorComponent(pos, 4.0);

    // Set the final output color
    fragColor = vec4(r, 0., 0., 1.0);
}
