---
description: 명세의 미정·확인 필요 항목을 자동으로 결정하고 이슈에 반영한다. PM의 변경 지시도 처리한다
argument-hint: (비우면 전체 자동 결정) 또는 "D-03 신청 순으로 변경" 같은 PM 지시
---

입력: $ARGUMENTS

## A. 입력이 비어 있으면: 전체 자동 결정

1. 자료 수집
   - git pull --rebase
   - SPEC.md 전체, 특히 [제안] 표시와 "아직 정해지지 않은 것" 절
   - gh api "repos/Honnaso/honnaso-client/issues?state=open&per_page=100", server도 동일. 본문의 "확인 필요" 섹션과 코멘트
   - DECISIONS.md (없으면 새로 만든다)
   - 머지된 코드 확인이 필요하면 gh api로 client·server 저장소의 파일을 읽는다

2. 결정
   - CLAUDE.md의 "자동 결정 원칙"을 따른다.
   - 이미 DECISIONS.md에 있는 항목은 다시 정하지 않는다. 상태가 "PM 확정"이나 "PM 변경"이면 절대 바꾸지 않는다.
   - 같은 질문이 여러 이슈에 있으면 결정 하나로 묶는다.

3. DECISIONS.md 갱신 (형식 유지)
   | ID | 항목 | 결정 | 근거 | 영향 이슈 | 상태 |
   - 상태: 자동 / PM 필요 / PM 확정 / PM 변경 / 노션 반영됨
   - 표 위에 "PM 검토 요약" 3줄: 새로 정한 수, PM 필요 수, 가장 영향이 큰 결정 1개

4. 이슈 반영
   - 담당자도 PR도 없는 이슈: 본문의 "확인 필요"에서 결정된 항목을 지우고 "## 결정 사항"에 "D-xx: 결정"을 적는다 (gh issue edit --body-file)
   - 작업 중인 이슈: "자동 결정 D-xx: 결정 (근거)" 코멘트 + spec-changed 라벨
   - "PM 필요" 항목은 이슈에 "PM 결정 대기 D-xx" 코멘트 + blocked 라벨. 단, 개발이 멈추지 않게 임시값도 함께 적는다

5. git add DECISIONS.md → git commit -m "decide: 자동 결정 D-xx~D-yy" → git push

6. 보고 (짧게)
   - PM이 꼭 볼 것: "PM 필요" 목록
   - 이번에 정한 결정 목록 (ID, 한 줄)
   - 바꾸려면: /decide "D-03 ○○로 변경" 또는 노션 수정 후 /spec-sync

## B. 입력이 PM 지시이면: 결정 변경·확정

1. git pull --rebase, DECISIONS.md에서 해당 ID를 찾는다.
2. "확정"이면 상태만 "PM 확정"으로 바꾼다.
3. "변경"이면 결정과 근거("PM 지시")를 고치고 상태를 "PM 변경"으로 바꾼다.
4. 영향 이슈 반영: A-4와 같은 방식. 변경이면 모든 영향 이슈에 "결정 변경 D-xx: 이전 → 이후" 코멘트 + spec-changed 라벨. blocked 라벨이 있으면 뗀다.
5. 커밋, push, 한 줄 보고. 노션에도 반영하려면 PM이 노션을 고치면 된다는 점을 덧붙인다.
