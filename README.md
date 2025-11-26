# ShaderToy App

This is an example app for running shader toy programs within android.

This is heavily copied from the Hello Vulkan example of:

 - https://github.com/android/ndk-samples/

Shader Toy programs that don't use channel information can be run
in this app by copying the code into the `shader.frag` file.

The shader included in this app is from:

- https://www.shadertoy.com/view/4ccfRn

## Build and Run

1. Clone the repository
1. Open the whole project in Android Studio
1. Install CMake 4.1.0 via the SDK Manager (must be done manually until https://issuetracker.google.com/443137057 is fixed).
1. Sync gradle
1. Click the play button to run the sample
