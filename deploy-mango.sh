#!/bin/bash

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  🥭 芒果域名部署"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "选择部署方式："
echo "  1) mangguo.surge.sh"
echo "  2) wangqi-mangguo.surge.sh"  
echo "  3) mango-portfolio.vercel.app"
echo ""

read -p "请输入选项 (1-3，默认 1): " option
option=${option:-1}

case $option in
    1) DOMAIN="mangguo.surge.sh" ;;
    2) DOMAIN="wangqi-mangguo.surge.sh" ;;
    3) DOMAIN="mango-portfolio.vercel.app" ;;
    *) DOMAIN="mangguo.surge.sh" ;;
esac

echo ""
echo "部署到: $DOMAIN"
echo ""

if [[ "$DOMAIN" == *.surge.sh ]]; then
    echo "请输入邮箱（用于 Surge 账号）："
    read email
    
    if [ -z "$email" ]; then
        echo "❌ 邮箱不能为空"
        exit 1
    fi
    
    export SURGE_LOGIN="$email"
    npx surge ./ "$DOMAIN" 2>&1
    
elif [[ "$DOMAIN" == *.vercel.app ]]; then
    echo "Vercel 部署中..."
    cd /Users/netroace/Documents/Codex/2026-05-19/new-chat-3
    npx vercel --prod --name mango-portfolio 2>&1
fi
