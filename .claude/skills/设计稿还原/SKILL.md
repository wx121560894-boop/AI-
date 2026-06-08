---
name: 设计稿还原
description: 将设计稿还原为 React 组件代码，使用 Ant Design 5.x 组件库和 CSS Modules
---

# 设计稿还原

## 适用场景
- 将 Figma / Sketch / 截图 转为可运行的前端代码
- 设计稿基于 Ant Design 组件体系
- 目标框架为 React 18 + TypeScript

## 工作流程
1. 分析设计稿的组件层级结构
2. 匹配合适的 antd 组件
3. 提取设计令牌（颜色、间距、字体、圆角）
4. 生成 TSX 组件代码
5. 编写 CSS Modules 样式
6. 添加响应式适配和交互状态

## 输出标准
- 组件覆盖：空态、加载态、正常态、错误态、边界态
- 所有颜色使用 CSS 变量
- Props 定义完整 TypeScript interface
- 遵循项目的命名规范（见 .claude/rules/naming.rules）

## 代码模板
参考 templates/component.tsx
