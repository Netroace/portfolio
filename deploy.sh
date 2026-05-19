#!/bin/bash
echo "============================================"
echo "  汪琦简历网站 - 一键部署工具"
echo "============================================"
echo ""
echo "请打开浏览器访问以下链接，生成一个 Token："
echo "https://github.com/settings/tokens/new?scopes=repo,workflow,admin:public_key&description=Portfolio-Deploy"
echo ""
echo "点击页面底部的「Generate token」，然后粘贴到这里："
echo ""

# 读取 Token
read -p "请输入 GitHub Token: " token

# 检查 token 是否为空
if [ -z "$token" ]; then
    echo "❌ Token 不能为空"
    exit 1
fi

echo ""
echo "正在创建 GitHub 仓库..."

# 创建仓库
response=$(curl -s -o /dev/null -w "%{http_code}" \
    -H "Authorization: token $token" \
    -H "Accept: application/vnd.github.v3+json" \
    -d '{"name":"portfolio","description":"汪琦 - 个人简历网站","homepage":"https://wangqi-portfolio.github.io","private":false}' \
    "https://api.github.com/user/repos")

if [ "$response" = "201" ] || [ "$response" = "422" ]; then
    echo "✅ 仓库创建成功（或已存在）"
    
    # 配置 Git 远程仓库
    git remote add origin "https://oauth2:${token}@github.com/$(curl -s -H "Authorization: token $token" https://api.github.com/user | python3 -c "import sys,json; print(json.load(sys.stdin)['login'])" 2>/dev/null)/portfolio.git" 2>/dev/null
    
    # 推送到 GitHub
    echo "正在上传文件到 GitHub..."
    git push -u origin main 2>&1
    
    echo ""
    echo "✅ 上传完成！正在配置 GitHub Pages..."
    
    # 启用 GitHub Pages
    username=$(curl -s -H "Authorization: token $token" https://api.github.com/user | python3 -c "import sys,json; print(json.load(sys.stdin)['login'])")
    
    curl -s -X PUT \
        -H "Authorization: token $token" \
        -H "Accept: application/vnd.github.v3+json" \
        -d '{"source":{"branch":"main","path":"/"}}' \
        "https://api.github.com/repos/${username}/portfolio/pages"
    
    echo ""
    echo "============================================"
    echo "  🎉 部署完成！"
    echo ""
    echo "  你的网站在这里："
    echo "  https://${username}.github.io/portfolio/"
    echo ""
    echo "  （等待 1-2 分钟即可访问）"
    echo "============================================"
else
    echo "❌ 创建失败 (HTTP $response)"
    echo "请检查 Token 是否正确"
fi
