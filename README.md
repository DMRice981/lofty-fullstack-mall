# Aran Shop - 全栈电商系统

## 📚 项目简介

Aran Shop 是一个基于 Spring Boot + Vue 3 + Element Plus 的全栈电商系统，采用前后端分离架构，支持用户、商家、管理员三种角色。

## 🏗️ 技术架构

### 后端技术栈
- **框架**: Spring Boot 3.2.5
- **ORM**: MyBatis Plus 3.5.6
- **数据库**: MySQL 8.0+
- **构建工具**: Maven
- **Java版本**: JDK 17+

### 前端技术栈
- **框架**: Vue 3 (Composition API)
- **构建工具**: Vite
- **UI组件库**: Element Plus
- **路由**: Vue Router 4
- **HTTP客户端**: Axios
- **Node版本**: 20.19+

## 📁 项目结构

```
cxode/
├── shop-aran/              # 前端项目 (Vue 3)
│   ├── src/
│   │   ├── api/          # API 接口定义
│   │   ├── assets/        # 静态资源
│   │   ├── plugins/      # Vue 插件系统
│   │   ├── router/       # 路由配置
│   │   ├── utils/        # 工具函数
│   │   └── views/        # 页面组件
│   │       ├── admin/    # 管理员页面
│   │       ├── seller/    # 商家页面
│   │       └── 用户页面   # 用户相关页面
│   ├── public/           # 公共资源
│   └── package.json
│
├── springboot/            # 后端项目 (Spring Boot)
│   ├── src/
│   │   └── main/
│   │       ├── java/com/mybatisplus/
│   │       │   ├── config/      # 配置类
│   │       │   ├── controller/ # 控制器
│   │       │   ├── entity/      # 实体类
│   │       │   ├── mapper/      # 数据访问层
│   │       │   ├── service/     # 业务逻辑层
│   │       │   ├── dto/         # 数据传输对象
│   │       │   └── interceptor/ # 拦截器
│   │       └── resources/
│   │           └── application.yml
│   └── pom.xml
│
├── database_init.sql      # 数据库初始化脚本
└── DEVELOPMENT_GUIDE.md   # 开发指南
```

## 🎯 核心功能

### 用户模块
- ✅ 用户注册与登录
- ✅ 商品浏览与搜索
- ✅ 购物车管理
- ✅ 订单管理
- ✅ 收货地址管理
- ✅ 售后申请

### 商家模块
- ✅ 商家注册与登录
- ✅ 商品管理（添加、编辑、上架/下架）
- ✅ 订单管理（含发货功能）
- ✅ 售后处理

### 管理员模块
- ✅ 分类管理（树形结构）
- ✅ 商品管理（含商家信息显示）
- ✅ 轮播图管理
- ✅ 用户管理
- ✅ 订单管理

## 🚀 快速开始

### 1. 环境准备

```bash
# 克隆项目
git clone <repository-url>
cd cxode

# 安装前端依赖
cd shop-aran
npm install

# 初始化数据库
mysql -u root -p < database_init.sql
```

### 2. 配置环境变量

**后端配置** (`springboot/.env`):
```env
SERVER_PORT=8081
DB_HOST=localhost
DB_PORT=3306
DB_NAME=shop_mall
DB_USERNAME=root
DB_PASSWORD=your_password
```

**前端配置** (`shop-aran/.env`):
```env
VITE_API_BASE_URL=http://localhost:8081
VITE_API_PREFIX=/api
```

### 3. 启动项目

**启动后端**:
```bash
cd springboot
.\mvnw.cmd spring-boot:run
```

**启动前端**:
```bash
cd shop-aran
npm run dev
```

### 4. 访问项目

- 前端地址: http://localhost:5173
- 后端地址: http://localhost:8081
- 测试账号:
  - 管理员: `admin` / `123456`
  - 商家: `seller1` / `123456`
  - 用户: `user1` / `123456`

## 📖 项目文档

| 文档 | 说明 | 路径 |
|------|------|------|
| 开发指南 | 详细的开发文档和最佳实践 | [DEVELOPMENT_GUIDE.md](file:///c:/Users/Lenovo/Desktop/cxode/springboot/DEVELOPMENT_GUIDE.md) |
| 数据库设计 | 数据库表结构说明 | 见 DEVELOPMENT_GUIDE.md 第三章 |
| API接口 | 后端接口说明 | 见 DEVELOPMENT_GUIDE.md 第四章 |
| 前端架构 | 前端项目结构和插件系统 | 见 DEVELOPMENT_GUIDE.md 第五章 |

## 🔧 开发规范

### 代码风格
- 后端使用构造函数注入（`@RequiredArgsConstructor`）
- 前端统一使用 `http` 插件进行 API 调用
- 使用常量类管理状态码和枚举值
- 代码提交前执行格式化

### Git 提交规范
```
feat: 新功能
fix: 修复bug
docs: 文档更新
style: 代码格式调整
refactor: 重构
test: 测试相关
chore: 构建/工具相关
```

## 📊 项目状态

### 已完成功能 ✅
- [x] 用户模块
- [x] 商家模块（含订单发货功能）
- [x] 管理员模块
- [x] 订单模块（含完整状态流转）
- [x] 售后模块
- [x] 前后端请求统一
- [x] 统一认证和权限管理

### 待优化项 🔄
- [ ] 评论功能完善
- [ ] 消息通知系统
- [ ] 数据统计报表
- [ ] 商品推荐算法

## 🛠️ 常用命令

```bash
# 后端命令
cd springboot
.\mvnw.cmd clean compile    # 编译
.\mvnw.cmd spring-boot:run    # 运行
.\mvnw.cmd clean package      # 打包

# 前端命令
cd shop-aran
npm install                  # 安装依赖
npm run dev                  # 开发模式
npm run build                # 生产构建
npm run format               # 代码格式化
```

## 📝 开发注意事项

1. **数据库**: 仅使用 `database_init.sql`，不要创建其他初始化文件
2. **环境变量**: 敏感信息存储在 `.env` 文件，不要提交到版本控制
3. **API调用**: 前端统一使用 `http` 插件，禁止直接使用 `fetch`
4. **状态管理**: 使用 `auth` 插件进行用户状态管理
5. **订单状态**: 
   - 0: 待支付
   - 1: 待发货
   - 2: 已发货
   - 3: 已完成
   - 4: 已取消

## 🤝 贡献指南

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建 Pull Request

## 📄 许可证

本项目仅供学习交流使用。

## 📞 联系方式

如有问题，请通过项目 Issues 页面反馈。

---

**Happy Coding! 🚀**
