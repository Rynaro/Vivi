#!/usr/bin/env bats
# The installed receiver is a prompt. Exercise its shipped constraints and templates.

setup() {
  cd "$BATS_TEST_DIRNAME/.."
}

@test "each sender profile accepts the previous and current IDs only" {
  jq -e '[.. | objects | .eidolon? | select(.) | .enum] == [["locke","atlas"]]' schemas/scout-report-profile.v2.json
  jq -e '[.. | objects | .eidolon? | select(.) | .const] == ["atlas"]' schemas/scout-report-profile.v1.json
  jq -e '[.. | objects | .eidolon? | select(.) | .enum] == [["nashu","vigil"]]' schemas/root-cause-report-profile.v2.json
  jq -e '[.. | objects | .eidolon? | select(.) | .const] == ["vigil"]' schemas/root-cause-report-profile.v1.json
  jq -e '[.. | objects | .eidolon? | select(.) | .enum] == [["ignis","forge"]]' schemas/reasoning-report-profile.v2.json
  jq -e '[.. | objects | .eidolon? | select(.) | .const] == ["forge"]' schemas/reasoning-report-profile.v1.json
}

@test "Vivi hands completion, deliberation and failure to the same three roles" {
  jq -e '.to.eidolon == "orran" and .performative == "PROPOSE"' templates/vivi-completion-report.envelope.json
  jq -e '.to.eidolon == "ignis" and .performative == "REQUEST"' templates/reasoning-request.envelope.json
  jq -e '.to.eidolon == "nashu" and .performative == "ESCALATE"' templates/repair-failed-report.envelope.json
}
