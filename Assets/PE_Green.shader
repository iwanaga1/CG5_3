Shader "PostEffect/Green"
{
   

    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" }

        Pass
        {
            //ポストエフェクトでは必要な機能は切る
            ZWrite Off
            ZTest Always
            Blend Off
            Cull Off
            //CGではなくHLSLを使う
            HLSLPROGRAM

            #pragma vertex Vert
            #pragma fragment Frag
            #pragma editor_sync_compilation
            //URP用のシェーダの機能群
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            //ポストエフェクト用の機能群
            #include "Packages/com.unity.render-pipelines.core/Runtime/Utilities/Blit.hlsl"


            //vertはBlit.hlslに書いてあるので不要
            half4 Frag(Varyings input): SV_Target {
                //テクスチャの読み込み
                half4 output = SAMPLE_TEXTURE2D(
                    _BlitTexture, sampler_LinearRepeat,
                   input.texcoord );

                   //赤成分と青成分をなくす
                   output.r = 0;
                   output.b = 0;
                   return output;
                }
            ENDHLSL
        }
    }
}