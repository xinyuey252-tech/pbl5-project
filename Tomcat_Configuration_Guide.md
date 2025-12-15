# Tomcat 8.5.38 配置指南

## 常见问题及解决方案

### 1. 端口冲突问题
如果您遇到8080端口被占用的错误，请修改Tomcat配置：

**修改文件**: `[Tomcat安装目录]/conf/server.xml`

找到以下内容（通常在69行附近）：
```xml
<Connector port="8080" protocol="HTTP/1.1"
           connectionTimeout="20000"
           redirectPort="8443" />
```

将 `port="8080"` 改为 `port="8081"` 或其他未被占用的端口。

### 2. JAR包冲突问题
如果出现JAR包冲突，请删除以下目录中的重复JAR文件：
```
[Tomcat安装目录]/lib/
[Tomcat安装目录]/webapps/YourApp/WEB-INF/lib/
```

需要特别检查的JAR包：
- servlet-api.jar
- jsp-api.jar
- el-api.jar

### 3. 内存不足问题
如果出现内存不足错误，修改以下文件：
**Windows**: `[Tomcat安装目录]/bin/catalina.bat`
**Linux/Mac**: `[Tomcat安装目录]/bin/catalina.sh`

在文件开头添加：
```bash
set JAVA_OPTS=-Xms512m -Xmx1024m -XX:PermSize=256m -XX:MaxPermSize=512m
```

### 4. 编码问题
确保Tomcat使用UTF-8编码，在server.xml的Connector标签中添加：
```xml
URIEncoding="UTF-8"
useBodyEncodingForURI="true"
```

### 5. 部署方式

#### 方式一：WAR包部署
1. 运行 `deploy_to_tomcat.bat`
2. 将生成的 `target/MyDemo34_5.war` 复制到 `[Tomcat]/webapps/`
3. 启动Tomcat

#### 方式二：目录部署
1. 将整个 `web` 文件夹复制到 `[Tomcat]/webapps/MyDemo34_5/`
2. 将编译后的classes文件夹复制到 `[Tomcat]/webapps/MyDemo34_5/WEB-INF/`
3. 启动Tomcat

### 6. 查看日志
如果应用无法正常启动，请查看：
```
[Tomcat安装目录]/logs/catalina.out
[Tomcat安装目录]/logs/localhost.YYYY-MM-DD.log
```

### 7. 常见启动失败原因

1. **数据库连接失败**
   - 确保MySQL服务已启动
   - 检查 `db.properties` 中的连接配置
   - 确保数据库 `recipe_db` 已创建

2. **端口被占用**
   - 使用 `netstat -ano | findstr :8081` 查看端口占用情况
   - 修改为其他端口如8082、8083等

3. **JDK版本不匹配**
   - 确保使用JDK 8或更高版本
   - 检查JAVA_HOME环境变量

4. **依赖缺失**
   - 运行 `mvn clean install` 确保所有依赖已下载
   - 检查 `[Tomcat]/webapps/MyDemo34_5/WEB-INF/lib/` 是否包含所有必要的JAR

## 快速测试命令
启动Tomcat后，访问以下URL测试：
- http://localhost:8081/MyDemo34_5/ - 首页
- http://localhost:8081/MyDemo34_5/user/login - 登录页面