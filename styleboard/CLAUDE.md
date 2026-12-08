module: styleboard/
level: L2
parent: ../CLAUDE.md
members:
  DESIGN.md: 站点设计规则，首页、风格页、OPUSCAR 98 与 404 页的版式、字体与配色约定
  anchors.json: 旧站锚点映射表，旧分类锚点与旧名落到新工位（由 build.py 生成）
  bench.json: 长台工位道具表，各工位上陈列的风格道具（home.py 先展示这些卡片）
  build.py: 总装器，校验风格数据并生成 catalog.json、README 生成部分与整站
  catalog.json: 生成的风格目录，99 风格的字段、分类与影片信息
  check_site.py: 发布前质检，校验双语成对、链接、影片媒体与对比度
  films_repo.json: 影片库清单，影片仓库持有的风格影片（字节数与 SHA-256）
  frames.sh: 风格帧收集器，demo 剧照转 img/<slug>_0.jpg
  gallery.py: 共用词库，站点与 README 共用的文案、分类描述与旧锚点
  home.py: 首页渲染器，Workbench 长台漫游页（中英双语）
  i18n.json: 站点文案数据，用途标签中文（261）、风格 about 句（99）
  labelcheck.mjs: 标签位置测量器，量每风格页文字矩形供 media.py 定遮罩
  media.py: 媒体工场，生成海报、剧照、雪碧图、卡片剪辑与 labels.json
  opuscar98_styles.json: OPUSCAR 98 画册数据，98 个风格的帧位置、时长与渲染方式
  pages.py: 整站渲染器，生成首页、风格页、98、thanks、404 与索引
  serve.py: 本地预览服务器，支持 Range 分段取片与 404 回退
  site_config.py: 唯一配置源，仓库地址、影片库地址与本机目录
  sitedata.py: 数据汇编器，把风格、分类与文案汇成站点数据表
  art/: README 配图生成，含 readme.mjs（L3 已加）与版式约定 readme.json
  assets/: 站点前端资产，CSS、JS、播放器与纹理，共 10 个文件
  fonts/: 站点字体，含 fetch.py（L3 已加）与 4 份 OFL 许可文本
  img/: 站点图片资产，风格帧、感谢海报与 OPUSCAR 98 帧，共 204 个文件
[PROTOCOL]: 变更时更新此头部，然后检查 CLAUDE.md
