# 时光东大 NEU Chronicle

东北大学百年校史数字展馆，提供历史时间轴、专题展厅、人物档案、影像浏览、知识图谱、收藏和留言功能。

项目使用 Java 17、Spring Boot、Thymeleaf、JdbcTemplate、Flyway 和 H2。运行测试和构建需要 JDK 17 与 Maven Wrapper。

```powershell
.\mvnw.cmd -B -ntp verify
```

默认使用 H2 文件数据库。可设置 `CHRONICLE_ADMIN_USER`、`CHRONICLE_ADMIN_PASSWORD` 和 `CHRONICLE_DEMO_PASSWORD` 初始化管理员和模拟用户。MySQL 配置见 `src/main/resources/application-mysql.properties` 和 `database/`。

`launcher/` 包含 Windows 启动脚本。先构建 JAR，再使用 `launcher/deploy/New-LightweightJar.ps1` 生成 `launcher/app/neu-chronicle.jar`，随后双击启动脚本。首次运行可能需要下载 Java 和运行依赖。

图片来源见 MEDIA-SOURCES.md，第三方组件声明见 THIRD-PARTY-NOTICES.md。
