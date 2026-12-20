# k-cli-man

K0817 · 手册页生成 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

UNIX roff 手册页生成器，校验命令名、手册章节号（1..9）与摘要，输出包含 .TH / .SH NAME / .SH SYNOPSIS 的规范文档。

## 架构与安装

根门面 [`cli_man.k`](cli_man.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cli_man;`：

```sh
k add kense-labs/k-cli-man --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](cli_man.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：章节号 0..10、命令名合法性与摘要非空组合共 36 组生成验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
