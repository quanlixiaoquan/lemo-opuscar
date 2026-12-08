module: core/
level: L2
parent: ../CLAUDE.md
members:
  README.md: core/ 与 tools/ 的命令参考，共享生产工具的用法入口
  lib.js: 通用小工具，确定性随机/插值/缓动/单调三次插值/多维关键帧，无外部依赖
  audio/pluck.py: 物理建模拨弦（扩展 Karplus-Strong 波导）+ 模态合成，单声道 float32 @ 48kHz，依赖 numpy/scipy/numba 与 sfx.SR
  audio/sampler.py: 采样乐器离线合成，读 instruments/ 样本索引，自动移调/力度层/轮询/延音循环，依赖 numpy/soundfile/soxr/scipy 与 sfx
  audio/sfx.py: 程序化音效与混音工具，SR=48000，全部函数返回单声道 float32，依赖 numpy/scipy
  audio/INSTRUMENTS.md: 采样器与拨弦工具链说明，97 件采样乐器与 11 个拨弦预设
  image/gen_image.py: 调 Codex CLI 的 image_gen 生成单张图片，校验比例与引用去重，依赖 codex CLI
  post/crt.js: 共享 CRT/录像带后期（WebGL2），辉光/色散/扫描线/开机动画，导出 makePost
  render/browser.mjs: 无头 Chrome 启动参数与 WebGL 上下文丢失检测，导出 EXE/ARGS/GL_LOST_HELP/WATCH_GL_LOST
  render/events.mjs: 导出音效事件列表，从 demo 页读 window.DUR/window.EV 写 events.json，依赖 page.mjs
  render/mux.sh: 成片混流，视频按目标帧率输出，音频两遍 loudnorm 至 -14 LUFS，依赖 ffmpeg 7+
  render/page.mjs: 打开 demo 页并等待 window.READY 的共享入口，导出 openDemo/server/requireDemo/takeSize/closeServer，依赖 playwright-core 与 serve.mjs/browser.mjs
  render/readcheck.mjs: 朗读时长自检，按 DIRECTOR.md §7 核对每块文字的在屏时长，依赖 page.mjs
  render/serve.mjs: 极简静态服务器，只监听 127.0.0.1，导出 serve/pageURL/resolveRequest
  render/sheet.py: 联系表，把多帧拼成一张检查图，依赖 Pillow
  render/slot.mjs: 全机渲染节流，锁目录 + 心跳 + 互斥，导出 acquire/freePct
  render/srt.py: 字幕导出，cues.json 转 .srt，相邻重叠自动截断
  render/still.mjs: 渲染静帧，逐时刻调用 window.render(t) 截图，依赖 page.mjs
  render/video.mjs: 渲染视频，多 worker 并行截图后 ffmpeg 拼接，依赖 page.mjs 与 slot.mjs
  three/post.js: Three.js 后期链，MSAA+GTAO+物理景深+泛光+色调映射，导出 makePost，依赖 three
  tts/asr_check.py: Whisper 逐行校对，写逐词时间戳 words.json，依赖 faster-whisper
  tts/tts.py: Kokoro 离线语音，按 lines.json 出 wav 与 dur.json，依赖 kokoro-onnx/espeak-ng
  tts/tts_zh.py: edge-tts 在线语音，与 tts.py 相同输入输出布局，依赖 edge-tts 与 ffmpeg
  tts/KOKORO-SOURCES.md: Kokoro 模型文件来源说明
  tts/LICENSE-Apache-2.0.txt: Apache 2.0 许可证全文
  assets/: Poly Haven CC0 3D 资产，desk_lamp_arm_01 与 tea_set_01 的 glTF 模型、walnut 贴图与 SOURCES.md 来源清单
  fonts/: OFL 授权字体，f0–f7.woff2 字形子集与 fonts.css 的 @font-face 声明
[PROTOCOL]: 变更时更新此头部，然后检查 CLAUDE.md
