#!/bin/bash
# PreToolUse(Bash) 훅: 되돌릴 수 없는 위험 명령만 막는다.
input=$(cat)
cmd=$(printf '%s' "$input" | tr '\n' ' ')

block() { echo "막음: $1" >&2; exit 2; }

# 루트·홈 전체 삭제
if printf '%s' "$cmd" | grep -Eq 'rm[[:space:]]+(-[a-zA-Z]*[rR][a-zA-Z]*[fF]?|-[a-zA-Z]*[fF][a-zA-Z]*[rR])[a-zA-Z]*[[:space:]]+(/|~|\$HOME|/\*|~/\*)([[:space:]"]|$)'; then
  block "루트나 홈 폴더 전체를 지우는 명령"
fi
# main/master 강제 푸시
if printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+push[^"]*(--force|-f[[:space:]]|--force-with-lease)[^"]*(main|master)'; then
  block "main/master 브랜치 강제 푸시"
fi
exit 0
