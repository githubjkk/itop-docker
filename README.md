# iTop Docker 部署

这个仓库用于通过 Docker Compose 快速部署 [Combodo/iTop](https://github.com/Combodo/iTop)。

## 包含内容

- `docker-compose.yml`：启动 iTop 与 MySQL
- `Dockerfile`：构建 iTop Web 容器
- `.env`：集中管理版本、端口和数据库参数
- `.dockerignore`：减少构建上下文

## 快速开始

```bash
cp .env .env.local 2>/dev/null || true
docker compose up -d --build
```

然后访问：

- `http://localhost:8080`

## 默认参数

可在 `.env` 中修改：

- `ITOP_VERSION=3.2.1-1-0`
- `ITOP_PORT=8080`
- `MYSQL_DATABASE=itop`
- `MYSQL_USER=itop`
- `MYSQL_PASSWORD=itop_change_me`
- `MYSQL_ROOT_PASSWORD=root_change_me`

## 注意事项

1. 首次启动后，需要在浏览器中完成 iTop 安装向导。
2. 生产环境请务必修改数据库密码。
3. 如果需要持久化数据，当前 compose 已挂载命名卷：`db_data`、`itop_data`。
4. 该部署文件是基于 iTop 官方发布包下载方式构建的，不是直接编译 `Combodo/iTop` 源码仓库。
