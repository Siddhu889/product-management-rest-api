#!/usr/bin/env bash
set +x
set -eu
cd "$(dirname "$0")"
read -rp 'Local JDBC URL ending in /product_portfolio_demo: ' DB_URL </dev/tty
case "$DB_URL" in
  jdbc:mysql://localhost:3306/product_portfolio_demo|jdbc:mysql://127.0.0.1:3306/product_portfolio_demo) ;;
  *) echo "Use the local demo database on port 3306."; exit 1 ;;
esac
read -rp 'Local MySQL username: ' DB_USER </dev/tty
IFS= read -rsp 'Local MySQL password: ' DB_PASSWORD </dev/tty
echo
[[ -n "$DB_USER" && -n "$DB_PASSWORD" ]] || exit 1
export DB_USER DB_PASSWORD DB_URL SERVER_PORT=8081
bash ./mvnw spring-boot:run
