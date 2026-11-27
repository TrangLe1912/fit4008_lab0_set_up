#!/usr/bin/env bash
# Kiem tra tuy chon; khong thay doi cau hinh.
uname -m
if command -v git >/dev/null 2>&1; then git --version; else echo "Git: not found"; fi
if [ "$#" -ge 1 ]; then nc -vz -G 5 "$1" "${2:-1433}"; fi
