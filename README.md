# ChatGPT Session Bridge · 会话转移桥

把 ChatGPT 的登录 **Session Token** 封装成浏览器可直接注入的 cookies，让你在另一个浏览器 / 设备上一键恢复登录状态。

> **纯前端运行**：Session 的解析、分块、注入代码生成全部在你本机浏览器里完成，**零数据上传服务器**。后端只负责把这一个静态页面发给你。

🔗 在线使用：**https://pinpinfun.live/gptbridge/**

---

## 它做什么

ChatGPT 的登录态保存在一个名为 `__Secure-next-auth.session-token` 的 cookie 里（NextAuth）。本工具：

1. 读取你粘贴的 Session JSON，递归找出其中的 `sessionToken` 字段；
2. 按 3933 字符把超长 token 切片成 `.0`、`.1` … 多个 cookie；
3. 生成一段基于 **CookieStore API** 的注入代码，以及一个等效的 **书签（bookmarklet）**。

在目标浏览器执行后，会写入 cookie 并跳转到 `chatgpt.com`，即可恢复登录。

---

## 使用方法

### 1. 拿到 Session Token
在已登录 ChatGPT 的浏览器里访问
`https://chatgpt.com/api/auth/session`
复制返回的整段 JSON（包含 `sessionToken` 字段）。

### 2. 生成注入代码
打开工具页面 → 把 JSON 粘进输入框 → 点「生成」。页面会给出两样东西：注入代码 + 一个可拖拽的书签。

### 3. 在目标浏览器注入（二选一）

**方式 A · 书签（推荐，省事）**
把页面上的「注入 ChatGPT 会话」按钮**拖到书签栏** → 打开 `chatgpt.com` → 点一下这个书签即可。无需打开控制台。

**方式 B · 控制台**
打开 `chatgpt.com` → F12 打开 DevTools 控制台 → 粘贴注入代码 → 回车。
> 首次粘贴时 Chrome 会弹防自我攻击提示，需**手动输入** `允许粘贴` 并回车一次，之后再粘贴代码即可。书签方式不会有这个拦截。

---

## 注意事项

- **仅支持 Chromium 内核**（Chrome / Edge），因为注入用的是 `cookieStore.set` API。
- 注入的 cookie 默认有效期约 **1 小时**，过期需重新注入。
- Session Token 等同于登录凭据，**请勿泄露给他人**，只在自己信任的设备上使用。
- 本工具仅用于在自己的设备间转移**自己**的登录态，请勿用于未授权用途。

---

## 本地运行

```bash
pip install -r requirements.txt
python manage.py runserver
# 打开 http://127.0.0.1:8000/
```

### 部署到子路径（如 `/gptbridge`）

通过环境变量配置，无需改代码：

| 变量 | 说明 |
| --- | --- |
| `DJANGO_DEBUG` | `0` 关闭调试 |
| `DJANGO_SECRET_KEY` | 生产环境密钥 |
| `DJANGO_ALLOWED_HOSTS` | 逗号分隔的 host |
| `DJANGO_SCRIPT_NAME` | 子路径，如 `/gptbridge`（用于 URL 生成） |
| `DJANGO_CSRF_TRUSTED_ORIGINS` | 逗号分隔的可信来源 |

线上用 gunicorn（unix socket）+ systemd + nginx 反代到子路径。

---

## 技术栈

- 后端：Django 4.2（仅渲染单页，无数据库、无会话存储）
- 前端：原生 JS（`JSON.parse` + 递归取 token + cookie 分块 + `cookieStore.set` 注入）
- 风格：极简白色单页

## 作者

[GitHub @walter1297](https://github.com/walter1297/)
