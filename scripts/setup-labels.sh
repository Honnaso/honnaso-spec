#!/usr/bin/env bash
# client·server 저장소에 공통 라벨을 만든다. 한 번만 실행하면 된다.
# 사용: bash scripts/setup-labels.sh   (gh auth login 필요)
set -u

for repo in Honnaso/honnaso-client Honnaso/honnaso-server; do
  gh label create fe           --repo "$repo" --color 1D76DB --description "프론트엔드"            --force
  gh label create be           --repo "$repo" --color 0E8A16 --description "백엔드"                --force
  gh label create P0           --repo "$repo" --color B60205 --description "제출 필수"             --force
  gh label create P1           --repo "$repo" --color FBCA04 --description "가능하면"              --force
  gh label create contract     --repo "$repo" --color 5319E7 --description "계약 변경, 양쪽 동시 반영" --force
  gh label create spec-changed --repo "$repo" --color D93F0B --description "명세 변경, 착수 전 코멘트 확인" --force
  gh label create blocked      --repo "$repo" --color 000000 --description "다른 이슈나 결정 대기"  --force
  gh label create spec-removed --repo "$repo" --color CCCCCC --description "명세에서 제외됨, 닫기 전 확인" --force
done
