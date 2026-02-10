{
"schemes": [],
"swagger": "2.0",
"info": {
"description": "OOTD（Outfit of the Day）搭配分享平台后端服务 API 文档",
"title": "OOTD Server API",
"termsOfService": "http://swagger.io/terms/",
"contact": {
"name": "API Support",
"url": "http://www.swagger.io/support",
"email": "support@swagger.io"
},
"license": {
"name": "Apache 2.0",
"url": "http://www.apache.org/licenses/LICENSE-2.0.html"
},
"version": "1.0"
},
"host": "localhost:8080",
"basePath": "/api/v1",
"paths": {
"/api/v1/analytics/category-distribution": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"数据分析"
],
"summary": "获取类目分布",
"parameters": [
{
"type": "string",
"format": "date",
"description": "开始日期",
"name": "start_date",
"in": "query"
},
{
"type": "string",
"format": "date",
"description": "结束日期",
"name": "end_date",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.CategoryDistributionResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/analytics/conversion-funnel": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"数据分析"
],
"summary": "获取转化漏斗",
"parameters": [
{
"type": "string",
"format": "date",
"description": "开始日期",
"name": "start_date",
"in": "query"
},
{
"type": "string",
"format": "date",
"description": "结束日期",
"name": "end_date",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.ConversionFunnelResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/analytics/gmv-trend": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"数据分析"
],
"summary": "获取GMV趋势",
"parameters": [
{
"enum": [
"7d",
"30d",
"90d"
],
"type": "string",
"default": "7d",
"description": "时间周期",
"name": "period",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.GMVTrendResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/analytics/post-stats": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"数据分析"
],
"summary": "获取帖子统计",
"parameters": [
{
"enum": [
"7d",
"30d",
"90d"
],
"type": "string",
"default": "7d",
"description": "时间周期",
"name": "period",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.PostStatsResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/analytics/user-stats": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"数据分析"
],
"summary": "获取用户统计",
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.UserStatsResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/auth/login": {
"post": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"用户"
],
"summary": "登录用户",
"parameters": [
{
"description": "登录请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.LoginUserRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.LoginResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/auth/logout": {
"post": {
"security": [
{
"BearerAuth": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"认证"
],
"summary": "退出登录",
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/auth/refresh": {
"post": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"认证"
],
"summary": "刷新 Token",
"parameters": [
{
"description": "刷新 Token 请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.RefreshTokenRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.RefreshTokenResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/auth/register": {
"post": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"用户"
],
"summary": "注册用户",
"parameters": [
{
"description": "注册请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.RegisterUserRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.LoginResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/auth/sms/send": {
"post": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"认证"
],
"summary": "发送短信验证码",
"parameters": [
{
"description": "发送短信请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.SendSMSRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.SendSMSResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/auth/sms/verify": {
"post": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"认证"
],
"summary": "验证短信验证码",
"parameters": [
{
"description": "验证短信请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.VerifySMSRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.VerifySMSResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/categories": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "获取分类列表",
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.CategoriesResponse"
}
}
}
]
}
}
}
},
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "创建分类",
"parameters": [
{
"description": "创建分类请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.CreateCategoryRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.CategoryResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/categories/{id}": {
"put": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "更新分类",
"parameters": [
{
"type": "string",
"description": "分类ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "更新分类请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.UpdateCategoryRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
},
"delete": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "删除分类",
"parameters": [
{
"type": "string",
"description": "分类ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/categories/{id}/products": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "根据分类获取商品",
"parameters": [
{
"type": "string",
"description": "分类ID",
"name": "id",
"in": "path",
"required": true
},
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.ProductsResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/collections": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "获取收藏列表",
"parameters": [
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.FeedResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/comments/{id}": {
"delete": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "删除评论",
"parameters": [
{
"type": "string",
"description": "评论ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/comments/{id}/like": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "点赞评论",
"parameters": [
{
"type": "string",
"description": "评论ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
},
"delete": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "取消点赞评论",
"parameters": [
{
"type": "string",
"description": "评论ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/drafts": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"草稿箱"
],
"summary": "获取草稿列表",
"parameters": [
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.DraftsResponse"
}
}
}
]
}
}
}
},
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"草稿箱"
],
"summary": "保存草稿",
"parameters": [
{
"description": "保存草稿请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.SaveDraftRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.DraftResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/drafts/{id}": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"草稿箱"
],
"summary": "获取草稿详情",
"parameters": [
{
"type": "string",
"description": "草稿ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.DraftResponse"
}
}
}
]
}
}
}
},
"put": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"草稿箱"
],
"summary": "更新草稿",
"parameters": [
{
"type": "string",
"description": "草稿ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "更新草稿请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.UpdateDraftRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
},
"delete": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"草稿箱"
],
"summary": "删除草稿",
"parameters": [
{
"type": "string",
"description": "草稿ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/drafts/{id}/publish": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"草稿箱"
],
"summary": "发布草稿",
"parameters": [
{
"type": "string",
"description": "草稿ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.PostResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/feed": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "获取关注流",
"parameters": [
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.FeedResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/feed/recommend": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "获取推荐流",
"parameters": [
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.FeedResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/posts": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "创建帖子",
"parameters": [
{
"description": "创建帖子请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.CreatePostRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.PostResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/posts/search": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "搜索帖子",
"parameters": [
{
"type": "string",
"description": "搜索关键词",
"name": "keyword",
"in": "query",
"required": true
},
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.FeedResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/posts/{id}": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "获取帖子详情",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.PostResponse"
}
}
}
]
}
}
}
},
"put": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "更新帖子",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "更新帖子请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.UpdatePostRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
},
"delete": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "删除帖子",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/posts/{id}/collect": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "收藏帖子",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "收藏请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.CollectRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
},
"delete": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "取消收藏帖子",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/posts/{id}/comments": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "获取评论列表",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
},
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.CommentsResponse"
}
}
}
]
}
}
}
},
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "添加评论",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "评论请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.CreateCommentRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.CommentResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/posts/{id}/like": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "点赞帖子",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
},
"delete": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "取消点赞帖子",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/posts/{id}/share": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "分享帖子",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "分享请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.ShareRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.ShareResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/posts/{id}/tags": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "添加商品标签",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "商品标签请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.AddPostTagRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/posts/{id}/tags/{tagId}": {
"delete": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "移除商品标签",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
},
{
"type": "string",
"description": "标签ID",
"name": "tagId",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/products/collected": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "获取收藏的商品列表",
"parameters": [
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.ProductsResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/products/convert-link": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "商品转链",
"parameters": [
{
"description": "转链请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.ConvertLinkRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.ConvertLinkResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/products/hot": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "获取热门商品",
"parameters": [
{
"type": "integer",
"default": 20,
"description": "数量",
"name": "limit",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.ProductResponse"
}
}
}
}
]
}
}
}
}
},
"/api/v1/products/parse": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "解析商品链接",
"parameters": [
{
"description": "解析商品链接请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.ParseURLRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.ProductResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/products/parse-taobao-password": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "解析淘口令",
"parameters": [
{
"description": "解析淘口令请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.ParseTaobaoPasswordRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.ParseTaobaoPasswordResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/products/search": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "搜索商品",
"parameters": [
{
"type": "string",
"description": "搜索关键词",
"name": "keyword",
"in": "query",
"required": true
},
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.ProductsResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/products/{id}": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "获取商品详情",
"parameters": [
{
"type": "string",
"description": "商品ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.ProductResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/products/{id}/collect": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "收藏商品",
"parameters": [
{
"type": "string",
"description": "商品ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
},
"delete": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "取消收藏商品",
"parameters": [
{
"type": "string",
"description": "商品ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/products/{id}/refresh": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"商品"
],
"summary": "刷新商品信息",
"parameters": [
{
"type": "string",
"description": "商品ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/upload/batch": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"multipart/form-data"
],
"produces": [
"application/json"
],
"tags": [
"上传"
],
"summary": "批量上传",
"parameters": [
{
"type": "file",
"description": "文件列表",
"name": "files",
"in": "formData",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"type": "object",
"additionalProperties": {
"type": "array",
"items": {
"type": "string"
}
}
}
}
}
]
}
}
}
}
},
"/api/v1/upload/image": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"multipart/form-data"
],
"produces": [
"application/json"
],
"tags": [
"上传"
],
"summary": "上传图片",
"parameters": [
{
"type": "file",
"description": "图片文件",
"name": "file",
"in": "formData",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"type": "object",
"additionalProperties": {
"type": "string"
}
}
}
}
]
}
}
}
}
},
"/api/v1/upload/video": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"multipart/form-data"
],
"produces": [
"application/json"
],
"tags": [
"上传"
],
"summary": "上传视频",
"parameters": [
{
"type": "file",
"description": "视频文件",
"name": "file",
"in": "formData",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"type": "object",
"additionalProperties": {
"type": "string"
}
}
}
}
]
}
}
}
}
},
"/api/v1/users/{id}": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"用户"
],
"summary": "获取用户资料",
"parameters": [
{
"type": "string",
"description": "用户ID",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.UserResponse"
}
}
}
]
}
}
}
},
"put": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"用户"
],
"summary": "更新用户资料",
"parameters": [
{
"type": "string",
"description": "用户ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "更新请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.UpdateProfileRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/users/{id}/follow": {
"post": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"用户"
],
"summary": "关注用户",
"parameters": [
{
"type": "string",
"description": "用户ID（被关注者）",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
},
"delete": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"用户"
],
"summary": "取消关注",
"parameters": [
{
"type": "string",
"description": "用户ID（被取消关注者）",
"name": "id",
"in": "path",
"required": true
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/users/{id}/followers": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"用户"
],
"summary": "获取粉丝列表",
"parameters": [
{
"type": "string",
"description": "用户ID",
"name": "id",
"in": "path",
"required": true
},
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/api.PageResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/users/{id}/following": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"用户"
],
"summary": "获取关注列表",
"parameters": [
{
"type": "string",
"description": "用户ID",
"name": "id",
"in": "path",
"required": true
},
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/api.PageResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/users/{id}/posts": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"帖子"
],
"summary": "获取用户帖子列表",
"parameters": [
{
"type": "string",
"description": "用户ID",
"name": "id",
"in": "path",
"required": true
},
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.FeedResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/wallet": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"钱包"
],
"summary": "获取钱包信息",
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.WalletResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/wallet/commissions": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"钱包"
],
"summary": "获取佣金记录",
"parameters": [
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.CommissionRecordsResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/wallet/withdraw": {
"post": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"钱包"
],
"summary": "申请提现",
"parameters": [
{
"description": "提现请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.WithdrawRequest"
}
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/wallet/withdrawals": {
"get": {
"security": [
{
"Bearer": []
}
],
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"钱包"
],
"summary": "获取提现记录",
"parameters": [
{
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
}
],
"responses": {
"200": {
"description": "OK",
"schema": {
"allOf": [
{
"$ref": "#/definitions/api.Response"
},
{
"type": "object",
"properties": {
"data": {
"$ref": "#/definitions/dto.WithdrawalsResponse"
}
}
}
]
}
}
}
}
}
},
"definitions": {
"api.PageResponse": {
"type": "object",
"properties": {
"items": {

        },
        "page": {
          "type": "integer"
        },
        "size": {
          "type": "integer"
        },
        "total": {
          "type": "integer"
        },
        "total_pages": {
          "type": "integer"
        }
      }
    },
    "api.Response": {
      "type": "object",
      "properties": {
        "code": {
          "description": "业务状态码（0表示成功）",
          "type": "integer"
        },
        "data": {
          "description": "数据"
        },
        "message": {
          "description": "消息",
          "type": "string"
        },
        "trace_id": {
          "description": "追踪 ID",
          "type": "string"
        }
      }
    },
    "dto.AddPostTagRequest": {
      "type": "object",
      "required": [
        "image_index",
        "product_id",
        "x",
        "y"
      ],
      "properties": {
        "image_index": {
          "type": "integer",
          "minimum": 0
        },
        "product_id": {
          "type": "integer"
        },
        "x": {
          "type": "number",
          "maximum": 1,
          "minimum": 0
        },
        "y": {
          "type": "number",
          "maximum": 1,
          "minimum": 0
        }
      }
    },
    "dto.CategoriesResponse": {
      "type": "object",
      "properties": {
        "categories": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.CategoryResponse"
          }
        }
      }
    },
    "dto.CategoryDistributionResponse": {
      "type": "object",
      "properties": {
        "categories": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.CategoryItem"
          }
        }
      }
    },
    "dto.CategoryItem": {
      "type": "object",
      "properties": {
        "category_id": {
          "type": "string"
        },
        "category_name": {
          "type": "string"
        },
        "count": {
          "type": "integer"
        },
        "gmv": {
          "type": "number"
        },
        "percentage": {
          "type": "number"
        }
      }
    },
    "dto.CategoryResponse": {
      "type": "object",
      "properties": {
        "children": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.CategoryResponse"
          }
        },
        "icon": {
          "type": "string"
        },
        "id": {
          "type": "integer"
        },
        "level": {
          "type": "integer"
        },
        "name": {
          "type": "string"
        },
        "parent_id": {
          "type": "integer"
        },
        "sort_order": {
          "type": "integer"
        }
      }
    },
    "dto.CollectRequest": {
      "type": "object",
      "properties": {
        "note": {
          "type": "string",
          "maxLength": 500
        }
      }
    },
    "dto.CommentResponse": {
      "type": "object",
      "properties": {
        "content": {
          "type": "string"
        },
        "created_at": {
          "type": "string"
        },
        "id": {
          "type": "integer"
        },
        "is_liked": {
          "type": "boolean"
        },
        "like_count": {
          "type": "integer"
        },
        "parent_id": {
          "type": "integer"
        },
        "post_id": {
          "type": "integer"
        },
        "replies": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.CommentResponse"
          }
        },
        "updated_at": {
          "type": "string"
        },
        "user": {
          "$ref": "#/definitions/dto.UserResponse"
        },
        "user_id": {
          "type": "integer"
        }
      }
    },
    "dto.CommentsResponse": {
      "type": "object",
      "properties": {
        "comments": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.CommentResponse"
          }
        },
        "has_more": {
          "type": "boolean"
        },
        "page": {
          "type": "integer"
        },
        "page_size": {
          "type": "integer"
        },
        "total": {
          "type": "integer"
        }
      }
    },
    "dto.CommissionRecordResponse": {
      "type": "object",
      "properties": {
        "amount": {
          "type": "number"
        },
        "created_at": {
          "type": "string"
        },
        "id": {
          "type": "integer"
        },
        "order_id": {
          "type": "string"
        },
        "product_id": {
          "type": "integer"
        },
        "rate": {
          "type": "number"
        },
        "settled_at": {
          "type": "string"
        },
        "status": {
          "type": "string"
        },
        "user_id": {
          "type": "integer"
        }
      }
    },
    "dto.CommissionRecordsResponse": {
      "type": "object",
      "properties": {
        "has_more": {
          "type": "boolean"
        },
        "page": {
          "type": "integer"
        },
        "page_size": {
          "type": "integer"
        },
        "records": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.CommissionRecordResponse"
          }
        },
        "total": {
          "type": "integer"
        }
      }
    },
    "dto.ConversionFunnelResponse": {
      "type": "object",
      "properties": {
        "add_cart": {
          "type": "integer"
        },
        "click": {
          "type": "integer"
        },
        "exposure": {
          "type": "integer"
        },
        "order": {
          "type": "integer"
        },
        "rates": {
          "$ref": "#/definitions/dto.ConversionRates"
        }
      }
    },
    "dto.ConversionRates": {
      "type": "object",
      "properties": {
        "add_cart_rate": {
          "type": "number"
        },
        "click_rate": {
          "type": "number"
        },
        "order_rate": {
          "type": "number"
        }
      }
    },
    "dto.ConvertLinkRequest": {
      "type": "object",
      "required": [
        "platform",
        "product_url"
      ],
      "properties": {
        "platform": {
          "type": "string",
          "enum": [
            "taobao",
            "jd"
          ]
        },
        "product_url": {
          "type": "string"
        }
      }
    },
    "dto.ConvertLinkResponse": {
      "type": "object",
      "properties": {
        "converted_url": {
          "type": "string"
        },
        "product": {
          "$ref": "#/definitions/dto.ProductResponse"
        },
        "taobao_password": {
          "type": "string"
        }
      }
    },
    "dto.CreateCategoryRequest": {
      "type": "object",
      "required": [
        "name"
      ],
      "properties": {
        "icon": {
          "type": "string"
        },
        "name": {
          "type": "string",
          "maxLength": 100
        },
        "parent_id": {
          "type": "integer"
        },
        "sort_order": {
          "type": "integer"
        }
      }
    },
    "dto.CreateCommentRequest": {
      "type": "object",
      "required": [
        "content"
      ],
      "properties": {
        "content": {
          "type": "string",
          "maxLength": 1000
        },
        "parent_id": {
          "type": "integer"
        }
      }
    },
    "dto.CreatePostRequest": {
      "type": "object",
      "required": [
        "content",
        "images"
      ],
      "properties": {
        "content": {
          "type": "string",
          "maxLength": 5000
        },
        "images": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "location": {
          "type": "string",
          "maxLength": 200
        },
        "topics": {
          "type": "array",
          "items": {
            "type": "string"
          }
        }
      }
    },
    "dto.DailyStatItem": {
      "type": "object",
      "properties": {
        "date": {
          "type": "string"
        },
        "likes": {
          "type": "integer"
        },
        "posts": {
          "type": "integer"
        },
        "views": {
          "type": "integer"
        }
      }
    },
    "dto.DraftResponse": {
      "type": "object",
      "properties": {
        "content": {
          "type": "string"
        },
        "created_at": {
          "type": "string"
        },
        "id": {
          "type": "integer"
        },
        "images": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "location": {
          "type": "string"
        },
        "topics": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "updated_at": {
          "type": "string"
        },
        "user_id": {
          "type": "integer"
        }
      }
    },
    "dto.DraftsResponse": {
      "type": "object",
      "properties": {
        "drafts": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.DraftResponse"
          }
        },
        "has_more": {
          "type": "boolean"
        },
        "page": {
          "type": "integer"
        },
        "page_size": {
          "type": "integer"
        },
        "total": {
          "type": "integer"
        }
      }
    },
    "dto.FeedResponse": {
      "type": "object",
      "properties": {
        "has_more": {
          "type": "boolean"
        },
        "page": {
          "type": "integer"
        },
        "page_size": {
          "type": "integer"
        },
        "posts": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.PostResponse"
          }
        },
        "total": {
          "type": "integer"
        }
      }
    },
    "dto.GMVTrendItem": {
      "type": "object",
      "properties": {
        "date": {
          "type": "string"
        },
        "gmv": {
          "type": "number"
        },
        "orders": {
          "type": "integer"
        }
      }
    },
    "dto.GMVTrendResponse": {
      "type": "object",
      "properties": {
        "period": {
          "type": "string"
        },
        "total_gmv": {
          "type": "number"
        },
        "trend": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.GMVTrendItem"
          }
        }
      }
    },
    "dto.LoginResponse": {
      "type": "object",
      "properties": {
        "access_token": {
          "type": "string"
        },
        "expires_in": {
          "type": "integer"
        },
        "refresh_token": {
          "type": "string"
        },
        "user": {
          "$ref": "#/definitions/dto.UserResponse"
        }
      }
    },
    "dto.LoginUserRequest": {
      "type": "object",
      "required": [
        "code",
        "phone"
      ],
      "properties": {
        "code": {
          "type": "string"
        },
        "phone": {
          "type": "string"
        }
      }
    },
    "dto.ParseTaobaoPasswordRequest": {
      "type": "object",
      "required": [
        "password"
      ],
      "properties": {
        "password": {
          "type": "string"
        }
      }
    },
    "dto.ParseTaobaoPasswordResponse": {
      "type": "object",
      "properties": {
        "product": {
          "$ref": "#/definitions/dto.ProductResponse"
        },
        "product_url": {
          "type": "string"
        }
      }
    },
    "dto.ParseURLRequest": {
      "type": "object",
      "required": [
        "url"
      ],
      "properties": {
        "url": {
          "type": "string"
        }
      }
    },
    "dto.PostResponse": {
      "type": "object",
      "properties": {
        "author": {
          "$ref": "#/definitions/dto.UserResponse"
        },
        "author_id": {
          "type": "integer"
        },
        "comment_count": {
          "type": "integer"
        },
        "content": {
          "type": "string"
        },
        "created_at": {
          "type": "string"
        },
        "id": {
          "type": "integer"
        },
        "images": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "is_collected": {
          "type": "boolean"
        },
        "is_liked": {
          "type": "boolean"
        },
        "like_count": {
          "type": "integer"
        },
        "location": {
          "type": "string"
        },
        "share_count": {
          "type": "integer"
        },
        "status": {
          "type": "string"
        },
        "topics": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "updated_at": {
          "type": "string"
        },
        "view_count": {
          "type": "integer"
        }
      }
    },
    "dto.PostStatsResponse": {
      "type": "object",
      "properties": {
        "avg_likes": {
          "type": "number"
        },
        "avg_views": {
          "type": "number"
        },
        "daily_stats": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.DailyStatItem"
          }
        },
        "period": {
          "type": "string"
        },
        "total_comments": {
          "type": "integer"
        },
        "total_likes": {
          "type": "integer"
        },
        "total_posts": {
          "type": "integer"
        },
        "total_shares": {
          "type": "integer"
        },
        "total_views": {
          "type": "integer"
        }
      }
    },
    "dto.ProductResponse": {
      "type": "object",
      "properties": {
        "category_id": {
          "type": "integer"
        },
        "click_url": {
          "type": "string"
        },
        "commission": {
          "type": "number"
        },
        "commission_rate": {
          "type": "number"
        },
        "coupon_amount": {
          "type": "number"
        },
        "coupon_url": {
          "type": "string"
        },
        "created_at": {
          "type": "string"
        },
        "final_price": {
          "type": "number"
        },
        "id": {
          "type": "integer"
        },
        "image_url": {
          "type": "string"
        },
        "is_collected": {
          "type": "boolean"
        },
        "original_price": {
          "type": "number"
        },
        "original_url": {
          "type": "string"
        },
        "platform": {
          "type": "string"
        },
        "platform_product_id": {
          "type": "string"
        },
        "price": {
          "type": "number"
        },
        "rating": {
          "type": "number"
        },
        "sales_count": {
          "type": "integer"
        },
        "shop_name": {
          "type": "string"
        },
        "title": {
          "type": "string"
        }
      }
    },
    "dto.ProductsResponse": {
      "type": "object",
      "properties": {
        "has_more": {
          "type": "boolean"
        },
        "page": {
          "type": "integer"
        },
        "page_size": {
          "type": "integer"
        },
        "products": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.ProductResponse"
          }
        },
        "total": {
          "type": "integer"
        }
      }
    },
    "dto.RefreshTokenRequest": {
      "type": "object",
      "required": [
        "refresh_token"
      ],
      "properties": {
        "refresh_token": {
          "type": "string"
        }
      }
    },
    "dto.RefreshTokenResponse": {
      "type": "object",
      "properties": {
        "access_token": {
          "type": "string"
        },
        "expires_in": {
          "type": "integer"
        }
      }
    },
    "dto.RegisterUserRequest": {
      "type": "object",
      "required": [
        "code",
        "phone"
      ],
      "properties": {
        "avatar": {
          "type": "string",
          "maxLength": 500
        },
        "code": {
          "type": "string"
        },
        "nickname": {
          "type": "string",
          "maxLength": 50
        },
        "phone": {
          "type": "string"
        }
      }
    },
    "dto.SaveDraftRequest": {
      "type": "object",
      "properties": {
        "content": {
          "type": "string",
          "maxLength": 5000
        },
        "images": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "location": {
          "type": "string",
          "maxLength": 200
        },
        "topics": {
          "type": "array",
          "items": {
            "type": "string"
          }
        }
      }
    },
    "dto.SendSMSRequest": {
      "type": "object",
      "required": [
        "phone",
        "type"
      ],
      "properties": {
        "phone": {
          "type": "string"
        },
        "type": {
          "type": "string",
          "enum": [
            "register",
            "login",
            "bind_phone",
            "withdraw"
          ]
        }
      }
    },
    "dto.SendSMSResponse": {
      "type": "object",
      "properties": {
        "expire_in": {
          "description": "过期时间（秒）",
          "type": "integer"
        }
      }
    },
    "dto.ShareRequest": {
      "type": "object",
      "required": [
        "platform"
      ],
      "properties": {
        "platform": {
          "type": "string",
          "enum": [
            "wechat",
            "weibo",
            "qq",
            "copy_link"
          ]
        }
      }
    },
    "dto.ShareResponse": {
      "type": "object",
      "properties": {
        "share_count": {
          "type": "integer"
        },
        "share_url": {
          "type": "string"
        }
      }
    },
    "dto.UpdateCategoryRequest": {
      "type": "object",
      "properties": {
        "icon": {
          "type": "string"
        },
        "name": {
          "type": "string",
          "maxLength": 100
        },
        "sort_order": {
          "type": "integer"
        }
      }
    },
    "dto.UpdateDraftRequest": {
      "type": "object",
      "properties": {
        "content": {
          "type": "string",
          "maxLength": 5000
        },
        "images": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "location": {
          "type": "string",
          "maxLength": 200
        },
        "topics": {
          "type": "array",
          "items": {
            "type": "string"
          }
        }
      }
    },
    "dto.UpdatePostRequest": {
      "type": "object",
      "properties": {
        "content": {
          "type": "string",
          "maxLength": 5000
        },
        "images": {
          "type": "array",
          "items": {
            "type": "string"
          }
        },
        "location": {
          "type": "string",
          "maxLength": 200
        },
        "topics": {
          "type": "array",
          "items": {
            "type": "string"
          }
        }
      }
    },
    "dto.UpdateProfileRequest": {
      "type": "object",
      "properties": {
        "avatar": {
          "type": "string",
          "maxLength": 500
        },
        "background": {
          "type": "string",
          "maxLength": 500
        },
        "bio": {
          "type": "string",
          "maxLength": 500
        },
        "nickname": {
          "type": "string",
          "maxLength": 50
        }
      }
    },
    "dto.UserResponse": {
      "type": "object",
      "properties": {
        "avatar": {
          "type": "string"
        },
        "background": {
          "type": "string"
        },
        "balance": {
          "type": "number"
        },
        "bio": {
          "type": "string"
        },
        "created_at": {
          "type": "string"
        },
        "email": {
          "type": "string"
        },
        "followers_count": {
          "type": "integer"
        },
        "following_count": {
          "type": "integer"
        },
        "id": {
          "type": "integer"
        },
        "is_verified": {
          "type": "boolean"
        },
        "jd_pid": {
          "type": "string"
        },
        "last_login_at": {
          "type": "string"
        },
        "nickname": {
          "type": "string"
        },
        "phone": {
          "type": "string"
        },
        "posts_count": {
          "type": "integer"
        },
        "status": {
          "type": "string"
        },
        "taobao_pid": {
          "type": "string"
        },
        "total_commission": {
          "type": "number"
        },
        "updated_at": {
          "type": "string"
        }
      }
    },
    "dto.UserStatsResponse": {
      "type": "object",
      "properties": {
        "created_at": {
          "type": "string"
        },
        "total_commission": {
          "type": "number"
        },
        "total_followers": {
          "type": "integer"
        },
        "total_likes": {
          "type": "integer"
        },
        "total_posts": {
          "type": "integer"
        },
        "total_views": {
          "type": "integer"
        },
        "user_id": {
          "type": "integer"
        }
      }
    },
    "dto.VerifySMSRequest": {
      "type": "object",
      "required": [
        "code",
        "phone",
        "type"
      ],
      "properties": {
        "code": {
          "type": "string"
        },
        "phone": {
          "type": "string"
        },
        "type": {
          "type": "string",
          "enum": [
            "register",
            "login",
            "bind_phone",
            "withdraw"
          ]
        }
      }
    },
    "dto.VerifySMSResponse": {
      "type": "object",
      "properties": {
        "is_valid": {
          "type": "boolean"
        }
      }
    },
    "dto.WalletResponse": {
      "type": "object",
      "properties": {
        "available_balance": {
          "type": "number"
        },
        "balance": {
          "type": "number"
        },
        "created_at": {
          "type": "string"
        },
        "frozen_amount": {
          "type": "number"
        },
        "id": {
          "type": "integer"
        },
        "total_commission": {
          "type": "number"
        },
        "updated_at": {
          "type": "string"
        },
        "user_id": {
          "type": "integer"
        },
        "withdrawn_amount": {
          "type": "number"
        }
      }
    },
    "dto.WithdrawRequest": {
      "type": "object",
      "required": [
        "account",
        "account_type",
        "amount"
      ],
      "properties": {
        "account": {
          "type": "string"
        },
        "account_name": {
          "type": "string"
        },
        "account_type": {
          "type": "string",
          "enum": [
            "alipay",
            "wechat",
            "bank"
          ]
        },
        "amount": {
          "type": "number"
        },
        "remark": {
          "type": "string"
        }
      }
    },
    "dto.WithdrawalResponse": {
      "type": "object",
      "properties": {
        "account": {
          "type": "string"
        },
        "account_name": {
          "type": "string"
        },
        "account_type": {
          "type": "string"
        },
        "amount": {
          "type": "number"
        },
        "created_at": {
          "type": "string"
        },
        "id": {
          "type": "integer"
        },
        "processed_at": {
          "type": "string"
        },
        "remark": {
          "type": "string"
        },
        "status": {
          "type": "string"
        },
        "updated_at": {
          "type": "string"
        },
        "user_id": {
          "type": "integer"
        }
      }
    },
    "dto.WithdrawalsResponse": {
      "type": "object",
      "properties": {
        "has_more": {
          "type": "boolean"
        },
        "page": {
          "type": "integer"
        },
        "page_size": {
          "type": "integer"
        },
        "total": {
          "type": "integer"
        },
        "withdrawals": {
          "type": "array",
          "items": {
            "$ref": "#/definitions/dto.WithdrawalResponse"
          }
        }
      }
    }
},
"securityDefinitions": {
"Bearer": {
"description": "Type \"Bearer\" followed by a space and JWT token.",
"type": "apiKey",
"name": "Authorization",
"in": "header"
}
}
}