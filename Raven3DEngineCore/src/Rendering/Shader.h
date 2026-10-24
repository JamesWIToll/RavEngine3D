#ifndef SHADER_H
#define SHADER_H
#define MAX_LIGHTS 50

#include <RavenForward.h>

namespace Raven3DEngineCore::Rendering {
    
    struct ShaderData 
    {
        glm::mat4 uModel;
        glm::mat4 uView;
        glm::mat4 uProjection;
        LightData3D uLights[MAX_LIGHTS];
        int uNumLights;
        MaterialData3D uMaterial;
        glm::vec3 uCamPos;
    };


    class IShader {
    public:
        virtual ~IShader() = default;
        RAVEN_U_INT ID;
        virtual void Initialize(const std::string &vertex, const std::string &fragment, const bool &useAsPaths=true) = 0;
        virtual void use() const = 0;
        virtual void setShaderData(const std::string &name, const ShaderData &data) const = 0;
    };


    class GLShader final : public IShader {
        void setBool(const std::string &name, bool value) const;
        void setInt(const std::string &name, int value) const;
        void setFloat(const std::string &name, float value) const;
        void setMat3(const std::string &name, const glm::mat3 &matrix) const;
        void setMat4(const std::string &name, const glm::mat4 &matrix) const;
        void setVec4(const std::string &name, glm::vec4 vector) const;
        void setVec3(const std::string &name, glm::vec3 vector) const;
        void setVec2(const std::string &name, glm::vec2 vector) const;
    public:
        GLShader() = default;
        ~GLShader() override {
            glDeleteProgram(ID);
        }
        void Initialize(const std::string &vertex, const std::string &fragment, const bool &useAsPaths=true) override;
        void use() const override;
        void setShaderData(const std::string &name, const ShaderData &data) const override;
    };


    class VKShader final : public IShader {
    public:
        VKShader() = default;
        ~VKShader() override;
        void Initialize(const std::string &vertex, const std::string &fragment, const bool &useAsPaths=true) override;
        void use() const override;
        void setShaderData(const std::string &name, const ShaderData &data) const override;   
    };
}


#endif //SHADER_H
