FROM teddysun/xray:latest
ENV PORT=8080
CMD ["sh","-c","cat > /tmp/c.json <<JSON\n{\"log\":{\"loglevel\":\"warning\"},\"inbounds\":[{\"port\":$PORT,\"protocol\":\"vless\",\"settings\":{\"clients\":[{\"id\":\"$UUID\"}],\"decryption\":\"none\"},\"streamSettings\":{\"network\":\"ws\",\"wsSettings\":{\"path\":\"$WS_PATH\"}}}],\"outbounds\":[{\"protocol\":\"freedom\"}]}\nJSON\nexec xray run -config /tmp/c.json"]
