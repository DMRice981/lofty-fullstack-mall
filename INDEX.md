# Aran Shop 项目索引

## 📚 文档总览

| 文档名称 | 说明 | 路径 |
|---------|------|------|
| 📖 项目简介 | 项目整体介绍和快速开始 | [README.md](file:///c:/Users/Lenovo/Desktop/cxode/README.md) |
| 📘 开发指南 | 详细的开发文档 | [DEVELOPMENT_GUIDE.md](file:///c:/Users/Lenovo/Desktop/cxode/springboot/DEVELOPMENT_GUIDE.md) |
| 🎨 前端文档 | 前端项目结构和开发规范 | [shop-aran/README.md](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/README.md) |
| 📑 项目索引 | 本文档，快速查找项目内容 | - |

---

## 🔍 快速导航

### 后端 (Spring Boot)

#### 控制器层 (Controller)

| 控制器 | 功能模块 | 文件路径 |
|--------|---------|---------|
| 用户管理 | 用户注册、登录、信息管理 | [UserController.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/controller/UserController.java) |
| 商家管理 | 商家注册、登录 | [SellerController.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/controller/SellerController.java) |
| 管理员管理 | 管理员登录 | [AdminController.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/controller/AdminController.java) |
| 商品管理 | 商品 CRUD、搜索 | [GoodsController.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/controller/GoodsController.java) |
| 分类管理 | 分类 CRUD | [CategoryController.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/controller/CategoryController.java) |
| 订单管理 | 订单 CRUD、支付、发货、收货 | [OrderController.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/controller/OrderController.java) |
| 购物车管理 | 购物车 CRUD | [CartController.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/controller/CartController.java) |
| 售后管理 | 售后申请、处理 | [AfterSaleController.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/controller/AfterSaleController.java) |
| 轮播图管理 | 轮播图 CRUD | [BannerController.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/controller/BannerController.java) |
| 地址管理 | 收货地址 CRUD | [UserAddressController.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/controller/UserAddressController.java) |
| 评论管理 | 商品评论 CRUD | [GoodsCommentController.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/controller/GoodsCommentController.java) |

#### 配置类 (Config)

| 配置类 | 说明 | 文件路径 |
|--------|------|---------|
| 跨域配置 | 前后端分离跨域支持 | [CorsConfig.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/config/CorsConfig.java) |
| 环境变量 | Dotenv 配置加载 | [DotenvConfig.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/config/DotenvConfig.java) |
| 时间格式 | 统一时间格式配置 | [JacksonConfig.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/config/JacksonConfig.java) |
| 异常处理 | 全局异常捕获和处理 | [GlobalExceptionHandler.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/config/GlobalExceptionHandler.java) |
| Web配置 | 拦截器注册 | [WebMvcConfig.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/config/WebMvcConfig.java) |
| 常量定义 | 状态码、错误码常量 | [Constants.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/config/Constants.java) |

#### 数据传输对象 (DTO)

| DTO | 说明 | 文件路径 |
|-----|------|---------|
| 订单DTO | 订单创建和详情（包含用户ID、地址ID、商品列表[goodsList]和订单项[orderItems]） | [OrderDTO.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/dto/OrderDTO.java) |
| 售后DTO | 售后信息组合 | [AfterSaleDTO.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/dto/AfterSaleDTO.java) |
| 商品视图对象 | 商品信息含商家信息 | [GoodsWithSellerVO.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/dto/GoodsWithSellerVO.java) |

#### 拦截器 (Interceptor)

| 拦截器 | 说明 | 文件路径 |
|--------|------|---------|
| 登录拦截器 | 接口访问权限控制 | [LoginInterceptor.java](file:///c:/Users/Lenovo/Desktop/cxode/springboot/src/main/java/com/mybatisplus/interceptor/LoginInterceptor.java) |

---

### 前端 (Vue 3)

#### 插件系统 (Plugins)

| 插件 | 说明 | 文件路径 |
|------|------|---------|
| 认证插件 | 用户/商家/管理员状态管理 | [auth.js](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/plugins/auth.js) |
| HTTP插件 | 统一 API 请求封装 | [request.js](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/plugins/request.js) |
| 消息插件 | Element Plus 消息增强 | [element.js](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/plugins/element.js) |
| 进度条 | 路由切换进度条 | [progress.js](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/plugins/progress.js) |

#### 用户页面 (Views)

| 页面 | 说明 | 路径 | 文件 |
|------|------|------|------|
| 首页 | 商品列表、分类导航、轮播图 | `/` | [Index.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/Index.vue) |
| 登录 | 用户登录 | `/login` | [Login.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/Login.vue) |
| 注册 | 用户注册 | `/register` | [Register.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/Register.vue) |
| 商品详情 | 商品详情、购买、加购 | `/goods/:id` | [GoodsDetail.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/GoodsDetail.vue) |
| 购物车 | 购物车管理 | `/cart` | [Cart.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/Cart.vue) |
| 结算 | 订单确认和提交 | `/checkout` | [Checkout.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/Checkout.vue) |
| 订单 | 用户订单列表 | `/order` | [Order.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/Order.vue) |
| 地址管理 | 收货地址管理 | `/address` | [Address.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/Address.vue) |
| 个人中心 | 用户信息管理 | `/user` | [User.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/User.vue) |
| 售后申请 | 售后申请和记录 | `/after-sale` | [AfterSale.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/AfterSale.vue) |
| 商品评论 | 商品评价 | `/comment` | [Comment.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/Comment.vue) |

#### 商家页面 (Seller Views)

| 页面 | 说明 | 路径 | 文件 |
|------|------|------|------|
| 商家登录 | 商家登录 | `/seller/login` | [SellerLogin.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/seller/SellerLogin.vue) |
| 商家注册 | 商家注册 | `/seller/register` | [SellerRegister.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/seller/SellerRegister.vue) |
| 商家中心 | 商家首页 | `/seller` | [SellerIndex.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/seller/SellerIndex.vue) |
| 商品管理 | 商家商品管理 | `/seller/goods` | [SellerGoods.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/seller/SellerGoods.vue) |
| 订单管理 | 商家订单和发货 | `/seller/order` | [SellerOrder.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/seller/SellerOrder.vue) |
| 售后处理 | 商家售后处理 | `/seller/after-sale` | [SellerAfterSale.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/seller/SellerAfterSale.vue) |

#### 管理员页面 (Admin Views)

| 页面 | 说明 | 路径 | 文件 |
|------|------|------|------|
| 管理员登录 | 管理员登录 | `/admin/login` | [AdminLogin.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/admin/AdminLogin.vue) |
| 管理后台 | 管理员首页 | `/admin` | [AdminIndex.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/admin/AdminIndex.vue) |
| 商品管理 | 管理员商品管理 | `/admin/goods` | [GoodsManage.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/admin/GoodsManage.vue) |
| 分类管理 | 管理员分类管理 | `/admin/category` | [CategoryManage.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/admin/CategoryManage.vue) |
| 轮播图管理 | 管理员轮播图 | `/admin/banner` | [BannerManage.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/admin/BannerManage.vue) |
| 订单管理 | 管理员订单管理 | `/admin/order` | [OrderManage.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/admin/OrderManage.vue) |
| 用户管理 | 管理员用户管理 | `/admin/user` | [UserManage.vue](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/src/views/admin/UserManage.vue) |

---

## 📊 数据库表结构

| 表名 | 说明 | 字段列表 |
|------|------|---------|
| user | 用户表 | id, username, password, phone, email, avatar, status, is_delete, create_time, update_time |
| seller | 商家表 | id, username, password, shop_name, phone, create_time |
| admin | 管理员表 | id, admin_name, password, nickname, status, create_time |
| goods | 商品表 | id, category_id, goods_name, goods_img, price, market_price, stock, sales, goods_desc, status, is_delete, create_time, update_time, seller_id |
| category | 分类表 | id, name, pid, sort, is_delete, create_time |
| cart | 购物车表 | id, user_id, goods_id, num, create_time, update_time |
| `order` | 订单表 | id, order_no, user_id, address_id, total_price, pay_price, pay_status, order_status, pay_time, send_time, confirm_time, create_time |
| order_item | 订单项表 | id, order_no, goods_id, goods_name, goods_img, price, num, create_time |
| user_address | 地址表 | id, user_id, name, phone, province, city, district, detail, is_default, create_time |
| goods_comment | 评论表 | id, goods_id, user_id, order_no, score, content, comment_img, create_time |
| banner | 轮播图表 | id, img_url, link_url, sort, status, create_time |
| after_sale | 售后表 | id, order_id, user_id, seller_id, goods_id, reason, status, create_time |

---

## 🔧 订单状态流转

```
┌─────────────┐
│   0: 待支付  │ ←──────────────────────────────┐
└──────┬──────┘                               │
       │ 支付                                 │
       ▼                                      │
┌─────────────┐                               │
│   1: 待发货  │ ←────────────────────────────┐│
└──────┬──────┘                              ││
       │ 发货                                ││
       ▼                                      ││
┌─────────────┐                               ││
│   2: 已发货  │ ←────────────────────────────┘│
└──────┬──────┘                              │
       │ 确认收货                            │
       ▼                                      │
┌─────────────┐                               │
│   3: 已完成  │                               │
└─────────────┘                               │
       │                                      │
       │ 取消订单 ─────────────────────────────┘
       ▼
┌─────────────┐
│   4: 已取消  │
└─────────────┘
```

---

## 🚀 快速操作指南

### 添加新功能

1. **后端开发**
   - 创建实体类：`entity/` 目录
   - 创建 Mapper：`mapper/` 目录
   - 创建 Service：`service/` 目录
   - 创建 Controller：`controller/` 目录
   - 添加常量：`Constants.java`

2. **前端开发**
   - 创建页面组件：`views/` 目录
   - 配置路由：`router/index.js`
   - 使用插件：`inject('http')`、`inject('auth')`
   - 代码格式化：`npm run format`

### 常见问题排查

| 问题 | 解决方案 | 相关文件 |
|------|---------|---------|
| 后端启动失败 | 检查数据库配置 | `.env` 文件 |
| 前端无法连接后端 | 检查 API 地址配置 | `shop-aran/.env` |
| 登录失败 | 检查 session 配置 | `LoginInterceptor.java` |
| 商品不显示 | 检查商品状态 | 数据库 `goods` 表 |
| 订单无法创建 | 检查商品库存 | 数据库 `goods.stock` 字段 |

---

## 📞 技术支持

- 📧 项目 Issues: [GitHub Issues](file:///c:/Users/Lenovo/Desktop/cxode)
- 📖 开发文档: [DEVELOPMENT_GUIDE.md](file:///c:/Users/Lenovo/Desktop/cxode/springboot/DEVELOPMENT_GUIDE.md)
- 🎨 前端指南: [shop-aran/README.md](file:///c:/Users/Lenovo/Desktop/cxode/shop-aran/README.md)

---

**最后更新**: 2024-01-01  
**项目版本**: 1.0.0
