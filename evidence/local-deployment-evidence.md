# 教学合约本地部署证据

## 证据范围

- 部署日期：2026-08-12。
- 网络：Anvil 本地临时链。
- Chain ID：`31337`。
- 部署命令：`powershell -NoProfile -ExecutionPolicy Bypass -File tools/setup/run-local-demo.ps1`。
- 部署结果：成功创建 `SimpleVault` 和 `MilestoneEscrow`。

## 公开部署结果

| 合约 | 本地合约地址 | 创建交易哈希 | 区块 | 状态 |
|---|---|---|---:|---|
| `SimpleVault` | `0x5FbDB2315678afecb367f032d93F642f64180aa3` | `0xc648f9d1bcc168217b2610802783cdbbd3430c215a68e68a8100a8cf4b573335` | `1` | `0x1`，成功 |
| `MilestoneEscrow` | `0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512` | `0xdb8526f7ece91bc0c31143c23eced5c3a0b4bc55334fab4616a8fb960669e0a6` | `2` | `0x1`，成功 |

## 测试证据

- Solidity 编译：成功，Solidity `0.8.24`。
- 合约测试：25 个通过、0 个失败、0 个跳过。
- `MilestoneEscrow`：13 个测试通过。
- `SimpleVault`：12 个测试通过，其中 2 条 Fuzz 测试各运行 256 组输入。

## 证据来源与边界

- 地址、交易哈希、区块和状态来自 Foundry 生成的本地广播记录。
- 原始 `broadcast/` 和 `cache/` 目录已被 Git 忽略；本文件只保存公开、脱敏的结果。
- 脚本使用 Anvil 自带的公开测试账户，没有连接 OKX Wallet，也没有读取真实助记词或私钥。
- Anvil 已在脚本结束后关闭，这些地址当前不对应正在运行的公开网络合约。
- 本地部署成功只能证明部署脚本在该练习环境中执行成功，不能证明合约已经审计或适合真实资产。
