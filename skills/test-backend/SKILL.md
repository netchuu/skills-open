---
name: test-backend
description: Tests a backend API feature with the test suite and curl against the running local server or containers. Use after a backend change, or when asked to test an endpoint, flow or API feature.
argument-hint: "[feature to test, e.g. \"auth\", \"orders CRUD\", \"all\"]"
---

# Test a backend feature

Feature: $ARGUMENTS (none given: what this conversation changed)

## 1. Learn the project
Read CLAUDE.md, the README and `docker-compose.yml` for how to start the server, the base URL, the health path, how login works, and whether source is mounted into the container. If it isn't mounted, rebuild the service after every code change, or you test old code.

## 2. Run the automated tests
Run the suite the project uses. Fix failures caused by this change before going on, and report the ones that were there already.

## 3. Check the server
`curl -s -o /dev/null -w "%{http_code}\n" "$BASE/health"`. If it's down, start it the way the project says and wait until it answers. Test only a local or staging server. Never production, unless the user asks for exactly that.

## 4. Read the code under test
List the endpoints, required fields, roles allowed, expected status codes and side effects.

## 5. Test with curl
Shell variables don't last between Bash calls, so get the token and use it in the same command:

```bash
BASE="http://localhost:8000/api/v1"
TOKEN=$(curl -s -X POST "$BASE/auth/login" -H "Content-Type: application/json" \
  -d "{\"email\":\"$TEST_EMAIL\",\"password\":\"$TEST_PASSWORD\"}" | jq -r .access_token) && \
curl -s -w "\n%{http_code}\n" "$BASE/items/" -H "Authorization: Bearer $TOKEN"
```

Take credentials from the project's `.env` or seed data through environment variables. Never write them into this skill, a commit or the report.

Cover for each endpoint:
- the normal case, and the saved result read back;
- no token, an expired token, the wrong role, another user's record;
- missing, wrong-type and over-limit fields, an unknown ID, a duplicate;
- pagination, filters and sorting; a deleted record no longer listed.

## 6. Verify and clean up
Check side effects with read-only database queries. On a 5xx read the server log (`docker compose logs --tail 50 <service>`). Delete the test data you made.

## 7. Report

| Endpoint | Role | Expected | Actual (status and key fields) | Result |
|---|---|---|---|---|

Then list what you did not test.

| Symptom | Usual cause |
|---|---|
| Connection refused | Server not running, or wrong port |
| 401 | Token missing, expired or signed with another secret |
| 403 | Role or ownership check |
| 404 on a record that exists | Soft-deleted, or belongs to another user |
| 422 | Body doesn't match the schema, or a fixed path is registered after a `/{id}` route |
| Change has no effect | Container not rebuilt |
