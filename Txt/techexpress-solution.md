Stage 3: Priority-based distribution

Add:

- Battery SOC.
- Waiting time.
- Charging priority.
  For example, an EV with a lower battery SOC and longer waiting time receives a higher allocation priority.

You can implement weighted allocation using a priority score.

One possible formula:
\[ S_i=w_1(1-SOC_i)+w_2T_i+w_3U_i \]

Where:

- \(SOC_i\) = battery charge percentage expressed from 0 to 1.
- \(T_i\) = normalized waiting time.
- \(U_i\) = user priority.
- \(w_1,w_2,w_3\) = configurable weights.
  This is a proposed heuristic, not a universal EV charging standard.

My recommendation: Get equal sharing and demand-aware allocation working first. Priority allocation is your enhancement.
