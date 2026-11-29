# 后端技术资料

需要查阅资料时优先使用以下官方文档和发行说明。文档可能随版本更新；编写代码前核对项目依赖版本、Go 版本和相关 API 兼容性。

核对记录（2026-11-29）：服务器 Go 1.27.4，项目 Gin v1.12.0；项目 `Web/go.mod` 的 `go 1.25.0` 声明最低 Go 版本。项目当前未声明直接依赖 GORM、gRPC 或 go-redis，按需引入并检查版本。

## Go

简单用途：本后端的编程语言，以及标准库、模块和工具链。

- 文档总入口：https://go.dev/doc/
- 标准库：https://pkg.go.dev/std
- 语言规范：https://go.dev/ref/spec
- 模块参考：https://go.dev/ref/mod
- Effective Go（基础与惯用法参考，部分内容较旧，结合当前文档）：https://go.dev/doc/effective_go
- Go 1.27 发行说明：https://go.dev/doc/go1.27
- 发行历史与最新稳定版本：https://go.dev/doc/devel/release

## gRPC（Go）

简单用途：服务间 RPC 通信，接口用 Protocol Buffers 定义。

- 文档总入口：https://grpc.io/docs/
- Go 文档：https://grpc.io/docs/languages/go/
- Go 快速开始：https://grpc.io/docs/languages/go/quickstart/
- Go 基础教程：https://grpc.io/docs/languages/go/basics/
- 包文档：https://pkg.go.dev/google.golang.org/grpc
- 仓库：https://github.com/grpc/grpc-go
- 版本与发行说明：https://github.com/grpc/grpc-go/releases
- Protocol Buffers：https://protobuf.dev/

## GORM

简单用途：Go 的 ORM，用于连接数据库并做模型、CRUD 和迁移。

- 文档总入口：https://gorm.io/docs/
- 连接数据库：https://gorm.io/docs/connecting_to_the_database.html
- 创建：https://gorm.io/docs/create.html
- 查询：https://gorm.io/docs/query.html
- 更新：https://gorm.io/docs/update.html
- 删除：https://gorm.io/docs/delete.html
- 迁移：https://gorm.io/docs/migration.html
- 包文档：https://pkg.go.dev/gorm.io/gorm
- 仓库：https://github.com/go-gorm/gorm
- 版本与发行说明：https://github.com/go-gorm/gorm/releases

## Gin

简单用途：HTTP Web 框架，用于路由、中间件和 REST API。

- 英文文档：https://gin-gonic.com/en/docs/
- 中文文档：https://gin-gonic.com/zh-cn/docs/
- 包文档：https://pkg.go.dev/github.com/gin-gonic/gin
- 仓库：https://github.com/gin-gonic/gin
- 版本与发行说明：https://github.com/gin-gonic/gin/releases

## Redis

简单用途：内存数据存储，用于缓存、会话和键值等；Go 客户端使用官方 go-redis。

- 文档总入口：https://redis.io/docs/latest/
- 命令参考：https://redis.io/docs/latest/commands/
- 官方 Go 客户端指南（go-redis）：https://redis.io/docs/latest/develop/clients/go/
- Go 客户端概览：https://redis.io/docs/latest/integrate/go-redis/
- 包文档：https://pkg.go.dev/github.com/redis/go-redis/v9
- 仓库：https://github.com/redis/go-redis/
- 版本与发行说明：https://github.com/redis/go-redis/releases
