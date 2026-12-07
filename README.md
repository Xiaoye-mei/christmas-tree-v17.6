# 粒子圣诞树 v18（电子圣诞树）

照着抖音上「CHRISTMAS IN YOUR HANDS」那类电子圣诞树重做的单文件网页版，可直接用 GitHub Pages 托管。

- 入口：`index.html`（单文件，无构建、无框架，字体走自建镜像并带系统字体回退）
- 画面：浅粉粒子锥体树 + 玫瑰金螺旋彩带 + 树顶星芒 + 地面光环 + 32 个散落礼物盒 + 42 棵迷你小圣诞树挂饰 + 飘雪
- 排版：CHRISTMAS IN YOUR HANDS · 2026 / Merry Christmas / ✦ To：某某 ✦ / 让美好，慢慢聚集
- 交互：
  - 拖动 / 触摸旋转，松手带惯性，空闲时慢转
  - 底部胶囊：圣诞树 ⇄ 星云（同一批粒子在两种形态间平滑过渡）
  - 抽回忆：把 `photos/` 里的 10 张照片翻出来看，点照片换下一张
  - 信笺：一段祝福文字
- 定制名字：`index.html?to=小宝`，换主标题用 `?title=Merry+Christmas`
- 换照片：直接把 `photos/p1.jpg` ~ `p10.jpg` 替换成同名文件（正方形最好），或改 `#photoPool` 里的 `src`

## 本地预览

```bash
python3 -m http.server 8000
# 打开 http://localhost:8000/index.html
```
