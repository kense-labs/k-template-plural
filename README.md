# k-template-plural

K0372 · 复数规则 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

CLDR 复数规则分类选择器，支持 en/fr/zh/ru 语言复数规则 (zero/one/few/many/other)，拒绝负数计数与不支持语言码。

## 架构与安装

根门面 [`template_plural.k`](template_plural.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import template_plural;`：

```sh
k add kense-labs/k-template-plural --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](template_plural.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖 en/fr/zh/ru 及未知语言、负数与 0..25 边界整数共 32 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
