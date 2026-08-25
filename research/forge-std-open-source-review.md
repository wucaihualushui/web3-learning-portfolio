# forge-std 开源项目贡献评估

- 项目：forge-std
- 官方仓库：https://github.com/foundry-rs/forge-std
- 评估日期：2026-08-13
- 最近维护证据：同方向 PR #879 于 2026-08-10 关闭，维护者指出应修改 `foundry-rs/foundry` 中的真实源文件；截至评估时，Issue #394 仍开放且无人分配
- 贡献规范链接：https://github.com/foundry-rs/forge-std/blob/master/CONTRIBUTING.md

## 项目如何运行测试

`forge-std` 贡献规范要求代码修改至少通过：

```text
forge fmt --check
forge test -vvv
```

还要检查 Solidity `0.6.2`、`0.6.12`、`0.7.0`、`0.7.6` 和 `0.8.0` 的编译兼容性。

本候选的正确修改位置位于 `foundry-rs/foundry`。该仓库的贡献规范要求至少运行：

```text
make build
make pr
```

如果使用 AI 辅助，还必须在 Pull Request 中说明使用范围。

## 候选 Issue

- Issue 链接：https://github.com/foundry-rs/forge-std/issues/394
- 问题能否复现：文档缺口已从官方源文件确认。当前 `parseJson...` 的说明只写“读取 `key`”，没有说明对象字段路径需要写成 `.bar`；官方测试代码实际使用 `.basicString`、`.value` 和 `.url` 等带点号的路径。学习者尚未亲手运行最小复现
- 预期行为：官方说明明确告诉使用者，读取对象字段时应使用带前导点的 JSON 路径，例如 `.bar`
- 实际行为：当前源文件没有写明这项规则，使用者可能传入 `bar` 并遇到失败
- 预计修改范围：应修改 `foundry-rs/foundry/crates/cheatcodes/spec/src/vm.rs` 的 JSON 相关说明；生成数据随后由 `forge-std/scripts/vm.py` 生成 `forge-std/src/Vm.sol`，不能直接手改生成文件
- 是否有人正在处理：Issue 没有 Assignee，也没有查到新的开放 PR；已有同方向 PR #879，但它因修改了生成文件而于 2026-08-10 关闭

## 是否适合作为第一次贡献

不适合。

理由：

1. 表面上是一句文档说明，实际修改跨到大型 Rust 仓库 `foundry-rs/foundry`，还涉及生成文件与源文件的关系。
2. 学习者尚未亲手完成最小复现，也没有搭建并验证 `make build`、`make pr` 所需的 Foundry 上游开发环境。
3. 同方向 PR 已经因为改错文件而关闭，说明提交前必须理解生成流程，当前直接认领的返工风险较高。

这不表示 Issue 本身不适合任何新贡献者。结论只针对学习者当前的能力和验证证据。

## 最小交付

本候选当前不认领，因此本次最小交付是只读评估：

- 准备修改的上游文件：无。
- 准备新增或修改的上游测试：无。
- 明确不处理的范围：不直接修改 `forge-std/src/Vm.sol`，不评论认领，不提交未经上游检查的 Pull Request。

如果以后重新评估，最小技术范围应包括：

- 在 `foundry-rs/foundry/crates/cheatcodes/spec/src/vm.rs` 补充准确的 JSON 路径说明；
- 确认生成结果会进入 `forge-std/src/Vm.sol`；
- 按 `foundry-rs/foundry` 的贡献规范完成构建检查；
- 在 Pull Request 中披露 AI 辅助范围。

## 来源

- forge-std Issue #394：https://github.com/foundry-rs/forge-std/issues/394
- 已关闭的同方向 PR #879：https://github.com/foundry-rs/forge-std/pull/879
- forge-std 贡献规范：https://github.com/foundry-rs/forge-std/blob/master/CONTRIBUTING.md
- 自动生成脚本：https://github.com/foundry-rs/forge-std/blob/master/scripts/vm.py
- Foundry 真实源文件：https://github.com/foundry-rs/foundry/blob/master/crates/cheatcodes/spec/src/vm.rs
- Foundry JSON 测试：https://github.com/foundry-rs/foundry/blob/master/testdata/default/cheats/Json.t.sol
- Foundry 贡献规范：https://github.com/foundry-rs/foundry/blob/master/CONTRIBUTING.md

以上公开状态截至 2026-08-13，之后可能变化。
