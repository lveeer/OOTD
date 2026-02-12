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
"/api/v1/admin/users/{id}/ban": {
"post": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"管理员"
],
"summary": "封禁用户",
"parameters": [
{
"type": "string",
"description": "用户ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "封禁请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.BanUserRequest"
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
"/api/v1/admin/users/{id}/unban": {
"post": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"管理员"
],
"summary": "解封用户",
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
"$ref": "#/definitions/api.Response"
}
}
}
}
},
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
"$ref": "#/definitions/api.Response"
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
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/analytics/follower-growth": {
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
"summary": "获取粉丝增长趋势",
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
"$ref": "#/definitions/api.Response"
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
"$ref": "#/definitions/api.Response"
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
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/analytics/product-clicks": {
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
"summary": "获取商品点击统计",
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
"$ref": "#/definitions/api.Response"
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
"$ref": "#/definitions/api.Response"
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
"/api/v1/auth/login-password": {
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
"summary": "密码登录",
"parameters": [
{
"description": "登录请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.LoginWithPasswordRequest"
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
"/api/v1/config": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"配置"
],
"summary": "获取应用配置",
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
"$ref": "#/definitions/dto.AppConfigResponse"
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
"配置"
],
"summary": "设置配置",
"parameters": [
{
"description": "设置配置请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.SetConfigRequest"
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
"/api/v1/config/home": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"配置"
],
"summary": "获取首页配置",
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
"$ref": "#/definitions/dto.HomeConfigResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/config/list": {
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
"配置"
],
"summary": "列出配置",
"parameters": [
{
"enum": [
"general",
"home",
"push",
"other"
],
"type": "string",
"description": "配置分类",
"name": "category",
"in": "query"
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
"$ref": "#/definitions/dto.ConfigListResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/config/{key}": {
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
"配置"
],
"summary": "删除配置",
"parameters": [
{
"type": "string",
"description": "配置键",
"name": "key",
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
"/api/v1/conversations": {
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
"聊天"
],
"summary": "获取会话列表",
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
"$ref": "#/definitions/dto.ConversationListResponse"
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
"聊天"
],
"summary": "创建会话",
"parameters": [
{
"type": "string",
"description": "对方用户ID",
"name": "other_user_id",
"in": "query",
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
"$ref": "#/definitions/dto.ConversationResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/conversations/{id}": {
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
"聊天"
],
"summary": "获取会话详情",
"parameters": [
{
"type": "string",
"description": "会话ID",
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
"$ref": "#/definitions/dto.ConversationResponse"
}
}
}
]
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
"聊天"
],
"summary": "删除会话",
"parameters": [
{
"type": "string",
"description": "会话ID",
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
"/api/v1/conversations/{id}/messages": {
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
"聊天"
],
"summary": "获取消息列表",
"parameters": [
{
"type": "string",
"description": "会话ID",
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
"$ref": "#/definitions/dto.MessageListResponse"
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
"聊天"
],
"summary": "发送消息",
"parameters": [
{
"type": "string",
"description": "会话ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "发送消息请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.SendMessageRequest"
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
"$ref": "#/definitions/dto.MessageResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/conversations/{id}/pin": {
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
"聊天"
],
"summary": "置顶/取消置顶会话",
"parameters": [
{
"type": "string",
"description": "会话ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "置顶请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.PinConversationRequest"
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
"$ref": "#/definitions/dto.ConversationResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/conversations/{id}/read": {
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
"聊天"
],
"summary": "标记会话已读",
"parameters": [
{
"type": "string",
"description": "会话ID",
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
"/api/v1/feed/trending": {
"get": {
"description": "按热度排序获取趋势帖子列表，热度计算公式：点赞*1 + 评论*3 + 收藏*5 + 分享*8 + 浏览*0.1。支持按时间周期筛选（24小时、7天、30天）",
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"发现页"
],
"summary": "获取趋势帖子",
"parameters": [
{
"minimum": 1,
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"maximum": 100,
"minimum": 1,
"type": "integer",
"default": 20,
"description": "每页数量",
"name": "size",
"in": "query"
},
{
"enum": [
"24h",
"7d",
"30d"
],
"type": "string",
"default": "24h",
"description": "时间周期：24h-24小时, 7d-7天, 30d-30天",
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
"$ref": "#/definitions/dto.FeedResponse"
}
}
}
]
}
},
"400": {
"description": "Bad Request",
"schema": {
"$ref": "#/definitions/api.Response"
}
},
"500": {
"description": "Internal Server Error",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/messages/{id}": {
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
"聊天"
],
"summary": "撤回消息",
"parameters": [
{
"type": "integer",
"description": "消息ID",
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
"/api/v1/notifications": {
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
"通知"
],
"summary": "获取通知列表",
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
},
{
"enum": [
"like",
"comment",
"follow",
"system",
"commission"
],
"type": "string",
"description": "通知类型",
"name": "type",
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
"$ref": "#/definitions/dto.NotificationListResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/notifications/read-all": {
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
"通知"
],
"summary": "标记所有通知已读",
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
"/api/v1/notifications/stats": {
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
"通知"
],
"summary": "获取通知统计",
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
"$ref": "#/definitions/dto.NotificationStatsResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/notifications/{id}/read": {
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
"通知"
],
"summary": "标记通知已读",
"parameters": [
{
"type": "integer",
"description": "通知ID",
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
"/api/v1/posts/{id}/topics": {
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
"summary": "添加话题到帖子",
"parameters": [
{
"type": "string",
"description": "帖子ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "添加话题请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.AddPostTopicsRequest"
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
"/api/v1/posts/{id}/topics/{topicId}": {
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
"summary": "移除帖子的话题",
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
"description": "话题ID",
"name": "topicId",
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
"/api/v1/push/register": {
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
"推送"
],
"summary": "注册推送Token",
"parameters": [
{
"description": "注册推送Token请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.RegisterPushTokenRequest"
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
"$ref": "#/definitions/dto.PushTokenResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/push/send": {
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
"推送"
],
"summary": "发送推送通知",
"parameters": [
{
"description": "发送推送通知请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.SendNotificationRequest"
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
"$ref": "#/definitions/dto.SendNotificationResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/push/tokens": {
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
"推送"
],
"summary": "获取用户的所有推送Token",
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
"$ref": "#/definitions/dto.UserTokensResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/push/unregister": {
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
"推送"
],
"summary": "注销推送Token",
"parameters": [
{
"description": "注销推送Token请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.UnregisterPushTokenRequest"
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
"/api/v1/reports": {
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
"举报"
],
"summary": "列出举报",
"parameters": [
{
"enum": [
"pending",
"processing",
"resolved",
"rejected"
],
"type": "string",
"description": "处理状态",
"name": "status",
"in": "query"
},
{
"enum": [
"post",
"user",
"comment"
],
"type": "string",
"description": "目标类型",
"name": "target_type",
"in": "query"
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
"$ref": "#/definitions/dto.ReportsListResponse"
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
"举报"
],
"summary": "创建举报",
"parameters": [
{
"description": "创建举报请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.CreateReportRequest"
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
"$ref": "#/definitions/dto.ReportResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/reports/stats": {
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
"举报"
],
"summary": "获取举报统计",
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
"$ref": "#/definitions/dto.ReportStatsResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/reports/{id}": {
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
"举报"
],
"summary": "获取举报详情",
"parameters": [
{
"type": "string",
"description": "举报ID",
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
"$ref": "#/definitions/dto.ReportResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/reports/{id}/handle": {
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
"举报"
],
"summary": "处理举报",
"parameters": [
{
"type": "string",
"description": "举报ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "处理举报请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.HandleReportRequest"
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
"/api/v1/search": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"搜索"
],
"summary": "综合搜索",
"parameters": [
{
"type": "string",
"description": "搜索关键词",
"name": "keyword",
"in": "query",
"required": true
},
{
"enum": [
"all",
"post",
"user",
"product"
],
"type": "string",
"description": "搜索类型",
"name": "type",
"in": "query"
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
"$ref": "#/definitions/dto.SearchResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/search/history": {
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
"搜索"
],
"summary": "获取搜索历史",
"parameters": [
{
"type": "integer",
"default": 20,
"description": "数量限制",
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
"$ref": "#/definitions/dto.SearchHistoryResponse"
}
}
}
]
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
"搜索"
],
"summary": "清空搜索历史",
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
"/api/v1/search/history/{id}": {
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
"搜索"
],
"summary": "删除搜索历史",
"parameters": [
{
"type": "string",
"description": "历史ID",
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
"/api/v1/search/hot-keywords": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"搜索"
],
"summary": "获取热门搜索关键词",
"parameters": [
{
"type": "integer",
"default": 10,
"description": "数量限制",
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
"$ref": "#/definitions/dto.HotKeywordResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/topics": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"话题"
],
"summary": "获取话题列表",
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
},
{
"enum": [
"active",
"inactive",
"banned"
],
"type": "string",
"description": "状态",
"name": "status",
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
},
"post": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"话题"
],
"summary": "创建话题",
"parameters": [
{
"description": "创建请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.CreateTopicRequest"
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
"$ref": "#/definitions/dto.TopicResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/topics/hot": {
"get": {
"description": "按帖子数和关注数加权排序获取热门话题列表，权重为 posts_count * 0.6 + followers_count * 0.4",
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"发现页"
],
"summary": "获取热门话题",
"parameters": [
{
"maximum": 100,
"minimum": 1,
"type": "integer",
"default": 10,
"description": "返回数量，最大100",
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
"$ref": "#/definitions/dto.TopicResponse"
}
}
}
}
]
}
},
"400": {
"description": "Bad Request",
"schema": {
"$ref": "#/definitions/api.Response"
}
},
"500": {
"description": "Internal Server Error",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/topics/search": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"话题"
],
"summary": "搜索话题",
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
"/api/v1/topics/slug/{slug}": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"话题"
],
"summary": "根据 slug 获取话题",
"parameters": [
{
"type": "string",
"description": "话题标识",
"name": "slug",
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
"$ref": "#/definitions/dto.TopicResponse"
}
}
}
]
}
}
}
}
},
"/api/v1/topics/{id}": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"话题"
],
"summary": "获取话题详情",
"parameters": [
{
"type": "string",
"description": "话题ID",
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
"$ref": "#/definitions/dto.TopicResponse"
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
"话题"
],
"summary": "更新话题",
"parameters": [
{
"type": "string",
"description": "话题ID",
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
"$ref": "#/definitions/dto.UpdateTopicRequest"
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
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"话题"
],
"summary": "删除话题",
"parameters": [
{
"type": "string",
"description": "话题ID",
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
"/api/v1/topics/{id}/follow": {
"post": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"话题"
],
"summary": "关注话题",
"parameters": [
{
"type": "string",
"description": "话题ID",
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
"话题"
],
"summary": "取消关注话题",
"parameters": [
{
"type": "string",
"description": "话题ID",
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
"/api/v1/users/recommended": {
"get": {
"security": [
{
"Bearer": []
}
],
"description": "基于用户画像和内容质量推荐用户，按帖子数和粉丝数计算热度排序，自动排除已关注用户和当前用户。热度计算公式：posts_count * 0.7 + followers_count * 0.3",
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"发现页"
],
"summary": "获取推荐用户",
"parameters": [
{
"minimum": 1,
"type": "integer",
"default": 1,
"description": "页码",
"name": "page",
"in": "query"
},
{
"maximum": 100,
"minimum": 1,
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
"allOf": [
{
"$ref": "#/definitions/api.PageResponse"
},
{
"type": "object",
"properties": {
"items": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.UserResponse"
}
}
}
}
]
}
}
}
]
}
},
"400": {
"description": "Bad Request",
"schema": {
"$ref": "#/definitions/api.Response"
}
},
"401": {
"description": "Unauthorized",
"schema": {
"$ref": "#/definitions/api.Response"
}
},
"500": {
"description": "Internal Server Error",
"schema": {
"$ref": "#/definitions/api.Response"
}
}
}
}
},
"/api/v1/users/search": {
"get": {
"consumes": [
"application/json"
],
"produces": [
"application/json"
],
"tags": [
"搜索"
],
"summary": "搜索用户",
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
"$ref": "#/definitions/dto.SearchUsersResponse"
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
"/api/v1/users/{id}/avatar": {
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
"summary": "上传头像",
"parameters": [
{
"type": "string",
"description": "用户ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "上传头像请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.UploadAvatarRequest"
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
"$ref": "#/definitions/dto.UserResponse"
}
}
}
]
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
"/api/v1/users/{id}/password": {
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
"summary": "修改密码",
"parameters": [
{
"type": "string",
"description": "用户ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "修改密码请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.ChangePasswordRequest"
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
"/api/v1/users/{id}/phone": {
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
"summary": "更换手机号",
"parameters": [
{
"type": "string",
"description": "用户ID",
"name": "id",
"in": "path",
"required": true
},
{
"description": "更换手机号请求",
"name": "request",
"in": "body",
"required": true,
"schema": {
"$ref": "#/definitions/dto.ChangePhoneRequest"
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
"has_more": {
"type": "boolean"
},
"items": {},
"page": {
"type": "integer"
},
"page_size": {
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
"dto.AddPostTopicsRequest": {
"type": "object",
"required": [
"topic_ids"
],
"properties": {
"topic_ids": {
"type": "array",
"items": {
"type": "integer"
}
}
}
},
"dto.AppConfigResponse": {
"type": "object",
"properties": {
"app_name": {
"type": "string"
},
"app_version": {
"type": "string"
},
"contact_email": {
"type": "string"
},
"download_url": {
"type": "string"
},
"latest_version": {
"type": "string"
},
"min_supported_version": {
"type": "string"
},
"privacy_policy_url": {
"type": "string"
},
"user_agreement_url": {
"type": "string"
}
}
},
"dto.BanUserRequest": {
"type": "object",
"required": [
"reason"
],
"properties": {
"reason": {
"type": "string",
"maxLength": 500
}
}
},
"dto.Banner": {
"type": "object",
"properties": {
"id": {
"type": "integer"
},
"image_url": {
"type": "string"
},
"link_url": {
"type": "string"
},
"sort_order": {
"type": "integer"
},
"title": {
"type": "string"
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
"dto.ChangePasswordRequest": {
"type": "object",
"required": [
"new_password",
"old_password"
],
"properties": {
"new_password": {
"type": "string",
"maxLength": 50,
"minLength": 6
},
"old_password": {
"type": "string",
"minLength": 6
}
}
},
"dto.ChangePhoneRequest": {
"type": "object",
"required": [
"code",
"new_phone"
],
"properties": {
"code": {
"type": "string"
},
"new_phone": {
"type": "string"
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
"dto.ConfigItem": {
"type": "object",
"properties": {
"category": {
"type": "string"
},
"description": {
"type": "string"
},
"id": {
"type": "integer"
},
"is_public": {
"type": "boolean"
},
"key": {
"type": "string"
},
"updated_at": {
"type": "string"
},
"value": {
"type": "string"
},
"value_type": {
"type": "string"
}
}
},
"dto.ConfigListResponse": {
"type": "object",
"properties": {
"configs": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.ConfigItem"
}
},
"has_more": {
"type": "boolean"
},
"page": {
"type": "integer"
},
"size": {
"type": "integer"
},
"total": {
"type": "integer"
}
}
},
"dto.ConversationListResponse": {
"type": "object",
"properties": {
"conversations": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.ConversationResponse"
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
"dto.ConversationResponse": {
"type": "object",
"properties": {
"id": {
"type": "string"
},
"is_pinned": {
"type": "boolean"
},
"last_message": {
"$ref": "#/definitions/dto.LastMessage"
},
"participant": {
"$ref": "#/definitions/dto.UserSummary"
},
"unread_count": {
"type": "integer"
},
"updated_at": {
"type": "string"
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
"dto.CreateReportRequest": {
"type": "object",
"required": [
"reason",
"target_id",
"target_type"
],
"properties": {
"description": {
"type": "string",
"maxLength": 1000
},
"evidence_urls": {
"type": "array",
"items": {
"type": "string"
}
},
"reason": {
"type": "string",
"enum": [
"spam",
"harassment",
"violence",
"porn",
"copyright",
"other"
]
},
"target_id": {
"type": "integer",
"minimum": 1
},
"target_type": {
"type": "string",
"enum": [
"post",
"user",
"comment"
]
}
}
},
"dto.CreateTopicRequest": {
"type": "object",
"required": [
"name",
"slug"
],
"properties": {
"cover_image": {
"type": "string",
"maxLength": 500
},
"description": {
"type": "string",
"maxLength": 1000
},
"name": {
"type": "string",
"maxLength": 100
},
"slug": {
"type": "string",
"maxLength": 100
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
"dto.HandleReportRequest": {
"type": "object",
"required": [
"status"
],
"properties": {
"note": {
"type": "string",
"maxLength": 500
},
"status": {
"type": "string",
"enum": [
"processing",
"resolved",
"rejected"
]
}
}
},
"dto.HomeConfigResponse": {
"type": "object",
"properties": {
"banners": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.Banner"
}
},
"featured_topics": {
"type": "array",
"items": {
"type": "string"
}
},
"hot_categories": {
"type": "array",
"items": {
"type": "string"
}
},
"recommend_enable": {
"type": "boolean"
},
"recommend_limit": {
"type": "integer"
}
}
},
"dto.HotKeyword": {
"type": "object",
"properties": {
"keyword": {
"type": "string"
},
"search_count": {
"type": "integer"
}
}
},
"dto.HotKeywordResponse": {
"type": "object",
"properties": {
"keywords": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.HotKeyword"
}
},
"last_updated": {
"type": "string"
}
}
},
"dto.LastMessage": {
"type": "object",
"properties": {
"content": {
"type": "string"
},
"created_at": {
"type": "string"
},
"id": {
"type": "string"
},
"type": {
"$ref": "#/definitions/dto.MessageType"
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
"dto.LoginWithPasswordRequest": {
"type": "object",
"required": [
"password",
"phone"
],
"properties": {
"password": {
"type": "string",
"minLength": 6
},
"phone": {
"type": "string"
}
}
},
"dto.MessageListResponse": {
"type": "object",
"properties": {
"has_more": {
"type": "boolean"
},
"messages": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.MessageResponse"
}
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
"dto.MessageMetadata": {
"type": "object",
"properties": {
"height": {
"description": "图片高度",
"type": "integer"
},
"image_url": {
"description": "图片URL（type=image时）",
"type": "string"
},
"width": {
"description": "图片宽度",
"type": "integer"
}
}
},
"dto.MessageResponse": {
"type": "object",
"properties": {
"content": {
"type": "string"
},
"conversation_id": {
"type": "string"
},
"created_at": {
"type": "string"
},
"id": {
"type": "integer"
},
"is_read": {
"type": "boolean"
},
"is_recalled": {
"type": "boolean"
},
"metadata": {
"$ref": "#/definitions/dto.MessageMetadata"
},
"sender": {
"$ref": "#/definitions/dto.UserSummary"
},
"sender_id": {
"type": "integer"
},
"type": {
"$ref": "#/definitions/dto.MessageType"
}
}
},
"dto.MessageType": {
"type": "string",
"enum": [
"text",
"image",
"system"
],
"x-enum-comments": {
"MessageTypeImage": "图片消息",
"MessageTypeSystem": "系统消息",
"MessageTypeText": "文本消息"
},
"x-enum-descriptions": [
"文本消息",
"图片消息",
"系统消息"
],
"x-enum-varnames": [
"MessageTypeText",
"MessageTypeImage",
"MessageTypeSystem"
]
},
"dto.NotificationActor": {
"type": "object",
"properties": {
"avatar": {
"type": "string"
},
"id": {
"type": "string"
},
"nickname": {
"type": "string"
}
}
},
"dto.NotificationListResponse": {
"type": "object",
"properties": {
"has_more": {
"type": "boolean"
},
"notifications": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.NotificationResponse"
}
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
"dto.NotificationResponse": {
"type": "object",
"properties": {
"actor": {
"$ref": "#/definitions/dto.NotificationActor"
},
"amount": {
"description": "字符串类型，避免精度问题",
"type": "string"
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
"is_read": {
"type": "boolean"
},
"target_id": {
"type": "string"
},
"target_type": {
"type": "string"
},
"title": {
"type": "string"
},
"type": {
"$ref": "#/definitions/dto.NotificationType"
},
"user_id": {
"type": "integer"
}
}
},
"dto.NotificationStatsResponse": {
"type": "object",
"properties": {
"by_type": {
"type": "object",
"additionalProperties": {
"type": "integer"
}
},
"total_unread": {
"type": "integer"
}
}
},
"dto.NotificationType": {
"type": "string",
"enum": [
"like",
"comment",
"follow",
"mention",
"system",
"commission"
],
"x-enum-comments": {
"NotificationTypeComment": "评论通知",
"NotificationTypeCommission": "佣金通知",
"NotificationTypeFollow": "关注通知",
"NotificationTypeLike": "点赞通知",
"NotificationTypeMention": "提及通知",
"NotificationTypeSystem": "系统通知"
},
"x-enum-descriptions": [
"点赞通知",
"评论通知",
"关注通知",
"提及通知",
"系统通知",
"佣金通知"
],
"x-enum-varnames": [
"NotificationTypeLike",
"NotificationTypeComment",
"NotificationTypeFollow",
"NotificationTypeMention",
"NotificationTypeSystem",
"NotificationTypeCommission"
]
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
"dto.PinConversationRequest": {
"type": "object",
"required": [
"is_pinned"
],
"properties": {
"is_pinned": {
"type": "boolean"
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
"dto.PushResultItem": {
"type": "object",
"properties": {
"error": {
"type": "string"
},
"message_id": {
"type": "string"
},
"status_code": {
"type": "integer"
},
"success": {
"type": "boolean"
}
}
},
"dto.PushTokenResponse": {
"type": "object",
"properties": {
"created_at": {
"type": "string"
},
"device_info": {
"type": "string"
},
"device_token": {
"type": "string"
},
"id": {
"type": "integer"
},
"is_active": {
"type": "boolean"
},
"last_used_at": {
"type": "string"
},
"platform": {
"type": "string"
},
"user_id": {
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
"dto.RegisterPushTokenRequest": {
"type": "object",
"required": [
"device_token",
"platform"
],
"properties": {
"device_info": {
"type": "string"
},
"device_token": {
"type": "string"
},
"platform": {
"type": "string",
"enum": [
"ios",
"android",
"web"
]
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
"dto.ReportResponse": {
"type": "object",
"properties": {
"created_at": {
"type": "string"
},
"description": {
"type": "string"
},
"evidence_urls": {
"type": "array",
"items": {
"type": "string"
}
},
"handled_at": {
"type": "string"
},
"handled_by": {
"type": "integer"
},
"handling_note": {
"type": "string"
},
"id": {
"type": "integer"
},
"reason": {
"type": "string"
},
"reporter_id": {
"type": "integer"
},
"status": {
"type": "string"
},
"target_id": {
"type": "integer"
},
"target_type": {
"type": "string"
},
"updated_at": {
"type": "string"
}
}
},
"dto.ReportStatsResponse": {
"type": "object",
"properties": {
"pending": {
"type": "integer"
},
"processing": {
"type": "integer"
},
"rejected": {
"type": "integer"
},
"resolved": {
"type": "integer"
},
"total": {
"type": "integer"
}
}
},
"dto.ReportsListResponse": {
"type": "object",
"properties": {
"has_more": {
"type": "boolean"
},
"page": {
"type": "integer"
},
"reports": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.ReportResponse"
}
},
"size": {
"type": "integer"
},
"total": {
"type": "integer"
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
"dto.SearchHistoryItem": {
"type": "object",
"properties": {
"created_at": {
"type": "string"
},
"id": {
"type": "integer"
},
"keyword": {
"type": "string"
}
}
},
"dto.SearchHistoryResponse": {
"type": "object",
"properties": {
"items": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.SearchHistoryItem"
}
},
"total": {
"type": "integer"
}
}
},
"dto.SearchResponse": {
"type": "object",
"properties": {
"has_more": {
"type": "boolean"
},
"page": {
"type": "integer"
},
"posts": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.SearchResult"
}
},
"products": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.SearchResult"
}
},
"size": {
"type": "integer"
},
"total": {
"type": "integer"
},
"users": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.SearchResult"
}
}
}
},
"dto.SearchResult": {
"type": "object",
"properties": {
"content": {
"type": "string"
},
"data": {
"type": "object",
"additionalProperties": true
},
"id": {
"type": "integer"
},
"score": {
"type": "number"
},
"thumbnail": {
"type": "string"
},
"title": {
"type": "string"
},
"type": {
"type": "string"
}
}
},
"dto.SearchUsersResponse": {
"type": "object",
"properties": {
"has_more": {
"type": "boolean"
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
"users": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.SearchResult"
}
}
}
},
"dto.SendMessageRequest": {
"type": "object",
"required": [
"content",
"conversation_id",
"type"
],
"properties": {
"content": {
"type": "string"
},
"conversation_id": {
"type": "string"
},
"metadata": {
"$ref": "#/definitions/dto.MessageMetadata"
},
"type": {
"$ref": "#/definitions/dto.MessageType"
}
}
},
"dto.SendNotificationRequest": {
"type": "object",
"required": [
"body",
"title"
],
"properties": {
"badge": {
"type": "integer"
},
"body": {
"type": "string",
"maxLength": 500
},
"data": {
"type": "object",
"additionalProperties": true
},
"platforms": {
"type": "array",
"items": {
"type": "string"
}
},
"sound": {
"type": "string"
},
"title": {
"type": "string",
"maxLength": 100
},
"user_ids": {
"type": "array",
"items": {
"type": "integer"
}
}
}
},
"dto.SendNotificationResponse": {
"type": "object",
"properties": {
"failed_count": {
"type": "integer"
},
"results": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.PushResultItem"
}
},
"sent_count": {
"type": "integer"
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
"dto.SetConfigRequest": {
"type": "object",
"required": [
"category",
"key",
"value",
"value_type"
],
"properties": {
"category": {
"type": "string",
"enum": [
"general",
"home",
"push",
"other"
]
},
"description": {
"type": "string",
"maxLength": 500
},
"is_public": {
"type": "boolean"
},
"key": {
"type": "string"
},
"value": {
"type": "string"
},
"value_type": {
"type": "string",
"enum": [
"string",
"number",
"boolean",
"json"
]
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
"dto.TopicResponse": {
"type": "object",
"properties": {
"cover_image": {
"type": "string"
},
"created_at": {
"type": "string"
},
"created_by": {
"type": "integer"
},
"description": {
"type": "string"
},
"followers_count": {
"type": "integer"
},
"id": {
"type": "integer"
},
"is_followed": {
"type": "boolean"
},
"is_official": {
"type": "boolean"
},
"name": {
"type": "string"
},
"posts_count": {
"type": "integer"
},
"slug": {
"type": "string"
},
"status": {
"type": "string"
},
"updated_at": {
"type": "string"
}
}
},
"dto.UnregisterPushTokenRequest": {
"type": "object",
"required": [
"device_token"
],
"properties": {
"device_token": {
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
"dto.UpdateTopicRequest": {
"type": "object",
"properties": {
"cover_image": {
"type": "string",
"maxLength": 500
},
"description": {
"type": "string",
"maxLength": 1000
},
"name": {
"type": "string",
"maxLength": 100
},
"status": {
"type": "string",
"enum": [
"active",
"inactive",
"banned"
]
}
}
},
"dto.UploadAvatarRequest": {
"type": "object",
"required": [
"avatar"
],
"properties": {
"avatar": {
"type": "string",
"maxLength": 500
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
"is_followed": {
"type": "boolean"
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
"dto.UserSummary": {
"type": "object",
"properties": {
"avatar": {
"type": "string"
},
"id": {
"type": "string"
},
"nickname": {
"type": "string"
}
}
},
"dto.UserTokensResponse": {
"type": "object",
"properties": {
"tokens": {
"type": "array",
"items": {
"$ref": "#/definitions/dto.PushTokenResponse"
}
},
"total": {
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