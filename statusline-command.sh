#!/usr/bin/env bash
set -Eeuo pipefail
# Claude Code status line script
# Layout:
#   Line 1: [model] path
#   Line 2: [context bar] pct% | free | lines changed | duration | cost | account

account=$(jq -r '.oauthAccount.emailAddress // empty' "$HOME/.claude.json" 2>/dev/null || true)

jq -r --arg account "$account" '
  def color($code): "\u001b[\($code)m\(.)\u001b[0m";
  def pad2: tostring | if length < 2 then "0" + . else . end;
  def tokens:
    if . >= 1000000 then "\(. / 100000 | floor / 10)M"
    elif . >= 1000 then "\(. / 1000 | floor)k"
    else tostring end;
  def short_path:
    (env.HOME // "") as $home
    | if $home != "" and (. == $home or startswith($home + "/")) then "~" + .[($home | length):] else . end
    | split("/") as $parts
    | if ($parts | length) > 4 then "…/" + ($parts[-3:] | join("/")) else . end;

  (.context_window // {}) as $ctx
  | (.cost // {}) as $cost
  | ($ctx.context_window_size // 0) as $size
  | ($ctx.total_input_tokens // 0) as $used

  | ([
      (if env.ASYLUM_DOCKER == "1" then "🛡" | color("36") else empty end),
      (.model.display_name // empty | "[\(.)]" | color("1;36")),
      (.workspace.current_dir // empty | short_path | color("1;32"))
    ] | join(" ")),

    ([
      # used_percentage is relative to the auto-compact window, so derive the
      # percentage from the token counts to keep it consistent with "free".
      (if $size > 0 then
        ([$used * 100 / $size, 100] | min | round) as $pct
        | ($pct * 30 / 100 | floor) as $filled
        | "[" + ([range(30) | if . < $filled then "■" else "□" end] | join("") | color("32")) + "] "
          + ("\($pct)%" | color("1;32")),
          ("\([$size - $used, 0] | max | tokens) free" | color("1;32"))
      else empty end),
      "✎ " + ("+\($cost.total_lines_added // 0)" | color("32"))
        + "/" + ("-\($cost.total_lines_removed // 0)" | color("31")),
      ($cost.total_duration_ms // 0 | . / 60000 | floor
        | "\(. / 60 | floor)h\(. % 60)m" | color("90")),
      ($cost.total_cost_usd // 0 | . * 100 | round
        | "$\(. / 100 | floor).\(. % 100 | pad2)" | color("33")),
      ($account | select(. != "") | color("90"))
    ] | join(" | "))
'
