# 菜谱分享系统

基于SSM（Spring + Spring MVC + MyBatis）框架开发的菜谱分享系统。

## 功能特性

### 用户功能
- 用户注册和登录
- 个人信息管理（修改昵称、邮箱、手机号等）
- 查看个人资料

### 菜谱功能
- 浏览所有菜谱（支持分页）
- 搜索菜谱（按标题和描述）
- 按分类筛选菜谱
- 查看菜谱详情
- 发布新菜谱
- 编辑自己的菜谱
- 删除自己的菜谱
- 查看我的菜谱列表
- 菜谱点赞功能

### 页面功能
- 响应式设计，支持PC和移动端
- 美观的UI界面
- 用户友好的交互体验

## 技术栈

- **后端框架**: Spring 5.3.23
- **Web框架**: Spring MVC 5.3.23
- **持久层框架**: MyBatis 3.5.0
- **数据库**: MySQL 8.0
- **前端技术**: JSP + JSTL + CSS3 + JavaScript
- **构建工具**: Maven 3
- **服务器**: Tomcat 8.5+

## 项目结构

```
MyDemo34_5/
├── src/main/java/com/yxy/
│   ├── controller/         # 控制器层
│   │   ├── IndexController.java
│   │   ├── UserController.java
│   │   └── RecipeController.java
│   ├── dao/               # 数据访问层
│   │   ├── UserDao.java
│   │   └── RecipeDao.java
│   ├── po/                # 实体类
│   │   ├── User.java
│   │   └── Recipe.java
│   └── service/           # 业务逻辑层
│       ├── UserService.java
│       ├── RecipeService.java
│       └── impl/
│           ├── UserServiceImpl.java
│           └── RecipeServiceImpl.java
├── src/main/resources/    # 配置文件
│   ├── applicationContext.xml
│   ├── springmvc-config.xml
│   ├── mybatis-config.xml
│   ├── db.properties
│   ├── UserDao.xml
│   └── RecipeDao.xml
└── web/                   # Web资源
    ├── WEB-INF/
    │   ├── jsp/          # JSP页面
    │   │   ├── index.jsp
    │   │   ├── user/
    │   │   │   ├── login.jsp
    │   │   │   ├── register.jsp
    │   │   │   ├── profile.jsp
    │   │   │   └── edit.jsp
    │   │   └── recipe/
    │   │       ├── list.jsp
    │   │       ├── detail.jsp
    │   │       ├── add.jsp
    │   │       ├── edit.jsp
    │   │       └── my.jsp
    │   └── web.xml
    ├── css/
    │   └── style.css      # 样式文件
    ├── js/
    │   └── script.js      # JavaScript文件
    └── images/            # 图片资源
        ├── default-recipe.jpg
        └── default-avatar.jpg
```

## 数据库设计

### 用户表（users）
- id: 用户ID（主键）
- username: 用户名（唯一）
- password: 密码（实际项目中应加密存储）
- email: 邮箱（唯一）
- nickname: 昵称
- avatar: 头像URL
- phone: 手机号
- gender: 性别（0-保密，1-男，2-女）
- birthday: 生日
- bio: 个人简介
- create_time: 创建时间
- update_time: 更新时间

### 菜谱表（recipes）
- id: 菜谱ID（主键）
- title: 菜谱标题
- description: 菜谱描述
- cover_image: 封面图片URL
- user_id: 发布者ID（外键）
- category: 分类
- difficulty: 难度（1-简单，2-中等，3-困难）
- cook_time: 烹饪时间（分钟）
- servings: 份数
- ingredients: 食材（JSON格式）
- steps: 制作步骤（JSON格式）
- tips: 小贴士
- status: 状态（0-草稿，1-发布，2-下架）
- view_count: 浏览次数
- like_count: 点赞次数
- create_time: 创建时间
- update_time: 更新时间

## 安装和运行

### 1. 环境要求
- JDK 8 或以上版本
- MySQL 8.0 或以上版本
- Maven 3.6 或以上版本
- Tomcat 8.5 或以上版本
- IDE: IntelliJ IDEA 或 Eclipse

### 2. 数据库配置
1. 创建MySQL数据库：
```sql
CREATE DATABASE recipe_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

2. 执行数据库脚本：
```sql
source database_schema.sql
```

3. 修改数据库连接配置：
编辑 `src/main/resources/db.properties` 文件，修改数据库URL、用户名和密码。

### 3. 编译和部署
1. 使用Maven编译项目：
```bash
mvn clean install
```

2. 将生成的WAR文件部署到Tomcat服务器。

### 4. 访问应用
启动Tomcat后，在浏览器中访问：
```
http://localhost:8082/MyDemo34_5/
```

**运行方式：**

**方式一：使用Maven Tomcat插件（推荐）**
双击运行 `quick_start.bat` 文件，或在项目根目录执行：
```bash
mvn clean package tomcat7:run
```

**方式二：外部Tomcat部署**
1. 将生成的WAR文件或web文件夹复制到Tomcat的webapps目录
2. 启动Tomcat服务器
3. 如果8080端口被占用，可在Tomcat的conf/server.xml中修改端口号

## 默认账号
- 用户名：admin
- 密码：123456
- 邮箱：admin@example.com

## 注意事项

1. **安全性**：
   - 当前版本密码未加密，实际项目中应使用BCrypt等加密算法
   - 建议添加CSRF防护
   - 应添加输入验证和SQL注入防护

2. **性能优化**：
   - 建议添加缓存机制（如Redis）
   - 图片应使用CDN加速
   - 数据库查询可添加索引优化

3. **功能扩展**：
   - 可添加评论功能
   - 可添加用户关注功能
   - 可添加菜谱收藏功能
   - 可支持图片上传功能

## 开发者信息
该项目作为Java Web开发的学习示例，展示了SSM框架的基本使用方法。