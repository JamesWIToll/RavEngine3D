#version 460

//required structs and prepocessor defines
#define LIGHT_TYPE_DIR 0
#define LIGHT_TYPE_POS 1
#define MAX_LIGHTS 50
#define PI 3.14159
struct Material {
    vec3 diffuseColor;
    vec3 specColor;
    vec3 ambientColor;
    vec3 emissiveColor;
    float opacity;
    float shininess;
    float shininessStrength;
    float metallicFactor;
    float roughnessFactor;
    bool useDiffTex;
    bool useSpecTex;
    bool useAmbTex;
    bool useEmisTex;
    bool useNormTex;
    sampler2D diffTex;
    sampler2D specTex;
    sampler2D ambTex;
    sampler2D emisTex;
    sampler2D normTex;
};

struct Light {
    vec3 color;
    vec3 posDir;
    int type;
    float intensity;
    float radius;
};
struct ShaderData 
{
    mat4 uModel;
    mat4 uView;
    mat4 uProjection;
    Light[MAX_LIGHTS] uLights;
    int uNumLights;
    Material uMaterial;
    vec3 uCamPos;
}

layout (location = 0) in vec3 aPos;
layout (location = 1) in vec3 aNormal;
layout (location = 2) in vec3 aTangent;
layout (location = 3) in vec2 aUV_0;

out vec2 TexCoord;
out vec3 Normal;
out vec3 WorldPos;
out mat3 TBN;


uniform ShaderData shaderData;
mat4 uModel;
mat4 uProjection;
mat4 uView;

void main() {
    uModel = shaderData.uModel;
    uProjection = shaderData.uProjection;
    uView = shaderData.uView;

    TexCoord = aUV_0;

    Normal = (transpose(inverse(uModel)) * vec4(aNormal, 1.0f)).xyz;
    WorldPos = vec3((uModel * vec4(aPos, 1.0f)).xyz);

    vec3 T = normalize(vec3(uModel * vec4(aTangent, 0.0f)));
    vec3 N = normalize(vec3(uModel * vec4(aNormal, 0.0f)));
    vec3 B = normalize(cross(N, T));

    TBN = mat3(T, B, N);

    gl_Position = uProjection * uView * uModel * vec4(aPos, 1.0f);
}
