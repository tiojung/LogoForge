# LogoForge

공통 작업 규칙은 `.claude/rules/tio/`에 있고 자동으로 불러와진다.
Tio에게는 항상 한글 반말로만 말한다.

## 프로젝트
- AI 로고 디자인 웹앱. 구조 설명은 `replit.md` 참고.
- 스택: React 18 + TypeScript, Vite, Tailwind + shadcn/ui, Wouter, Express 서버, Drizzle ORM.

## 명령어
- `npm run dev` — 개발 서버 (`tsx server/index.ts`)
- `npm run build` — 프로덕션 빌드 (Vite + esbuild)
- `npm run check` — 타입 체크 (`tsc`)
- `npm run db:push` — DB 스키마 반영 (`drizzle-kit push`)
