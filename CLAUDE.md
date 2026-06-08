# 喵喵设计团队 - 项目规范

## 技术栈
- React 18 + TypeScript
- Ant Design 5.x 组件库
- CSS Modules 样式方案

## 命名规范
- 组件文件：PascalCase（如 `UserProfile.tsx`）
- 工具函数：camelCase（如 `formatDate.ts`）
- CSS 文件：与组件同名（如 `UserProfile.module.css`）

## 目录结构
```
src/
├── components/    ← 通用组件
├── pages/         ← 页面组件
├── hooks/         ← 自定义 Hooks
├── utils/         ← 工具函数
└── styles/        ← 全局样式
```

## 编码规范
- 所有组件使用 TypeScript，Props 必须定义 interface
- 优先使用 antd 内置组件，避免重复造轮子
- 颜色使用 CSS 变量，不硬编码色值
- 用户可见文案使用 i18n key

## 协作规范
- 提交前自查：代码是否通过 TypeScript 编译
- 组件需考虑空态、加载态、错误态
