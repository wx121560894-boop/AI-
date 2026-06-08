# Claude Code 五层架构配置说明书（修正版）

---

## 一、文档概述

本文档定义 Claude Code 五层架构配置标准，用于 AI 代码助手的工程化规范配置。适用于团队协作、安全管控与插件统一管理。

### 五层架构速览

```
🧠 记忆层 (CLAUDE.md)    → 规范约束    → 「规则是什么」
📚 知识层 (Skills)       → 业务能力    → 「AI 会什么」
🛡️ 护栏层 (Hooks)       → 安全拦截    → 「什么不能做」
🤖 委派层 (Subagents)    → 任务拆分    → 「谁来做最好」
🔌 分发层 (Plugins)      → 插件拓展    → 「团队怎么用」
```

### 架构流转顺序

```
用户请求
  ↓
记忆层 ← 加载规范约束
  ↓
知识层 ← 匹配业务技能
  ↓
护栏层 ← 安全校验（前置钩子）
  ↓
委派层 ← 拆分派发子智能体
  ↓
护栏层 ← 结果校验（后置钩子）
  ↓
分发层 ← 插件能力拓展
  ↓
输出结果
```

---

## 二、第一层：记忆层（Memory Layer）

> **一句话：** 告诉 AI "我们团队的规矩是什么"

### 层级目录

```
项目根目录/
├── CLAUDE.md                   ← 项目级规范（优先级最高）
├── .claude/
│   └── rules/
│       ├── architecture.rules  ← 架构规范
│       ├── naming.rules        ← 命名规范
│       └── workflow.rules      ← 工作流规范
用户主目录/
├── ~/.claude/CLAUDE.md         ← 全局通用规范
```

### 文件明细

| 文件 | 位置 | 作用 | 示例内容 |
|------|------|------|----------|
| `CLAUDE.md` | 项目根目录 | 项目专属规则 | 技术栈、目录结构、代码风格 |
| `architecture.rules` | `.claude/rules/` | 架构规范 | 组件分层、状态管理方案 |
| `naming.rules` | `.claude/rules/` | 命名规范 | 文件命名、变量命名约定 |
| `workflow.rules` | `.claude/rules/` | 工作流规范 | Git 分支策略、Code Review 流程 |
| `~/.claude/CLAUDE.md` | 用户主目录 | 全局通用规范 | 跨项目统一的个人偏好 |

### CLAUDE.md 编写示例

```markdown
# 本项目规范

## 技术栈
- React 18 + TypeScript
- Ant Design 5.x 组件库
- Zustand 状态管理

## 命名规范
- 组件文件：PascalCase（如 UserProfile.tsx）
- 工具函数：camelCase（如 formatDate.ts）
- CSS 文件：kebab-case（如 user-profile.module.css）

## 目录结构
src/
├── components/    ← 通用组件
├── pages/         ← 页面组件
├── hooks/         ← 自定义 Hooks
├── utils/         ← 工具函数
└── styles/        ← 全局样式
```

### 决策指南：什么放记忆层？

| 问题 | 是 → 记忆层 | 否 → 其他层 |
|------|-------------|-------------|
| 是「总是要遵守」的规则吗？ | ✅ | ❌ |
| 是「项目或团队级别」的约定吗？ | ✅ | ❌ |
| 是「具体任务执行」的脚本吗？ | ❌ | → 知识层 |
| 是「安全检查」的规则吗？ | ❌ | → 护栏层 |

---

## 三、第二层：知识层（Knowledge Layer）

> **一句话：** 教 AI "这个业务怎么做"

### 层级目录

```
.claude/skills/
├── 设计稿还原/
│   ├── SKILL.md          ← 技能定义（必须）
│   ├── scripts/
│   │   └── extract-tokens.sh  ← 提取设计令牌
│   └── templates/
│       └── component.tsx       ← 组件模板
├── API对接/
│   ├── SKILL.md
│   └── scripts/
│       └── gen-api.ts
└── 代码审查/
    ├── SKILL.md
    └── context.md         ← 业务场景说明
```

### SKILL.md 模板

```markdown
---
name: 设计稿还原
description: 将 Figma/Sketch 设计稿还原为 React 组件，使用 Ant Design 组件库
---

# 设计稿还原技能

## 适用场景
- 需要将设计稿转为前端代码
- 设计稿基于 Ant Design 组件
- 目标框架为 React + TypeScript

## 工作流程
1. 分析设计稿中的组件层级
2. 匹配合适的 Ant Design 组件
3. 提取设计令牌（颜色、间距、字体）
4. 生成组件代码
5. 添加样式与响应式适配

## 注意事项
- 优先使用 antd 内置组件，避免重复造轮子
- 颜色使用 CSS 变量而非硬编码
- 所有文案支持 i18n
```

### 决策指南：什么放知识层？

| 问题 | 是 → 知识层 | 否 → 其他层 |
|------|-------------|-------------|
| 是「特定业务场景」的能力吗？ | ✅ | ❌ |
| 包含「可复用的脚本或模板」吗？ | ✅ | ❌ |
| 是「全局性的代码规范」吗？ | ❌ | → 记忆层 |
| 是「安全策略」吗？ | ❌ | → 护栏层 |

---

## 四、第三层：护栏层（Guardrail Layer）

> **一句话：** 给 AI 装上"保险丝"

### 层级目录

```
.claude/
├── hooks/
│   ├── pre-tool-use.sh       ← 执行前检查
│   └── post-tool-use.sh      ← 执行后处理
└── settings.json             ← Hooks 配置
```

### 核心钩子

