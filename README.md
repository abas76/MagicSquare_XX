# MagicSquare_XX

4×4 부분 마방진(빈칸 2개, 1~16, 합 34) 학습 프로젝트 — Mom Test 기반 문제 정의.

## 폴더

| 폴더 | 내용 |
|------|------|
| `Report/` | Mom Test 인터뷰·세션 3 워크북·통합 보고서 |
| `Prompt/` | 인터뷰·합성·워크북 작성용 프롬프트 |

## 핵심 결론

**진짜 문제:** 행·열·대각선 판정 기준이 없어 검증에 시간을 잃는다.

**세션 3 주제:** 부분 마방진 판정 시 행·열·대각선 검증 조건을 빠짐없이 확인한다.

→ 상세: [Report/MagicSquare_1004-full-report.md](Report/MagicSquare_1004-full-report.md)

## GitHub Token 인증

HTTPS + Personal Access Token 방식입니다.

```powershell
# 1) .env.example 을 복사 후 토큰 입력
copy .env.example .env
# .env → GITHUB_TOKEN=ghp_xxxx

# 2) 설정 적용
.\scripts\setup-token-auth.ps1

# 3) 연결 확인
git fetch origin
```

토큰 발급: https://github.com/settings/tokens (`repo` 권한)
