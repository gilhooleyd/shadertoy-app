#version 450

vec2 positions[3] = vec2[](
  // bottom left.
  vec2(-1.0, -1.0),
  // far right.
  vec2(3.0, -1.0),
  // far top.
  vec2(-1.0, 3.0)
);

void main() {
    gl_Position = vec4(positions[gl_VertexIndex], 0.0, 1.0);
}