| 钩子事件 | 触发时机 | 典型用途 |
|----------|----------|----------|
| `PreToolUse` | 工具调用之前 | 高危命令拦截、参数校验 |
| `PostToolUse` | 工具调用之后 | 日志记录、资源清理、格式化 |
| `Stop` | 会话结束 | 保存上下文、释放资源 |
| `SessionStart` | 会话启动 | 环境检查、加载配置 |

### settings.json 配置示例

```json
{
  "hooks": {
    "PreToolUse": [{
      "matcher": "Bash",
      "hooks": [{
        "type": "command",
        "command": "bash .claude/hooks/pre-tool-use.sh",
        "timeout": 10
      }]
    }],
    "PostToolUse": [{
      "matcher": "Write|Edit",
      "hooks": [{
        "type": "command",
        "command": "bash .claude/hooks/post-tool-use.sh",
        "timeout": 5
      }]
    }]
  }
}
```

### 安全清单：护栏层应拦截什么？

| 风险等级 | 操作类型 | 处理方式 |
|----------|----------|----------|
| 🔴 高危 | `rm -rf`、`sudo`、修改系统文件 | 直接拦截 |
| 🟡 中危 | 外部网络请求、数据库操作 | 确认后放行 |
| 🟢 低危 | 文件读写、代码搜索 | 放行，记录日志 |

### 决策指南：什么放护栏层？

| 问题 | 是 → 护栏层 | 否 → 其他层 |
|------|-------------|-------------|
| 涉及「安全风险控制」吗？ | ✅ | ❌ |
| 需要「自动触发检查」吗？ | ✅ | ❌ |
| 是「业务能力」吗？ | ❌ | → 知识层 |
| 是「子任务拆分」吗？ | ❌ | → 委派层 |

---

## 五、第四层：委派层（Delegation Layer）

> **一句话：** 把大任务拆给"专业小助手"并行处理

### 层级目录

```
.claude/agents/
├── code-reviewer.md       ← 代码审查专用 Agent
├── test-runner.md         ← 测试运行专用 Agent
└── ui-checker.md          ← UI 还原检查专用 Agent
```

### Agent 配置模板

```markdown
---
name: code-reviewer
description: 专项代码审核 Agent，检查代码质量、安全隐患和最佳实践
---

# 代码审查 Agent

## 职责
- 检查代码是否符合项目规范
- 发现潜在的安全漏洞
- 审查组件可复用性
- 验证 TypeScript 类型安全

## 审查维度
1. **正确性**：逻辑是否有 bug
2. **安全性**：是否有 XSS、注入等风险
3. **可维护性**：命名清晰、函数单一职责
4. **性能**：是否有不必要的重渲染、内存泄漏
```

### 委派模式

```
主任务：完成用户注册页面
  ↓
  ├── 子Agent 1：写表单组件
  ├── 子Agent 2：写 API 对接
  ├── 子Agent 3：写单元测试
  └── 子Agent 4：UI 还原检查
  ↓
汇总结果 → 返回给用户
```

### 决策指南：什么放委派层？

| 问题 | 是 → 委派层 | 否 → 其他层 |
|------|-------------|-------------|
| 任务「可拆成独立子任务」吗？ | ✅ | ❌ |
| 「多个子任务可并行处理」吗？ | ✅ | ❌ |
| 子任务有「独立的专业领域」吗？ | ✅ | ❌ |
| 只是一个「简单的单步操作」吗？ | ❌ | 不需要委派 |

---

## 六、第五层：分发层（Distribution Layer）

> **一句话：** 能力沉淀为插件，团队成员一键安装

> ⚠️ 注意：插件市场目前处于早期阶段，建议先配置前四层，本层作为未来扩展预留。

### 层级目录

```
.claude-plugin/
├── plugin.json          ← 插件元数据（注意：不是 manifest.json）
└── README.md            ← 使用说明
```

### plugin.json 模板

```json
{
  "name": "team-design-system",
  "version": "1.0.0",
  "description": "团队设计系统技能包：设计令牌提取、组件生成、UI还原检查",
  "skills": [
    "设计稿还原",
    "设计令牌管理",
    "UI还原检查"
  ],
  "agents": [
    "ui-checker"
  ],
  "hooks": [
    "post-tool-use.sh"
  ]
}
```

### 团队分发方式

| 方式 | 适用场景 | 配置 |
|------|----------|------|
| **Git 仓库** | 已内网环境 | `settings.json` → `extraKnownMarketplaces` |
| **NPM 包** | 已内网 npm 私服 | `settings.json` → `extraKnownMarketplaces` |
| **手动同步** | 小团队过渡期 | 复制 `.claude/` 目录到项目 |

---

## 七、快速上手：团队新成员接入清单

按顺序执行，新成员 5 分钟完成配置：

```
☐ 1. 配置全局 CLAUDE.md
     cp team-config/~/.claude/CLAUDE.md ~/.claude/CLAUDE.md

☐ 2. 配置项目 settings.json
     项目已包含 .claude/settings.json，无需操作

☐ 3. 安装 Skills
     项目 .claude/skills/ 已提交 Git，clone 即生效

☐ 4. 安装 Hooks
     项目 .claude/hooks/ 已包含，settings.json 已配置

☐ 5. 验证
     打开项目，对 Claude Code 说 "检查一下当前项目配置"
```

---

## 八、常见问题

| 问题 | 答案 |
|------|------|
| 规则冲突了怎么办？ | 项目级 > 全局级；.local > 共享配置 |
| Skills 太多会影响速度吗？ | 不会，AI 按需匹配，只加载相关的 |
| Hooks 报错会阻塞操作吗？ | 取决于配置，可以设 timeout 和 continueOnBlock |
| 插件层什么时候用？ | 当你有 3+ 个项目需要用同一套配置时 |

---

> 喵喵 UX 设计 · 2026.06 · v2.0 修正版
