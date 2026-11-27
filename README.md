# Little Aquarium · 小小鱼缸

一个跑在浏览器里的 3D 鱼缸。拖拽可以转动视角，点一下水面就能喂食，也可以上传一张照片，把照片里的主体变成一条会游的鱼。

在线体验：https://little-aquarium.app.workbuddy.host/?sharecode=THNDVNM7RX

## 玩法

- **拖拽**：转动视角，从任意角度看鱼缸
- **点击 / 喂食**：往水里撒鱼食，鱼会朝食物游过去
- **上传照片**：选一张照片，自动抠掉背景，生成一条带自己照片的鱼
- **切换视角**：四个预设机位，快速看全景

## 实现说明

单文件 `index.html`，没有构建步骤，打开就能跑。

- **3D 场景**：three.js r155（`three.min.js` 同级引入），玻璃缸体、水面折射、焦散、体积光。
- **生物是 2D 精灵**：每条鱼/水母是一张带 alpha 的 PNG，用「立牌式」billboard 贴在 3D 空间里 —— 绕 Y 轴朝向镜头，带一点后仰，所以看着有体积感，但保留了手绘的平面质感。翻面用 Y 轴转 180° 而不是负缩放（负缩放会被 three 剔除网格）。
- **预设形象**内联成 data URL，规避 `file://` 下跨域纹理失效的问题。
- **照片抠图**：transformers.js + `briaai/RMBG-1.4`（q8）+ MobileNetV2 做主体分类，WebAssembly 推理，全在浏览器本地跑，照片不上传。带一个基于背景色漫水填充的兜底路径，模型加载失败也能用。
- **游动**：目标朝向 + 角度插值平滑转向，加速度受限，避免瞬间掉头；实体之间有软排斥，不会叠在一起。

## 本地运行

直接双击 `index.html` 可以看鱼缸和预设生物。但**照片抠图功能需要 HTTP 环境**（`file://` 下跨域限制会挡住模型加载），所以推荐：

```
start-local.bat
```

Windows 下双击即可，会起一个 `python -m http.server 8801` 并自动打开浏览器。或者手动：

```bash
python -m http.server 8801
# 打开 http://localhost:8801
```

首次使用照片功能时会从镜像站拉取约 40MB 的模型文件，需要等一两分钟，之后有浏览器缓存。

## 目录

```
index.html          全部逻辑：场景、渲染、交互、抠图
three.min.js        three.js r155
transformers.min.js transformers.js（抠图模型加载）
vendor/ort/         onnxruntime-web 的 wasm 后端
start-local.bat     本地起 HTTP 服务
```
