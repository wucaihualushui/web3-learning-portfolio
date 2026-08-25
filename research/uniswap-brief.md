# Uniswap 项目研究简报

- 研究日期：2026-08-08
- 官方网站：https://uniswap.org/
- 官方文档：https://developers.uniswap.org/docs/get-started/concepts/how-uniswap-works
- 官方代码仓库：https://github.com/Uniswap/v3-core/tree/v1.0.0
- 官方部署信息：https://developers.uniswap.org/docs/protocols/v3/deployments/v3-ethereum-deployments
- 当前状态：已由学习者确认表达准确性

## 一句话解释

Uniswap 是一套帮助交易者通过去中心化交易协议资金池和智能合约完成Token 兑换的链上协议

## 项目方自述

| 自述内容 | 官方来源 | 访问日期 |
|---|---|---|
| Uniswap 将自己描述为建立在 Ethereum 上的去中心化交易协议，由一组智能合约组成，允许用户交换 Token、提供流动性或直接在链上创建市场 | https://developers.uniswap.org/docs/get-started/concepts/how-uniswap-works | 2026-08-08 |
| 官方文档把交易者、流动性提供者和开发者列为 3 类主要参与者 | https://developers.uniswap.org/docs/get-started/concepts/ecosystem-participants | 2026-08-08 |
| 官方文档称交换费累积给提供有效流动性的 LP，启用协议费的池会把其中一部分交给协议 | https://developers.uniswap.org/docs/get-started/concepts/fees | 2026-08-08 |
| 官方文档把协议描述为开源、不可升级，并以去中心化、抗审查和自托管为设计目标 | https://developers.uniswap.org/docs/get-started/concepts/how-uniswap-works | 2026-08-08 |

## 可验证事实

| 事实 | 验证方法 | 原始证据 | 访问日期 |
|---|---|---|---|
| Uniswap 官方部署页把 Ethereum 主网地址 `0x1F98431c8aD98523631AE4a59f267346ea31F984` 列为 `UniswapV3Factory` | 查看官方 Ethereum 部署表 | https://developers.uniswap.org/docs/protocols/v3/deployments/v3-ethereum-deployments | 2026-08-08 |
| 官方部署页将该部署对应到 `@uniswap/v3-core@1.0.0` | 查看部署页列出的 npm 包版本 | https://developers.uniswap.org/docs/protocols/v3/deployments/v3-ethereum-deployments | 2026-08-08 |
| `v1.0.0` 固定版本源码包含创建资金池的 `createPool` 和查询资金池的 `getPool` | 查看官方固定版本源码 | https://github.com/Uniswap/v3-core/blob/v1.0.0/contracts/UniswapV3Factory.sol | 2026-08-08 |
| Blockscout 将该 Ethereum 地址记录为已验证的 `UniswapV3Factory` 合约，源文件为 `contracts/UniswapV3Factory.sol` | 查看区块浏览器的合约记录和验证信息 | https://eth.blockscout.com/address/0x1F98431c8aD98523631AE4a59f267346ea31F984?tab=contract | 2026-08-08 |

## 我的判断

对比传统的中心化交易所可能出现交易所暴雷的风险会减小；这里指中心化交易所托管资产带来的风险，智能合约、Token、价格波动和操作风险仍然存在。

## 用户、收入和风险

- 核心用户：交易者、LP 和开发者
- 用户为什么使用：通过资金池交换 Token、提供流动性，或把协议合约接入钱包和链上应用
- 费用来源及证据边界：
  - 已确认：交换费主要归 LP；启用协议费的池会分出一部分给协议
  - 不能确认：不能确认 Uniswap Labs 的实际总收入、利润和各项业务占比。
- 智能合约承担什么作用：Factory 合约创建并登记资金池；资金池合约按照公开规则执行兑换和记录流动性状态
- 管理员或升级权限：官方说明核心协议合约不可升级；治理可以在预先设定的范围内启用协议费机制
- 用户承担的主要风险：中心化交易所托管资产带来的风险可能下降，智能合约、Token、价格波动和操作风险仍然存在

## 当前无法验证的内容

- Uniswap Labs 的实际总收入、利润、其他收入来源和各项业务占比。
- 未来界面费、协议费比例和启用范围是否保持不变。
- 使用某个具体资金池、Token 或第三方界面是否安全。
- 中心化交易所托管风险下降的具体程度。

## 原始来源

1. https://developers.uniswap.org/docs/get-started/concepts/how-uniswap-works
2. https://developers.uniswap.org/docs/get-started/concepts/ecosystem-participants
3. https://developers.uniswap.org/docs/get-started/concepts/fees
4. https://developers.uniswap.org/docs/protocols/v3/deployments/v3-ethereum-deployments
5. https://github.com/Uniswap/v3-core/blob/v1.0.0/contracts/UniswapV3Factory.sol
6. https://eth.blockscout.com/address/0x1F98431c8aD98523631AE4a59f267346ea31F984?tab=contract
