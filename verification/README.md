# 有限域契约验证

- 实现提交 `3f5015bc3d843ca2d033baf8e848ee34e310660c`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为解析有符号整数时长，可组合 d、h、m、s、ms、us、ns。上限为有符号 64 位正纳秒。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 32 个，为假的有 32 个。
- 输入边界为0..31 秒的合法串与尾随未知单位的串。
- 契约文件 SHA-256 为 `adcfd98eb32f495c315cfc3540d19af81d96d3b92b4ecddbb10e68ab677a9607`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        else { let c = s[i]; i += 1; if c == 's' { scale = 1000000000; } else if c == 'm' { scale = 60000000000; } else if c == 'h' { scale = 3600000000000; } else if c == 'd' { scale = 86400000000000; } else { return 0, false; } }` 改为 `        else { let c = s[i]; i += 1; if c == 's' { scale = 1000000; } else if c == 'm' { scale = 60000000000; } else if c == 'h' { scale = 3600000000000; } else if c == 'd' { scale = 86400000000000; } else { return 0, false; } }` 后，第 2 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
