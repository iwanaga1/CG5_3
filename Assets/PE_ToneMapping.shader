Shader "PostEffect/ToneMapping"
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

            //色から輝度を算出
            half GetLuminance(half3 color){
               return dot(
                   color, half3(0.2126, 0.7152, 0.0722)) ;
            }
            //受け取った色をそのまま返す
            half Linear(half luminance){
                return luminance;
                }
            //全体的に割り算
            half Division(half luminance, half dvider){
                return luminance/dvider;
                }
            //ラインハルトトーンマップ
            half Reinhard(half lIn){
                return lIn / (1 + lIn);
                }
            //vertはBlit.hlslに書いてあるので不要
            half4 Frag(Varyings input): SV_Target {
                //テクスチャの読み込み
                half4 output = SAMPLE_TEXTURE2D(
                    _BlitTexture, sampler_LinearRepeat,
                   input.texcoord );
                //輝度情報を算出
                half lIn = GetLuminance(output.rgb);
                //輝度情報からトーンマッピングを算出
                half lOut = Reinhard(lIn);
                //トーンマッピング値を色に乗算
                half4 outputColor =
                  output * lOut / max(lIn, 0.001);
                //アルファ値は1固定
                outputColor.a = 1;
                   return output;
                }
            ENDHLSL
        }
    }
}