# Solidity 与 Foundry 教学项目

本目录收录 `SimpleVault`、`MilestoneEscrow` 和 `ExpectCallMinGasPractice` 的精选源代码、测试及部署脚本。

## 测试证据

- `SimpleVault`：12 个测试；
- `MilestoneEscrow`：13 个测试；
- 两份教学合约合计：25 个测试；
- `ExpectCallMinGasPractice`：1 个独立练习测试；
- 原学习仓库完整复跑：26 个通过、0 个失败。

精选文件与通过测试的原学习仓库文件保持一致。本地发布包没有复制 `lib/` 依赖目录，因此发布包本身尚未单独重新编译。

## 固定版本

- Solidity：`0.8.24`；
- OpenZeppelin Contracts：`v5.4.0`；
- forge-std：`v1.9.7`；
- Fuzz：每条 Fuzz 测试运行 256 组输入。

## 目录

- [`src/SimpleVault.sol`](src/SimpleVault.sol)
- [`src/MilestoneEscrow.sol`](src/MilestoneEscrow.sol)
- [`test/SimpleVault.t.sol`](test/SimpleVault.t.sol)
- [`test/MilestoneEscrow.t.sol`](test/MilestoneEscrow.t.sol)
- [`test/ExpectCallMinGasPractice.t.sol`](test/ExpectCallMinGasPractice.t.sol)
- [`script/DeployLearningContracts.s.sol`](script/DeployLearningContracts.s.sol)

## 安全边界

- 两个合约均为未经独立安全审计的教学作品；
- 只能用于本地链或测试网学习；
- 不得用于主网真实资产、客户资金、商业托管或收益产品；
- 测试通过不代表合约绝对安全。
