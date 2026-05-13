# Gemma-4 Models

这是一个GGUF格式的Gemma-4大语言模型仓库。

## 快速开始

### 下载模型

访问 [Releases](https://github.com/yigecom/gemma-4/releases) 页面下载最新的模型文件。

## 上传模型到Releases

### 必要条件

1. 安装 [GitHub CLI](https://cli.github.com/)
2. 本地登录GitHub：
   ```bash
   gh auth login
   ```

### 方式一：使用 PowerShell（推荐）

**仅限Windows 10+**

1. 打开 PowerShell
2. 运行以下命令允许脚本执行：
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```
3. 切换到项目目录，运行脚本：
   ```powershell
   .\upload_to_release.ps1
   ```

或者指定自定义参数：
```powershell
.\upload_to_release.ps1 -FilePath "D:\Gemma4\gemma-4-31b-jang-crack-Q4_K_M.gguf" -ReleaseTag "v1.0"
```

### 方式二：使用 CMD 批处理

1. 打开命令提示符（CMD）
2. 切换到项目目录，运行：
   ```cmd
   upload_to_release.bat
   ```

### 方式三：直接使用 GitHub CLI（手动）

```bash
# 创建发布版本
gh release create v1.0 --title "Gemma-4 31B Model" --notes "GGUF Q4_K_M" --draft

# 上传文件
gh release upload v1.0 "D:\Gemma4\gemma-4-31b-jang-crack-Q4_K_M.gguf" --clobber
```

然后访问 https://github.com/yigecom/gemma-4/releases 发布Release。

## 文件说明

- `upload_to_release.ps1` - PowerShell上传脚本（推荐）
- `upload_to_release.bat` - CMD批处理脚本

## 许可证

待确定
