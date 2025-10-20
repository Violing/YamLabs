# NodeBB Theme V2EX

NodeBB 4.0 的一款主题，外观与交互灵感来自 [V2EX](https://www.v2ex.com)。主题遵循 NodeBB 主题规范，支持 Less 变量扩展与组件化模板定制。

## 亮点特性

- 🎨 **双层导航与英雄横幅**：还原 V2EX 标志性的顶部结构，突出品牌与搜索入口。
- 🧱 **卡片化主题列表**：节点、作者、最后回复信息排布清晰，便于快速扫描。
- 📱 **响应式布局**：针对平板与移动端优化排版，确保主要操作始终易于触达。
- 🧩 **小部件友好**：侧边栏支持 NodeBB Widget 区块，方便扩展公告、广告或自定义内容。

## 文件结构

```
nodebb-theme-v2ex/
├── less/                # Less 样式入口与变量
├── static/js/           # 主题专用的前端脚本占位
├── templates/           # Benchpress 模板覆盖
│   ├── partials/        # 头部、侧边栏、主题列表等组件
│   └── admin/themes/    # ACP 设置页面
├── package.json         # npm/nbbpm 元信息
├── plugin.json          # NodeBB 插件定义
└── theme.js             # 主题初始化逻辑
```

## 安装与使用

1. 将主题目录放入 NodeBB 安装目录的 `node_modules` 或自定义路径。
2. 运行 `./nodebb slog` 或重启实例，让系统识别新主题。
3. 在 ACP → 外观 → 主题 中启用 “NodeBB Theme V2EX”。
4. 如需覆盖颜色或间距，可在 `less/theme.less` 中自定义变量。

## 自定义建议

- **色彩**：替换 `@brand-primary` 和 `@brand-secondary` 以适配品牌色。
- **导航**：在 ACP 中调整主导航与二级导航项，可匹配 V2EX 的节点结构。
- **小部件**：通过 NodeBB Widgets 在侧边栏添加公告、广告或积分排行等内容。

## 许可证

MIT License
