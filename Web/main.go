package main

import (
	"net/http"
	"os"
	"path/filepath"
	"strings"

	"github.com/gin-gonic/gin"
)

func main() {
	// 使用发布模式，避免控制台打印调试横幅
	gin.SetMode(gin.ReleaseMode)

	r := gin.Default()

	// 健康检查
	r.GET("/health", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{
			"status": "ok",
		})
	})

	// 前端通过相对路径 /api/hello 调用
	r.GET("/api/hello", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{
			"message": "你好，这是来自 Gin 的消息",
			"status":  "ok",
		})
	})

	// 静态页面目录：优先环境变量，否则使用相对路径 ../App/dist
	dist := os.Getenv("WEB_DIST")
	if dist == "" {
		dist = filepath.Join("..", "App", "dist")
	}

	// 非 API 路由：有静态文件则直接返回，否则回退到 index.html（SPA）
	r.NoRoute(func(c *gin.Context) {
		path := c.Request.URL.Path
		if path == "/health" || path == "/api" || strings.HasPrefix(path, "/api/") {
			c.JSON(http.StatusNotFound, gin.H{"error": "not found"})
			return
		}

		rel := strings.TrimPrefix(path, "/")
		if rel != "" {
			full := filepath.Join(dist, rel)
			// 防止路径逃逸到 dist 之外
			if absDist, err := filepath.Abs(dist); err == nil {
				if absFull, err := filepath.Abs(full); err == nil && strings.HasPrefix(absFull, absDist+string(os.PathSeparator)) {
					if info, err := os.Stat(absFull); err == nil && !info.IsDir() {
						c.File(absFull)
						return
					}
				}
			}
		}

		c.File(filepath.Join(dist, "index.html"))
	})

	// 只监听本机，避免暴露到校园网；对外通过 Cloudflare Tunnel
	if err := r.Run("127.0.0.1:8080"); err != nil {
		panic(err)
	}
}
