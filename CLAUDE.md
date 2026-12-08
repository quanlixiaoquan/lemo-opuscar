project: lemo-opuscar - 用代码做片的风格工具箱（99 种风格）
stack: Node.js >=20 + ESM + playwright-core + three
directory:
  core/: 共享工具箱（渲染/TTS/音频/图像/3D）
  styles/: 99 个风格库（每风格 STYLE.md + 演示片）
  plugin/: Claude Code 插件与 skill
  tools/: 运维与发布脚本
  styleboard/: 画廊站构建器
  docs/: 画廊与说明配图资产
config:
  AGENTS.md: 拍片代理指令
  package.json: 包定义（playwright-core、three）
  DIRECTOR.md: 导演手册
  TECHNIQUE.md: 制作技术手册
  MAINTAINING.md: 加风格流程（owner only）
  MY-STYLES.md: 用户自有风格指南
