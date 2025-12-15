# 菜谱分享系统改造说明

## 改造概述

将原有的基于 SSM (Spring + SpringMVC + MyBatis) 的单体应用，改造为前后端分离的现代 Web 应用。

### 原技术栈
- **后端**: Java + Spring + SpringMVC + MyBatis
- **前端**: JSP + JSTL + JavaScript
- **数据库**: MySQL
- **部署**: Tomcat

### 新技术栈
- **后端**: Python + Django + Django REST Framework
- **前端**: Vue 3 + Element Plus + Vite
- **数据库**: MySQL
- **架构**: 前后端分离

## 数据库改造

### 原数据库结构（2张表）
1. users - 用户表
2. recipes - 菜谱表

### 新数据库结构（7张表）
1. **users** - 用户表（扩展）
   - 新增字段：积分、等级、认证状态、关注数、粉丝数等
2. **follows** - 关注关系表
   - 实现用户互相关注功能
3. **categories** - 菜谱分类表
   - 支持层级分类
4. **recipes** - 菜谱表
   - 保留原有字段，新增分类外键
5. **recipe_steps** - 菜谱步骤表
   - 将原JSON字段拆分为独立表
6. **recipe_ingredients** - 菜谱食材表
   - 将原JSON字段拆分为独立表
7. **collections** - 收藏夹表
8. **collection_items** - 收藏项表
9. **reviews** - 评论表
10. **likes** - 点赞表

## 项目结构

```
recipe-project/
├── recipe_backend/          # Django后端
│   ├── apps/
│   │   ├── users/          # 用户模块
│   │   ├── recipes/        # 菜谱模块
│   │   ├── categories/     # 分类模块
│   │   ├── reviews/        # 评论模块
│   │   └── collections/    # 收藏模块
│   └── recipe_backend/     # 项目配置
│
└── recipe_frontend/         # Vue前端
    ├── src/
    │   ├── api/            # API接口
    │   ├── components/     # 公共组件
    │   ├── layout/         # 布局
    │   ├── router/         # 路由
    │   ├── stores/         # 状态管理
    │   └── views/          # 页面
    └── public/             # 静态资源
```

## API设计

采用 RESTful API 设计规范：

```
# 认证模块
POST /api/v1/auth/register     # 注册
POST /api/v1/auth/login        # 登录
GET  /api/v1/auth/profile      # 获取个人信息
PATCH /api/v1/auth/profile     # 更新个人信息

# 菜谱模块
GET    /api/v1/recipes           # 获取菜谱列表
GET    /api/v1/recipes/{id}      # 获取菜谱详情
POST   /api/v1/recipes           # 创建菜谱
PATCH  /api/v1/recipes/{id}      # 更新菜谱
DELETE /api/v1/recipes/{id}      # 删除菜谱

# 分类模块
GET /api/v1/categories/          # 获取分类列表

# 收藏模块
GET    /api/v1/collections/      # 获取收藏夹
POST   /api/v1/collections/      # 创建收藏夹

# 评论模块
GET    /api/v1/reviews/          # 获取评论
POST   /api/v1/reviews/          # 创建评论
```

## 功能增强

### 1. 用户系统
- 用户注册/登录（JWT认证）
- 个人资料完善
- 关注/粉丝系统
- 用户等级和积分

### 2. 菜谱系统
- 菜谱发布/编辑
- 分类管理
- 步骤详细展示
- 食材清单

### 3. 交互功能
- 收藏菜谱（可分类收藏）
- 评论菜谱（支持图片）
- 点赞菜谱
- 浏览历史

### 4. 搜索功能
- 关键词搜索
- 分类筛选
- 难度筛选

## 部署方式

### 开发环境
1. 后端：Django开发服务器 (python manage.py runserver)
2. 前端：Vite开发服务器 (npm run dev)
3. 代理：Vite代理转发API请求到后端

### 生产环境
1. 后端：Gunicorn + Nginx
2. 前端：构建后的静态文件部署到CDN或Nginx
3. 数据库：MySQL主从复制

## 改造优势

1. **技术现代化**
   - 前端使用Vue 3，开发效率高
   - 组件化开发，代码复用性强
   - Element Plus提供丰富的UI组件

2. **架构优化**
   - 前后端分离，职责清晰
   - RESTful API设计，接口规范
   - 支持多端（Web、小程序、APP）

3. **功能完善**
   - 社交功能（关注、粉丝）
   - 互动功能（评论、收藏、点赞）
   - 搜索和筛选功能

4. **性能提升**
   - 前端使用Vite构建，热更新快
   - 后端使用DRF，API响应优化
   - 支持分页、缓存等优化

## 快速开始

1. **启动后端**
   ```bash
   cd recipe_backend
   pip install -r requirements.txt
   python manage.py migrate
   python manage.py runserver
   ```

2. **启动前端**
   ```bash
   cd recipe_frontend
   npm install
   npm run dev
   ```

3. **访问应用**
   - 前端：http://localhost:5173
   - 后端API：http://localhost:8000/api/v1
   - API文档：http://localhost:8000/api/docs/