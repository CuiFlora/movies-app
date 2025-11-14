# MovieShare - 电影分享评论网站

一个基于 Vue 3 和 Supabase 的电影分享评论网站，支持用户浏览电影、发表影评和评分。

## 功能特性

- 🎬 **电影浏览** - 查看电影列表和详细信息
- 📝 **影评系统** - 用户可以对电影进行评分和评论
- 🔍 **分类管理** - 电影按类型分类
- 📱 **响应式设计** - 适配桌面和移动设备
- 🚀 **现代化技术栈** - Vue 3 + Vite + Supabase

## 技术栈

- **前端框架**: Vue 3
- **路由**: Vue Router 4
- **构建工具**: Vite
- **后端服务**: Supabase
- **部署**: Netlify

## 数据库结构

项目使用 Supabase 作为后端，包含以下数据表：

### 1. genres (电影类型表)
- `id` - 主键
- `name` - 类型名称
- `slug` - 类型标识

### 2. movies (电影主信息表)
- `id` - 主键
- `title` - 电影标题
- `description` - 电影描述
- `release_year` - 上映年份
- `poster_url` - 海报图片URL
- `genre_id` - 外键关联genres表

### 3. recommendations (推荐与评论表)
- `id` - 主键
- `movie_id` - 外键关联movies表
- `user_name` - 用户名
- `rating` - 评分(1-10)
- `review_text` - 评论内容
- `created_at` - 创建时间

## 快速开始

### 1. 环境准备

确保你的系统已安装 Node.js (版本 14 或更高)。

### 2. 克隆项目

```bash
git clone <repository-url>
cd movies-app
```

### 3. 安装依赖

```bash
npm install
```

### 4. 配置 Supabase

1. 在 [Supabase](https://supabase.com) 创建新项目
2. 在 SQL 编辑器中执行 `supabase-schema.sql` 中的 SQL 语句
3. 复制项目 URL 和 anon key
4. 创建 `.env` 文件并配置：

```env
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-key
```

### 5. 本地开发

```bash
npm run dev
```

访问 http://localhost:3000 查看网站。

### 6. 构建部署

```bash
npm run build
```

## 部署到 Netlify

1. 将代码推送到 GitHub 仓库
2. 在 [Netlify](https://netlify.com) 连接 GitHub 仓库
3. 设置构建命令为 `npm run build`
4. 设置发布目录为 `dist`
5. 在 Netlify 的环境变量中配置 Supabase 信息

## 页面结构

- **首页** (`/`) - 电影列表展示
- **电影详情页** (`/movie/:id`) - 电影详细信息和评论
- **发表影评页** (`/add-review`) - 发表新影评

## 开发说明

### Supabase 配置

项目使用模拟数据作为演示，要启用真实数据功能：

1. 在 `src/supabase.js` 中取消注释真实 API 调用
2. 删除模拟数据代码

### 样式定制

主要样式文件位于 `src/style.css`，使用纯 CSS 实现，包含：
- 渐变背景
- 卡片阴影效果
- 响应式布局
- 动画过渡效果

## 许可证

MIT License