module: tools/
level: L2
parent: ../CLAUDE.md
members:
  assets.json: 资产包清单，repo/tag 与各 pack 的 file/size/sha256，fetch.sh 读取、release.py 写入
  directory.py: 目录版插件构建器，把 main 构建进 .release/directory/，只拷 git 追踪文件
  directory/: 目录版插件内容，README.md、SECURITY.md、SKILL.md、setup.sh、library-setup.sh、opuscar-trophy.png
  fetch.sh: 资产下载器，从 assets release 拉语音模型、HDRI、乐器采样库进 core/
  films_repo.sh: films 仓库同步器，把 web cut 同步进 films 仓库检出并写回 films_repo.json
  publish.sh: 一键发布器，编排 build、web cuts、release check/pack/upload/verify
  release.py: 发布守门员，check/pack/upload/verify，守 git 体积、打资产包、管 GitHub Releases
  site_media.sh: 站点媒体打包器，把媒体目录打成 .release/site-media.tar 供 pages.yml 下载
  web_cuts.sh: web cut 制作器，用 ffmpeg 把成片压成 720p MP4 进 .release/web/
[PROTOCOL]: 变更时更新此头部，然后检查 CLAUDE.md
