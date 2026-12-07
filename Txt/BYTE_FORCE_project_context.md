# BYTE FORCE: Project Context (TechXpress Hackathon)

Handoff summary of our project chat. You can also paste it into an AI chat as context.

## 1. Problem
TX-ELE-03: EV Charging Load Coordination System for Residential Apartments and IT Park Campuses.
Uncoordinated EV charging (especially 6-10 PM) pushes feeders past capacity, trips relays and damages transformers.
Beginner level in electrical topics; some programming knowledge.

## 2. Basics
| Term | Meaning |
|---|---|
| Power (kW) | Rate of electricity use |
| Energy (kWh) | Power x time |
| Load | Whatever draws power |
| Transformer | Steps voltage down; has a maximum capacity |
| Feeder | Line supplying an area or building |
| Protective relay | Safety device that cuts power on dangerous current |

Illustrative example: 100 kW limit, 70 kW building load, 10 EVs at 7.4 kW.
Uncontrolled = 144 kW. Scheduled = at most 100 kW (about 31% lower).
Each EV needs 20 kWh (30% to 80% of 40 kWh), plugged in at 7 PM: all finish by 1:45 AM (simulated, constant building load).

## 3. Solution: Trust-Aware Least Laxity First (LLF)
Spare power S decides HOW MUCH to give. Laxity L decides WHO gets it first.

Why not round robin: it ignores deadlines. Keep equal sharing as the comparison baseline.

### Symbols
- tf: declared departure; th: usual departure (median of past, else building default)
- tf_eff: departure the scheduler assumes; tc: current time
- Bt / Bc: target / current battery (%); C: capacity (kWh)
- P: max charging power = lower of car and charger limit (kW)
- T: trust score 0 to 1; slot dt = 0.25 h; grace = 1 h
- Times are continuous hours: 8 AM next day = 32

### Formulas
    S      = max(0, safe_limit - building_load)    # load excludes EVs
    tf_eff = tf + (1 - T) * max(0, th - tf)
    L      = (tf_eff - tc) - ((Bt - Bc) / 100) * C / P

L < 0: cannot reach target by tf_eff. L = 0: needs max power nonstop.
L > 0: can wait L hours, if it gets full power afterwards.

### Algorithm (v2)
    new user: T = 1, th = default, incidents = empty, honest_streak = 0

    every slot:
        S = max(0, safe_limit - building_load)
        active = plugged-in cars with Bc < Bt
        for each car in active:
            tf_eff     = tf + (1 - T) * max(0, th - tf)
            L          = (tf_eff - tc) - ((Bt - Bc) / 100) * C / P
            overstayed = tc > tf + grace
        sort active by (overstayed, L)            # False first, then lowest L
        for each car in active:
            need = ((Bt - Bc) / 100) * C / dt
            p = min(P, S, max(need, 1.4))         # 1.4 kW = 6 A at 230 V
            if p < 1.4: p = 0
            S = S - p
            Bc = min(Bt, Bc + (p * dt / C) * 100)
        tc = tc + dt

    on unplug:
        remove incidents older than 30 days
        if actual_departure > tf + grace and tf < th:
            add today to incidents
            honest_streak = 0
            if count(incidents) > 2:
                T = max(0, T - 0.2)
        else:
            honest_streak += 1
            if honest_streak == 10:
                T = min(1, T + 0.1)
                honest_streak = 0

Complexity: O(K * N log N) for K slots and N cars.

### Design choices
- 2 free incidents in a rolling 30 days (a 2-day cooldown was too easy to game).
- Thresholds are starting guesses: make them configurable and test them.

## 4. Hardware Model (proposed wiring, part count not yet confirmed)
Parts: ESP32, LEDs, resistors, potentiometers. Arduino C++.

| Part | Pin | Represents |
|---|---|---|
| Pot 1 | GPIO 34 | Building load, 0-100 kW |
| Pots 2-4 | GPIO 35, 32, 33 | Departure of EVs A, B, C (1-12 h from now) |
| LEDs 1-3 | GPIO 25, 26, 27 | Power to each EV (brightness) |
| Red LED | GPIO 14 | Charging all at max would overload |

- Pot: outer legs to 3.3V and GND, middle to GPIO. Never 5V on an input pin.
- LED: GPIO -> 220-330 ohm resistor -> long leg; short leg -> GND.
- Pots stay on ADC1 pins (ADC2 clashes with Wi-Fi).
- load = analogRead(34) * 100.0 / 4095; brightness = p / 7.4 * 255 (analogWrite)
- Use millis() for the tick: 1 second = 15 minutes.
- Print L and p to the Serial Monitor.

Demo: load 90 kW gives S = 10. With A most urgent and C least: A = 7.4, B = 2.6, C = 0 kW.
Then make C leave soon and watch it move up. For the cheating demo, set trust values in code.

Build order: one pot controls one LED -> all parts -> equal sharing -> LLF -> trust.

## 5. Testing
Compare equal sharing vs LLF vs LLF + trust: peak load, overload time, % of cars ready on time, honest users' missed targets.

## 6. Limitations and Future Work
- Trust score benefit is NOT tested yet. Say "designed to", not "proven to".
- Ignores charging losses and slowdown near 100%.
- A low-trust user who really leaves early may get less charge.
- Plain LLF can oscillate and miss some feasible schedules.
- Not added: hopeless-car (L < 0) handling, minimum charge for next trip, two-pass allocation.
- Later: load forecasting, mobile app, OCPP chargers.
- Safe fallback on charger/network failure is a design requirement, with relays as final protection.

## 7. Presentation Status
Latest file: BYTE_FORCE_TechXpress_visual.pptx (edits only inside white boxes; detail in speaker notes).

To do:
- Slide 1: check TY-EL-03 vs TX-ELE-03, spelling of "Sbhadeep", double space in "Load  Coordination"
- Add demo/repo link
- Match slide 8 to the final part count
- Review business and rollout content (mostly AI-proposed)
- Read the references before citing them
- Check hackathon rules on AI use and similarity; put wording in our own words

## 8. References
- Smoothed LLF: https://arxiv.org/abs/2102.08610
- ACN-Sim: https://arxiv.org/abs/2012.02809
- ACN-Data: https://ev.caltech.edu/dataset
- OCPP: https://openchargealliance.org/protocols/open-charge-point-protocol/
