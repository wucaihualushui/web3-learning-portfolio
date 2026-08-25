# wucaihualushui｜Web3 初级作品集

我正在学习 Web3 项目研究、技术文档协作和 Solidity 基础测试。当前可承接单页 Web3 新手文档可用性检查，以及小范围、边界明确的中文 Web3 项目研究简报；其他能力作为学习作品展示。

## 联系方式

- GitHub：[wucaihualushui](https://github.com/wucaihualushui)
- Email：[lluoao76@gmail.com](mailto:lluoao76@gmail.com)

## 当前主服务

### Web3 新手文档可用性检查

- 固定范围：1 个无需登录的官方公开页面，正文不超过约 5,000 个英文单词。
- 交付物：10 项新手摩擦、1 个关键章节英文建议改写、中文对照与术语表、5 个 FAQ。
- 价格：US$50。
- 时间：范围与资料确认后 48 小时。
- 修改：1 次。
- 不包含：登录、连接钱包、签名、交易、真实资产操作、主网部署和独立安全审计。
- 正式样品：[Foundry Getting Started 新手文档可用性检查](research/foundry-getting-started-beginner-doc-audit.md)

### 中文 Web3 项目研究简报

- 交付物：一份区分项目自述、可验证事实和个人判断的 Markdown 简报。
- 默认范围：1 个项目、最多 5 个核心问题、只使用公开来源。
- 交付期限：确认资料齐全后 3 个工作日。
- 修改次数：1 次事实或结构修订。
- 不包含：投资建议、币价预测、代币推广、法律意见和虚构背书。
- 完整说明：[SERVICE.md](SERVICE.md)

## 项目研究简报

| 作品 | 完成内容 | 证据 |
|---|---|---|
| OpenZeppelin Contracts 研究简报 | 区分项目自述、可验证事实、个人判断和收入证据边界 | [查看简报](research/openzeppelin-contracts-brief.md) |
| Uniswap 研究简报 | 核对用户、费用来源、协议费条件和中心化托管风险边界 | [查看简报](research/uniswap-brief.md) |

## 开源项目贡献评估

| 项目 | 完成内容 | 证据 |
|---|---|---|
| OpenZeppelin Contracts | 核对 README、贡献规范、Issue、相关 PR 和任务占用情况 | [查看评估](research/openzeppelin-contracts-open-source-review.md) |
| forge-std | 核对生成文件、真实源文件位置、复现边界和上游验证要求 | [查看评估](research/forge-std-open-source-review.md) |
| Scaffold-ETH 2 | 核对 Issue、Assignee 和同方向 PR，判断任务是否适合认领 | [查看评估](research/scaffold-eth-2-open-source-review.md) |

## 开源贡献

### Foundry Book `expectCallMinGas` 文档

- Pull Request：[foundry-rs/book #2038](https://github.com/foundry-rs/book/pull/2038)
- 状态：已合并。
- 完成内容：把两个 `expectCallMinGas` 签名、参数、说明和最低 Gas 示例整合进现有 `expectCall` 文档，并更新覆盖记录。
- 证据边界：这能证明一次真实的开源文档贡献，不能证明独立安全审计能力。

## Solidity 与 Foundry 学习作品

### SimpleVault 与 MilestoneEscrow

- 内容：两个 Solidity 教学合约、权限和失败路径测试、Fuzz 测试及本地部署脚本。
- 测试证据：`SimpleVault` 有 12 个测试，`MilestoneEscrow` 有 13 个测试，两份教学合约合计 25 个测试。
- 完整套件：加上 `ExpectCallMinGasPractice` 的 1 个独立练习测试，完整输出为 26 个测试通过、0 个失败。
- 代码和测试：[查看精选合约项目](contracts/README.md)
- 本地部署证据：[Anvil 本地部署证据](evidence/local-deployment-evidence.md)
- 状态：学习作品，未经独立安全审计，不能用于真实用户资产或真实商业托管。

## 小白学习内容

- [一笔 0.001 Sepolia ETH 转账，到底发生了什么](articles/transaction-explainer.md)
- [里程碑托管合约的资金状态怎么变化](articles/escrow-state-machine.md)

## 服务边界

- 可以提供：单页 Web3 新手文档可用性检查、小范围中文 Web3 项目研究简报。
- 辅助能力证据：公开资料核对、中文解释、开源文档协作和基础 Foundry 测试。
- 暂不提供：独立安全审计、主网资金托管、代币发行、投资建议、币价预测和收益承诺。
- 不接触客户私钥、助记词或真实资产；不接受要求先充值、购买 Token 或连接主资产钱包的任务。

## 许可证

本发布包采用 [MIT License](LICENSE)。许可证允许他人按条款使用、复制和修改这些文件，同时明确不提供担保。
