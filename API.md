# 复数规则接口草案

建议导入名为 `template_plural`。以下为讨论用伪签名，未承诺 K ABI。

```text
select_plural(locale, n, out) -> i64
select_plural_code(locale, n) -> i64
is_supported_locale(locale) -> bool
category_name(code) -> const u8[:]
choose_form(locale, n, one, few, many, other, out) -> i64
plural_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 模板源与变量表，首个夹具使用「为复数规则构造最小有效模板源与变量表，调用 select_plural。对照组覆盖空变量、嵌套列表和带引号数据」 |
| 成功 | 返回渲染结果及诊断，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。递归超过预算时停止 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
