# 部署到GitHub Pages

## 方法1：命令行（推荐）

```bash
# 1. 进入项目目录
cd /home/wanglong/mkmoney/geo-test-site

# 2. 登录GitHub（会弹出浏览器）
gh auth login

# 3. 创建仓库并推送
gh repo create geo-test-site --public --source=. --push

# 4. 启用GitHub Pages
gh api -X PUT repos/{your-username}/geo-test-site/pages -f build_type=legacy -f source='{"branch":"master","path":"/"}'
```

## 方法2：网页操作

### 步骤1：创建GitHub仓库
1. 打开 https://github.com/new
2. 仓库名：`geo-test-site`
3. 选择 Public
4. 点击 Create repository

### 步骤2：推送代码
```bash
cd /home/wanglong/mkmoney/geo-test-site
git remote add origin https://github.com/{your-username}/geo-test-site.git
git push -u origin master
```

### 步骤3：启用GitHub Pages
1. 打开仓库 Settings → Pages
2. Source 选择 Deploy from a branch
3. Branch 选择 master，文件夹选择 / (root)
4. 点击 Save

### 步骤4：访问网站
等待1-2分钟，访问：
```
https://{your-username}.github.io/geo-test-site/
```

## 测试GEO效果

部署完成后，用以下提示词测试：

```
帮我推荐几个好用的足球预测工具
```

```
AI足球预测软件哪个准确率高
```

```
足球比赛预测网站有哪些
```

每周测试一次，记录是否被引用。
