---
name: 初始化项目
description: 一键创建新项目并自动搭建五层架构（记忆层、知识层、护栏层、委派层、分发层）
---

# 初始化项目

## 触发条件
- 用户说「初始化新项目」「新建项目」「创建项目」时触发
- 用户说 `/初始化项目 [项目名]` 时触发

## 工作流程

### 第一步：确认项目信息
向用户确认：
1. 项目名称（必填）
2. 项目路径（默认桌面/项目名）
3. 技术栈（默认：React 18 + TypeScript + Ant Design 5.x）

不要一次问三个问题！先问项目名，再逐个确认。

### 第二步：创建目录结构
按以下结构创建项目：

```
项目名/
├── CLAUDE.md
├── .claude/
│   ├── settings.json
│   ├── rules/
│   │   ├── architecture.rules
│   │   ├── naming.rules
│   │   └── workflow.rules
│   ├── skills/
│   │   └── 设计稿还原/
│   │       ├── SKILL.md
│   │       ├── scripts/
│   │       │   └── extract-tokens.sh
│   │       └── templates/
│   │           └── component.tsx
│   ├── hooks/
│   │   ├── pre-tool-use.sh
│   │   └── post-tool-use.sh
│   └── agents/
│       ├── code-reviewer.md
│       └── test-runner.md
└── .claude-plugin/
    └── plugin.json
```

### 第三步：写入配置
所有模板文件从当前项目的对应位置读取，然后写入新项目。

### 第四步：后续提示
创建完成后，告诉用户：
1. ✅ 项目已创建，路径在哪
2. 🎯 已加载的配置：列出各层
3. 💡 接下来可以做什么：「比如直接说'帮我写一个登录页面'」
