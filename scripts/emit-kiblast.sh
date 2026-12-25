#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
TARGET="${1:-any}"

gawk -v target="$TARGET" '
BEGIN {
  f = 0
  f = or(f, lshift(3, 30))
  f = or(f, lshift(14, 26))
  f = or(f, lshift(11, 22))
  f = or(f, lshift(1,  20))
  f = or(f, lshift(12, 16))
  f = or(f, lshift(10, 12))
  f = or(f, lshift(13, 8))
  f = or(f, 150)
  f = int(f) % 4294967296

  hex = sprintf("%X", f); while (length(hex) < 8) hex = "0" hex
  bin = ""
  for (i = 31; i >= 0; i--) bin = bin (and(f, lshift(1, i)) ? "1" : "0")

  printf "frame_hex=0x%s\n", hex
  printf "frame_bin=%s\n", bin
  printf "frame_id=ALIFE-IRQ-0X%s\n", hex
  printf "{\n"
  printf "  \"frame_id\": \"ALIFE-IRQ-0X%s\",\n", hex
  printf "  \"recall_type\": \"spontaneous_instant_flashback\",\n"
  printf "  \"interrupt\": { \"priority\": \"NMI_LIKE\", \"preempts_baseline_loop\": true, \"autonomy_gate\": \"OPEN_UNSUPPRESSED\" },\n"
  printf "  \"channels\": {\n"
  printf "    \"thermal_transient\": { \"bits\": \"1110\", \"polarity\": \"exothermic_spike\" },\n"
  printf "    \"electronegative_edge\": { \"bits\": \"1011\", \"dv_dt\": \"sharp_negative\" },\n"
  printf "    \"spatial_bias\": { \"bits\": \"01\", \"side\": \"left\" },\n"
  printf "    \"oscillation_tingle\": { \"bits\": \"1100\", \"regime\": \"burst\" },\n"
  printf "    \"gain_attenuation\": { \"bits\": \"1010\", \"effect\": \"localized_numb_mask\" }\n"
  printf "  },\n"
  printf "  \"memory_link\": { \"trace_hash_bits\": \"10010110\", \"rehydration\": \"zero_latency_attach\" },\n"
  printf "  \"target\": \"%s\"\n", target
  printf "}\n"
}'
