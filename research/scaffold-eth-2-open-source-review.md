# Scaffold-ETH 2 开源项目贡献评估

- 项目：Scaffold-ETH 2
- 官方仓库：https://github.com/scaffold-eth/scaffold-eth-2
- 评估日期：2026-08-13
- 最近维护证据：Issue #1246 于 2026-07-07 更新；同方向 PR #1309 于同日创建，评估时 Issue 与 PR 均保持开放
- 贡献规范链接：https://github.com/scaffold-eth/scaffold-eth-2/blob/main/CONTRIBUTING.md

## 项目如何运行测试

官方根目录 `package.json` 提供以下入口：

```text
yarn test
yarn lint
yarn format
yarn next:check-types
```

其中 `yarn test` 当前转到 Hardhat 合约测试。候选问题位于 Next.js 网页部分，已有 PR 主要报告类型检查、代码规范检查、格式检查和样例输入验证。

学习者本轮没有克隆 Scaffold-ETH 2，也没有亲手运行以上检查或在本地启动区块浏览器，因此不能写成“本人已复现页面显示结果”。

## 候选 Issue

- Issue 链接：https://github.com/scaffold-eth/scaffold-eth-2/issues/1246
- 问题能否复现：尚未由学习者亲手运行复现；官方 Issue 描述与当前 `main` 分支的 `decodeTxData.ts` 均能确认代码仍只检查 `0x60e06040`
- 预期行为：合约创建交易应被识别并跳过普通函数解码，或清楚显示为合约创建
- 实际行为：Issue 报告常见的 `0x60806040` 创建指令没有被当前条件排除，随后可能被标记为 `⚠️ Unknown`；学习者尚未亲手验证最终页面表现
- 预计修改范围：主要涉及 `packages/nextjs/utils/scaffold-eth/decodeTxData.ts`；准确方案还要决定应识别一个还是多个创建指令前缀，并完成网页部分适用的验证
- 是否有人正在处理：是。围绕 #1246 已找到 PR #1247、#1249、#1250 和 #1309；评估时 #1250、#1309 仍开放，#1309 的作者还在 Issue 评论中明确说明正在处理

## 是否适合作为第一次贡献

不适合。

理由：

1. 已有 4 个同方向 Pull Request，其中 2 个仍开放，再提交相同方案会造成重复劳动。
2. 已关闭的 PR 显示维护者对匹配范围、额外文件和账户状态都有具体要求，最终方案不能只根据 Issue 中的一行建议直接确定。
3. 学习者尚未亲手运行网页部分的验证，也没有复现区块浏览器中的 `⚠️ Unknown` 表现。

本次最关键的排除理由是任务已经有人处理。这个结论不表示学习者永远没有能力修改该文件。

## 最小交付

本候选不认领，因此本次最小交付是只读评估：

- 准备修改的上游文件：无。
- 准备新增或修改的上游测试：无。
- 明确不处理的范围：不提交第 5 个重复 Pull Request，不在 Issue 中发送泛泛的认领回复，不声称已经亲手复现。

如果以后评估其他 Scaffold-ETH 2 候选，开工前还要满足贡献规范中的要求：先创建或找到对应 Issue，获得核心贡献者同意，并检查已有 Issue 和 Pull Request。

## 来源

- 官方 README：https://github.com/scaffold-eth/scaffold-eth-2/blob/main/README.md
- 贡献规范：https://github.com/scaffold-eth/scaffold-eth-2/blob/main/CONTRIBUTING.md
- 官方 `package.json`：https://github.com/scaffold-eth/scaffold-eth-2/blob/main/package.json
- Issue #1246：https://github.com/scaffold-eth/scaffold-eth-2/issues/1246
- PR #1247：https://github.com/scaffold-eth/scaffold-eth-2/pull/1247
- PR #1249：https://github.com/scaffold-eth/scaffold-eth-2/pull/1249
- PR #1250：https://github.com/scaffold-eth/scaffold-eth-2/pull/1250
- PR #1309：https://github.com/scaffold-eth/scaffold-eth-2/pull/1309
- 当前候选文件：https://github.com/scaffold-eth/scaffold-eth-2/blob/main/packages/nextjs/utils/scaffold-eth/decodeTxData.ts

以上公开状态截至 2026-08-13，之后可能变化。
