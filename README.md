# verilog-rtl-practice
Vivado로 Verilog 설계 연습하고 파형 검증 올리는 곳입니다

## 프로젝트 목록
- `counter_4bit`: 4비트 카운터 설계 및 시뮬레이션
- `traffic_light`: Moore FSM 신호등 제어기 (Red 5 / Green 4 / Yellow 2 클럭)
- `mac_unit`: 8비트 unsigned MAC 연산기 (누적기 18비트)

## mac_unit 설계 포인트
- 8비트 × 8비트 곱셈 결과(16비트, 최대 65,025)를 **4번 누적**하는 기준(`4×4 행렬 곱셈기` 한 칸)으로 설계
- 최악의 경우 `65,025 × 4 = 260,100` → 17비트(최대 `131,071`)는 넘쳐서 **18비트(최대 `262,143`)** 선택
- 검증: 4회 누적 결과 `154,233` 확인 및 `en = 0` 전환 후 값 유지 확인

![mac_unit 파형](mac_unit_wave.png)
