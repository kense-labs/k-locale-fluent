# 本地化资源解析接口草案

建议导入名为 `locale_fluent`。以下为讨论用伪签名，未承诺 K ABI。

```text
format_pattern(input, options) -> Result
fluent_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 区域标记与语义内容，首个夹具使用「为本地化资源解析构造最小有效区域标记与语义内容，调用 format_pattern。对照组覆盖切换两种区域与从右到左语言」 |
| 成功 | 返回本地化结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺失资源时给出确定的回退链 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
