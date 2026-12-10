// 环境光的显示着色器：把一张很小的画布平滑放大到整个播放区。
//
// 画布只有一百来像素宽，要放大几十倍。直接双线性放大有两个毛病，合起来就是暗处
// 一圈一圈的等高线（看着像波纹）：
//
//  1. 双线性在每个格点上斜率突变，放大后是一格一格的折面；
//  2. 输出只有 8 位，暗部的缓坡一级色阶能铺开上百个屏幕像素，级与级之间的
//     分界线清晰可见。
//
// 这里对应地做两件事：三次 B 样条插值（处处平滑，没有折线），输出前加 ±1 级的
// 抖动（把色阶分界打散成看不出来的细噪点）。提亮倍数也放在这里乘：画布里存的是
// 满亮度的画面，精度比先压暗再存高。
//
// # uniform 的浮点下标（Dart 侧 setFloat 按声明顺序排）
//
//     uDst         0,1,2,3   画布铺到的矩形 [left, top, width, height]，逻辑像素
//     uTexSize     4,5       画布的像素尺寸
//     uGain        6         亮度倍数
//     uPixelRatio  7         设备像素比（抖动按物理像素取噪点）
//
// # 采样器
//
//     uImage   0   画布，必须按双线性取样（Dart 侧传 FilterQuality.low）
//     uMarker  1   1×2 的朝向标记：上红下绿
//
// # 为什么要朝向标记
//
// 有的图形后端取离屏贴图时上下是反的，编译期宏又分不清具体是哪一种后端。
// 所以随画布一起做一张同样来路的 1×2 小图，取它上半格：读到绿就说明这个后端
// 是反的，把 y 翻回来。标记读不出来（都不是）时按不翻处理。

#include <flutter/runtime_effect.glsl>

precision highp float;

uniform vec4 uDst;
uniform vec2 uTexSize;
uniform float uGain;
uniform float uPixelRatio;

uniform sampler2D uImage;
uniform sampler2D uMarker;

out vec4 fragColor;

vec4 sampleCanvas(vec2 texel, float flip) {
    // 夹到最外一圈格点中心：画布四周本来就是底色，越界等同于底色。
    vec2 uv = clamp(texel, vec2(0.5), uTexSize - 0.5) / uTexSize;
    uv.y = mix(uv.y, 1.0 - uv.y, flip);
    return texture(uImage, uv);
}

// 三次 B 样条插值。16 个格点的加权和，借双线性取样合并成 4 次取样。
vec4 sampleSmooth(vec2 p, float flip) {
    vec2 base = floor(p - 0.5) + 0.5;
    vec2 f = p - base;
    vec2 f2 = f * f;
    vec2 f3 = f2 * f;
    vec2 w0 = (1.0 - 3.0 * f + 3.0 * f2 - f3) / 6.0;
    vec2 w1 = (4.0 - 6.0 * f2 + 3.0 * f3) / 6.0;
    vec2 w2 = (1.0 + 3.0 * f + 3.0 * f2 - 3.0 * f3) / 6.0;
    vec2 w3 = f3 / 6.0;
    vec2 g0 = w0 + w1;
    vec2 g1 = w2 + w3;
    vec2 h0 = base - 1.0 + w1 / g0;
    vec2 h1 = base + 1.0 + w3 / g1;
    return g0.y * (g0.x * sampleCanvas(vec2(h0.x, h0.y), flip) +
                   g1.x * sampleCanvas(vec2(h1.x, h0.y), flip)) +
           g1.y * (g0.x * sampleCanvas(vec2(h0.x, h1.y), flip) +
                   g1.x * sampleCanvas(vec2(h1.x, h1.y), flip));
}

// 逐像素的伪随机数，[0, 1)。相邻像素差别大、整体又均匀，肉眼看不出花纹。
float noise(vec2 p) {
    return fract(52.9829189 * fract(dot(p, vec2(0.06711056, 0.00583715))));
}

void main() {
    vec2 pos = FlutterFragCoord().xy;

    vec4 marker = texture(uMarker, vec2(0.5, 0.25));
    float flip = (marker.g > 0.5 && marker.r < 0.5) ? 1.0 : 0.0;

    vec4 color = sampleSmooth((pos - uDst.xy) / uDst.zw * uTexSize, flip);
    vec3 rgb = color.rgb * uGain;

    // 均匀噪点整形成三角分布，幅度 ±1 级（8 位）：均匀分布也能消掉色阶分界，
    // 但噪点的强弱会随颜色离整数级的远近起伏，三角分布没有这个起伏。
    float u = 2.0 * noise(floor(pos * uPixelRatio)) - 1.0;
    float n = sign(u) * (1.0 - sqrt(1.0 - abs(u)));
    // 纯黑的地方不加：否则黑边里会冒出零星的亮点。
    float amount = min(1.0, max(rgb.r, max(rgb.g, rgb.b)) * 255.0);
    rgb += n * amount / 255.0;

    // 颜色是预乘透明度的，分量不能超过透明度。
    fragColor = vec4(clamp(rgb, 0.0, color.a), color.a);
}
