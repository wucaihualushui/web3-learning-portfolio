# OpenZeppelin Contracts 开源项目贡献评估

- 项目：OpenZeppelin Contracts
- 官方仓库：https://github.com/OpenZeppelin/openzeppelin-contracts
- 评估日期：2026-08-13
- 最近维护证据：官方仓库仍公开且未归档；Issue #6431 于 2026-07-16 更新，仍处于 Open 状态
- 贡献规范链接：https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/CONTRIBUTING.md

## 项目如何运行测试

官方 `package.json` 的完整测试命令是 `npm test`，底层运行 Hardhat 测试。与本次候选问题直接相关的测试文件是：

```text
test/governance/extensions/GovernorTimelockCompound.test.js
```

本地固定副本为 OpenZeppelin Contracts `v5.4.0`。本轮读取了相关官方测试代码，没有单独运行 OpenZeppelin 的完整上游测试套件，因此不能把“读到测试用例”写成“本人已运行复现”。

## 候选 Issue

- Issue 链接：https://github.com/OpenZeppelin/openzeppelin-contracts/issues/6431
- 问题能否复现：官方 `v5.4.0` 测试代码已经覆盖重复调用，并显示提案会在 `queue()` 阶段回滚；本轮尚未由学习者亲手运行上游测试
- 预期行为：包含相同目标地址、金额和调用数据的重复操作时，在提案创建阶段阻止该提案，或按维护者最终决定清楚记录此限制
- 实际行为：提案可以创建和投票，但进入排队阶段后失败，最终无法执行
- 预计修改范围：可能涉及 `GovernorTimelockCompound`、自定义错误和治理测试；维护者也在讨论仅修改文档，以避免增加运行时 Gas
- 是否有人正在处理：是。Issue 已分配给 `gabrielrondon`，并已有代码方案 PR #6457、文档方案 PR #6640 等相关工作

## 是否适合作为第一次贡献

不适合。

理由：

1. Issue 已经分配，并已有多个 Pull Request，继续提交同类方案容易造成重复劳动。
2. 维护者仍在比较代码修复和文档说明，方案尚未完全确定。
3. 修改涉及 Governor 行为、Gas 权衡和上游测试，学习者目前还不能独立解释这些影响。

## 最小交付

本候选不认领，因此本次最小交付只有这份只读评估：

- 准备修改的上游文件：无。
- 准备新增或修改的上游测试：无。
- 明确不处理的范围：不评论认领、不重复提交 Pull Request、不修改治理合约。

## 来源

- Issue #6431：https://github.com/OpenZeppelin/openzeppelin-contracts/issues/6431
- 代码方案 PR #6457：https://github.com/OpenZeppelin/openzeppelin-contracts/pull/6457
- 文档方案 PR #6640：https://github.com/OpenZeppelin/openzeppelin-contracts/pull/6640
- 贡献规范：https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/CONTRIBUTING.md
- 官方测试文件：https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.4.0/test/governance/extensions/GovernorTimelockCompound.test.js

以上公开状态截至 2026-08-13，之后可能变化。
