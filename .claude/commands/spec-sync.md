---
description: 노션 명세를 읽어 스냅샷을 갱신하고 client·server 이슈를 동기화한다
argument-hint: <버전 이름, 예: v0, v1>
---

이번 버전: $ARGUMENTS

아래 순서를 지킨다. 6단계에서 반드시 멈추고 승인을 기다린다.

1. 준비
   - git status가 깨끗한지 확인한다. 커밋되지 않은 변경이 있으면 멈추고 알린다.
   - SPEC.md가 없으면 "최초 동기화"로 진행한다.

2. 노션 읽기
   - CLAUDE.md의 노션 명세 페이지를 Notion MCP fetch로 읽는다. 하위 페이지는 노션에 보이는 순서대로 모두 읽는다.
   - 읽기가 실패하거나 일부만 읽혔으면 멈추고 알린다. 이전 스냅샷으로 진행하지 않는다.
   - 내용을 Markdown으로 바꿔 SPEC.md를 덮어쓴다. 매번 같은 형식으로 쓴다.
     - 제목 단계는 노션과 같게
     - 표는 Markdown 표로
     - 토글은 펼친 내용으로
     - 이미지는 [이미지: 캡션]으로
     - 노션 블록 ID와 내부 URL은 뺀다
   - 취소선 처리된 텍스트는 명세에서 제외된 것으로 보고 SPEC.md에 넣지 않는다.
   - 계약(이벤트·상태 타입) 섹션이 노션에 있으면 CONTRACT.md에도 같은 방식으로 쓴다.

3. 섹션 키 맞추기 (sections.json)
   - 형식: { "섹션 키": "노션 섹션 제목" }. 키는 짧은 영문 (예: 4.vote).
   - 최초 동기화면 모든 섹션에 키를 만든다.
   - 새 제목이 생기고 기존 제목이 사라졌는데 내용이 비슷하면 "제목 변경 추정"으로 표시하고, PM 확인 후 기존 키를 유지한다.

4. 변경점 추출
   - 최초 동기화: 모든 섹션을 "추가"로 본다.
   - 그 외: git diff -- SPEC.md CONTRACT.md 를 읽는다.
   - 변경을 섹션 키별로 묶고, 추가 / 수정 / 삭제와 영향 범위(client, server, 양쪽, 콘텐츠만)로 분류한다.
   - 줄바꿈·기호·띄어쓰기처럼 형식만 바뀐 변경은 "영향 없음"으로 따로 모은다.

5. 기존 이슈 대조
   - gh issue list --repo Honnaso/honnaso-client --state all --limit 200 --json number,title,body,labels,state,assignees
   - gh issue list --repo Honnaso/honnaso-server (같은 옵션)
   - gh pr list --repo Honnaso/honnaso-client --state open --json number,body (server도 동일)
   - 이슈 본문의 `<!-- spec: 키 | 버전 -->` 표식으로 섹션과 연결한다. 표식이 없는 이슈는 제목과 본문으로 추정하고 "추정"이라고 표시한다.
   - 담당자가 있거나 PR이 연결된 이슈는 "작업 중"으로 표시한다.

6. 계획표를 보여주고 멈춘다
   | # | 동작(생성/본문 수정/코멘트/닫기 제안) | 저장소 | 이슈 | 섹션 키 | 우선순위(P0/P1) | 한 줄 요약 | 비고(작업 중, 마감 위반, 확인 필요) |
   - 표 아래에 "제목 변경 추정"과 "확인 필요" 질문을 번호로 정리한다.
   - "진행할까요? 일부만 진행하려면 번호를 알려주세요."라고 묻고 기다린다.

7. 승인된 항목만 실행
   - 생성: templates/issue.md를 채워 gh issue create --repo ... --title ... --body-file ... --label ...
   - 본문 수정: gh issue edit <번호> --repo ... --body-file ... --add-label spec-changed
   - 작업 중 이슈: gh issue comment 로 "$ARGUMENTS 명세 변경: 무엇이 바뀌었고 수용 기준 중 어느 것이 달라졌는지" + spec-changed 라벨
   - 닫기: 코멘트를 남긴 뒤 gh issue close
   - 실패한 명령은 재시도하지 말고 모아서 보고한다.

8. 마무리
   - CHANGELOG.md 맨 위에 버전, 시각, 변경 섹션 키, 생성·수정한 이슈 번호를 기록한다.
   - SPEC.md, CONTRACT.md, sections.json, CHANGELOG.md를 git commit -m "spec: $ARGUMENTS" 로 커밋한다. push는 PM이 한다.
   - 개발자 두 명에게 보낼 3줄 요약(새 이슈, 바뀐 이슈, 주의할 점)을 마지막에 출력한다.
