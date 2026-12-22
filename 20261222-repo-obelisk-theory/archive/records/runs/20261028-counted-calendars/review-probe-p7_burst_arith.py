# tracker #87 review probe: the span-convention arithmetic for Madison's burst (predictions E6, RESULTS §1/§6/§7)
gaps82 = (82, 1, 3, 3, 1); days = sum(gaps82); iv = days / 5.0          # #82: five windows span five intervals
burst = sum(gaps82[1:]) / iv; pre = gaps82[0] / iv
print(f"#82 frame: {days} days = 5 intervals, 1 interval = {iv:.1f} days; burst {sum(gaps82[1:])} days = {burst:.3f} intervals; "
      f"lead silence {pre:.3f} intervals")
for q in (0.6, 0.8):
    rem = q ** pre
    print(f"  q {q}: (a) moving since Fed 10 (owner's E6): home {100 * (1 - rem):.1f}% at the first burst essay, burst covers "
          f"{100 * rem * (1 - q ** burst):.1f}% of the whole way; (b) motion starts at the first burst essay: burst covers "
          f"{100 * (1 - q ** burst):.1f}%; (c) span convention B5 (4 intervals): {100 * (1 - q ** 4):.1f}%")
# convention's rescaling factor when one essay is set aside
print(f"set-aside multiplies the burst's rule time by {4.0 / burst:.1f} (0.444 -> 4 intervals)")
