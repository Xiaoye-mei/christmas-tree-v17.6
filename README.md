# christmas-tree v17.6

单文件 WebGL 3D 点云圣诞树，可直接用 GitHub Pages 托管。

- 入口：`index.html`（单文件自包含，无外部 JS / CSS 依赖，字体走自建镜像并带系统字体回退）
- 照片：金色相框挂在树干上，随场景一起旋转，转到背面时自动压暗
- 粒子：树体 50000 + 地面光环 4000 + 空中星点 1200 + 树顶爱心 1000，旋转与投影全部在 GPU 顶点着色器完成，单次 draw call
- 交互：拖动 / 触摸旋转，松手后带惯性衰减，空闲时自动慢转
- 适配：桌面 16:9 与竖屏均验证过，竖屏文案自动挪到左上角
- 定制副标题：`index.html?to=小宝`，也可用 `?title=Merry+Christmas` 换主标题
- 放照片：页面默认挂了 10 张（`photos/p1.jpg` ~ `photos/p10.jpg`），想换成自己的照片，直接把 `photos/` 里的图替换成同名文件即可
- 也可以点右上角「放照片」现场从相册/本地选图（最多 12 张），照片会变成金色相框挂上树、跟着树一起转，刷新后本地会记住
- 或者用链接参数指定：`?photo=a.jpg,b.jpg`（同目录文件或可跨域图片链接），会覆盖默认那批

## 部署到 GitHub Pages

### 方式 A：一台已登录 GitHub 的电脑（最简单）

```bash
unzip christmas-tree-v17.6.zip -d christmas-tree-v17.6
cd christmas-tree-v17.6
bash deploy.sh            # 需要已安装并登录 gh
```

脚本会：建仓库 → 推到 `main` → 开启 Pages（分支 `main`、目录 `/`），最后打印 `https://<用户名>.github.io/christmas-tree-v17.6/`。

### 方式 B：网页手动上传

1. 新建公开仓库 `christmas-tree-v17.6`
2. 上传 `index.html`、`.nojekyll`
3. Settings → Pages → Source 选 `Deploy from a branch`，分支 `main`，目录 `/`，保存
4. 等 1~2 分钟，访问 `https://<用户名>.github.io/christmas-tree-v17.6/`

> `.nojekyll` 是空文件，作用是跳过 Jekyll 构建，保证静态文件按原样输出。

## 本地预览

```bash
python3 -m http.server 8000
# 打开 http://localhost:8000/index.html
```

## 改名字

只改一处即可：`index.html` 里 `const CFG = { ... NAME: ... }`，或者直接用链接参数 `?to=名字`，不用改代码。
