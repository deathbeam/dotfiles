#!/usr/bin/env bash
# pass steam - Steam Guard code for an entry stored by `pass otp insert` as
# otpauth://totp/Steam:<user>?secret=<base32>&issuer=Steam. pass-otp cannot produce
# Steam's 5-char codes, so `pass otp` prints a wrong code for these entries.

# Steam TOTP: HMAC-SHA1 over the 30s counter, RFC 6238 truncation, then 5 picks from
# a 26-char alphabet. The optional unix-time argument is for the known-answer check:
# secret Z3ZBVSU5ZE7PW3276QDB5KZKFAMT7Y4L at time 1616374841 must give 2F9J5.
steam_code() {
  python3 - "$@" <<'EOF'
import base64, hashlib, hmac, struct, sys, time
alphabet = "23456789BCDFGHJKMNPQRTVWXY"
key = base64.b32decode(sys.argv[1] + "=" * (-len(sys.argv[1]) % 8))
now = int(sys.argv[2]) if len(sys.argv) > 2 else int(time.time())
digest = hmac.new(key, struct.pack(">Q", now // 30), hashlib.sha1).digest()
offset = digest[19] & 15
code = struct.unpack(">I", digest[offset:offset + 4])[0] & 0x7FFFFFFF
print("".join(alphabet[code // 26 ** i % 26] for i in range(5)))
EOF
}

cmd_steam() {
  local opts clip=0
  opts="$($GETOPT -o c -l clip -n "$PROGRAM" -- "$@")"
  local err=$?
  eval set -- "$opts"
  while true; do case $1 in
    -c|--clip) clip=1; shift ;;
    --) shift; break ;;
  esac done
  [[ $err -ne 0 || $# -ne 1 ]] && die "Usage: $PROGRAM $COMMAND [--clip,-c] pass-name"

  local path="${1%/}"
  local passfile="$PREFIX/$path.gpg"
  check_sneaky_paths "$path"
  [[ ! -f $passfile ]] && die "$path: passfile not found."

  local secret line contents regex='^otpauth://.*[?&]secret=([A-Za-z2-7]+)'
  contents=$($GPG -d "${GPG_OPTS[@]}" "$passfile") || die "$path: failed to decrypt."
  while read -r line; do
    [[ "$line" =~ $regex ]] && { secret="${BASH_REMATCH[1]}"; break; }
  done <<< "$contents"
  [[ -z "$secret" ]] && die "$path: no otpauth:// URI found."

  local code
  code="$(steam_code "$secret")" || die "Failed to generate Steam code."
  if [[ $clip -eq 1 ]]; then clip "$code" "Steam code for $path"; else printf '%s\n' "$code"; fi
}

case "$1" in
  help|--help|-h) echo "Usage: $PROGRAM $COMMAND [--clip,-c] pass-name" ;;
  *) cmd_steam "$@" ;;
esac
exit 0
