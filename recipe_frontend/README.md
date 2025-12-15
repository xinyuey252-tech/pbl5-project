# 菜谱分享系统 - 前端

基于 Vue 3 + Element Plus 的前端应用。

## 技术栈

- Vue 3
- Vite
- Element Plus
- Vue Router 4
- Pinia
- Axios

## 环境要求

- Node.js 16+
- npm 或 yarn

## 安装步骤

1. 安装依赖：
```bash
npm install
```

2. 启动开发服务器：
```bash
npm run dev
```

3. 构建生产版本：
```bash
npm run build
```

4. 预览生产版本：
```bash
npm run preview
```

## 项目结构

```
recipe_frontend/
├── public/              # 静态资源
├── src/
│   ├── api/            # API接口
│   ├── components/     # 公共组件
│   ├── layout/         # 布局组件
│   ├── router/         # 路由配置
│   ├── stores/         # 状态管理
│   ├── style.css       # 全局样式
│   ├── views/          # 页面组件
│   ├── App.vue         # 根组件
│   └── main.js         # 入口文件
├── index.html          # HTML模板
├── package.json        # 项目配置
└── vite.config.js      # Vite配置
```

## 功能模块

### 用户模块
- 用户注册/登录
- 个人资料管理
- 关注/粉丝系统

### 菜谱模块
- 菜谱列表浏览
- 菜谱详情查看
- 菜谱发布/编辑
- 菜谱分类筛选

### 交互功能
- 收藏菜谱
- 评论菜谱
- 点赞菜谱
- 搜索菜谱

## 开发说明

1. API请求统一使用 `src/api/index.js` 中的 axios 实例
2. 用户状态管理使用 Pinia，配置在 `src/stores/user.js`
3. 路由配置在 `src/router/index.js`
4. Element Plus 组件自动导入，无需手动引入

## 部署说明

1. 修改 `vite.config.js` 中的代理配置，指向生产环境的API地址
2. 运行 `npm run build` 构建项目
3. 将 `dist` 目录部署到Web服务器