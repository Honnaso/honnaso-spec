# honnaso-spec

그러니까 솔로죠~ 명세 저장소입니다. 명세 원본은 노션이고, 이 저장소는 노션의 스냅샷과 이슈 동기화 도구를 둡니다.

## PM 사용법
1. 처음 한 번: `gh auth login`, `bash scripts/setup-labels.sh`
2. 이 폴더에서 Claude Code 실행 (`claude`), Notion MCP 연결 확인
3. 노션을 고칠 때마다 `/spec-sync v1`, `/spec-sync v2` … → 묻지 않고 이슈 반영, 자동 결정, push까지 진행
4. 끝나면 나오는 "PM 검토용 보고"와 `DECISIONS.md`만 확인
5. 마음에 안 드는 결정은 `/decide "D-03 ○○로 변경"`, 괜찮으면 그대로 두거나 `/decide "D-03 확정"`
6. 먼저 계획을 보고 싶으면 `/spec-sync v1 --review`

Claude Code는 이슈를 닫지 않습니다. 명세에서 빠진 이슈에는 `spec-removed` 라벨만 붙입니다.
