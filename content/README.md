# content

서버가 읽는 콘텐츠 데이터입니다. 문구는 코드와 분리되어 있어 여기서만 고치면 됩니다. 명세의 SPEC.md가 원본입니다.

- `topics.json`: 주제 카드 12개 (SPEC 4-8, 문구 그대로)
- `fallback_lines.json`: 산타 대체 멘트 17개 intent (SPEC 5-5, 문구 그대로). `delivery`가 `caption`이면 자막과 효과음으로만 낸다
- `card_starters.json`, `santa_card.json`: TMI 카드 시작 문구와 산타 기본 카드 (SPEC 4-7의 예시 문구)
- `emojis.json`: 리액션 이모지 5개 (DECISIONS D-13)
- `characters.json`, `nicknames.json`: 캐릭터와 랜덤 별명 풀. 명세에 목록이 없어 만든 초안이며 자유롭게 바꿔도 된다 (DECISIONS D-26)
