# Encoding Toggle

一键在 **UTF-8** 和 **GB2312** 之间按“打开编码”重新打开当前文件。

## 功能

- 只切换当前活动文件的打开编码
- 不修改保存编码
- 默认快捷键：`Ctrl+Alt+U`

## 使用

打开一个本地文本文件后，按 `Ctrl+Alt+U`。

- 当前是 `GB2312` 时，切到 `UTF-8`
- 其他情况时，切到 `GB2312`

## 安装

### 从 VSIX 安装

1. 下载或生成 `encoding-toggle.vsix`
2. 在 VS Code 中执行 `Extensions: Install from VSIX...`
3. 选择这个文件安装

### 开发调试

在项目目录执行：

```bash
npm install
npm run compile
```

然后按 `F5` 启动扩展开发宿主。
