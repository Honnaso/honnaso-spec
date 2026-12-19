# honnaso-spec

그러니까 솔로죠~ 명세 저장소입니다. 명세 원본은 노션이고, 이 저장소는 노션의 스냅샷과 이슈 동기화 도구를 둡니다.

## PM 사용법
1. 처음 한 번: `gh auth login`, `bash scripts/setup-labels.sh`
2. 이 폴더에서 Claude Code 실행 (`claude`), Notion MCP 연결 확인
3. 노션 v0 명세가 정리되면 `/spec-sync v0` → 계획표 확인 → 승인
4. 이후 노션을 고칠 때마다 `/spec-sync v1`, `/spec-sync v2` …
5. 커밋은 Claude Code가 하고, `git push`는 직접 실행

이슈 생성·수정(`gh issue create/edit/comment/close`)은 실행할 때마다 권한 확인 창이 뜹니다. 계획표를 승인한 뒤 허용하면 됩니다.
