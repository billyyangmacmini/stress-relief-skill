# stress-relief — 压力缓解与决策行动力

一个帮助用户在焦虑、压力或决策瘫痪时理清思路、制定行动计划的 AI Skill。

基于 [Agent Skills](https://agentskills.io) 开放标准，支持 Claude Code、OpenAI Codex、GitHub Copilot、Cursor、Gemini CLI 等 30+ 工具。

---

## 免责声明

> **本 Skill 仅提供结构化思维辅助，不构成心理咨询、心理治疗或医疗建议。**
>
> 若你或你身边的人正处于心理危机，请立即联系专业机构：
> - 全国心理援助热线：**400-161-9995**
> - 北京心理危机干预中心：**010-82951332**
> - 国际危机热线查询：https://www.findahelpline.com

---

## 使用说明

### 触发方式

直接对 AI 表达困扰即可自动触发，或手动调用：

```
/stress-relief
```

**会触发的情形：**
- "压力很大，不知道从哪里开始"
- "最近很焦虑，感觉做什么都是错的"
- "很纠结，不知道怎么选"
- "拖了很久，完全动不了"

**不会触发的情形：**
- "帮我分析一下这段代码"（无情绪上下文的纯技术请求）
- "帮我做一个项目计划表"（工具性请求，无困扰表达）

### 流程概览

Skill 会引导你完成 7 步：

1. 描述困扰（含危机检查）
2. 明确目标
3. 识别压力源
4. 看清困扰与目标的关系
5. 评估 worst-case 后果
6. 锁定最关键的一个问题
7. 制定具体行动计划 + 拆分任务

全程约 10-15 分钟，结束时输出一份结构化行动摘要。

---

## 安装

### Claude Code（个人）

```bash
git clone https://github.com/billyyangmacmini/stress-relief-skill.git
mkdir -p ~/.claude/skills/stress-relief
cp -r stress-relief-skill/* ~/.claude/skills/stress-relief/
```

或使用一键脚本：

```bash
curl -sSL https://raw.githubusercontent.com/billyyangmacmini/stress-relief-skill/main/install.sh | bash
```

### Claude Code（项目级）

```bash
mkdir -p .claude/skills/stress-relief
cp -r stress-relief-skill/* .claude/skills/stress-relief/
```

### 其他支持 Agent Skills 标准的工具

将本仓库内容复制到该工具指定的 skills 目录下即可。各工具路径参考：

| 工具 | Skills 路径 |
|------|------------|
| Claude Code | `~/.claude/skills/<name>/` |
| Gemini CLI | `~/.gemini/skills/<name>/` |
| Cursor | `.cursor/skills/<name>/` |
| OpenCode | `~/.opencode/skills/<name>/` |

---

## 文件结构

```
stress-relief-skill/
├── SKILL.md              # 主指令文件（Agent Skills 标准入口）
├── README.md             # 本文件：说明 + 免责声明 + 安装
└── examples/
    └── sample.md         # 示例输出格式
```

---

## License

MIT
