# ECE Design Lab 2

2026학년도 2학기 서울시립대학교 전자전기컴퓨터 설계실험 2 — Verilog HDL 실습 코드 모음입니다.
기본 논리 게이트부터 시작해 순차회로·FSM·주변장치(7-세그먼트, 피에조, 텍스트 LCD)를 거쳐,
기말 프로젝트로 **UART 통신 + 텍스트 LCD 미니게임**을 구현했습니다.

| 항목 | 내용 |
|---|---|
| 언어 | Verilog HDL |
| 도구 | Xilinx Vivado 2022.2 |
| FPGA | Spartan-7 (`xc7s75fgga484-1`) |

## 실습 목록

| 주차 | 주제 | 주요 모듈 |
|---|---|---|
| [lab02](lab02) | 논리 게이트 · 전가산기 · D 플립플롭 | `logic_gate`, `logic_gate_DF`, `full_adder_GL` / `DF1` / `DF2`, `edge_dff` |
| [lab03](lab03) | `if`문을 이용한 조합회로 | `inlab1`(AND/OR/XOR), `inlab2`·`inlab3`(4비트 XOR), `inlab4`·`fulladder1`(전가산기) |
| [lab04](lab04) | 가산기 · 비교기 | `half_adder`, `full_adder`, `full_adder_4bit`, `four_bit_adder`, `comparator` |
| [lab05](lab05) | 디코더 · 인코더 · MUX | `decoder`(2→4), `decoder38`(3→8), `encoder`, `encoder2`, `mux`, `app1`/`app2`(진리표 → `case`문 / 논리식) |
| [lab06](lab06) | 레지스터 · 카운터 | `clk_devider`(클럭 분주), `lfsr5`(5비트 LFSR), `p_transfer4`, `sipo4`(직렬→병렬 시프트), `up_down_counter` |
| [lab07](lab07) | 유한 상태 머신(FSM) | `in_sync`(스위치 입력 동기화), `abaa`(입력 순서 a→b→a→a 검출) |
| [lab08](lab08) | 7-세그먼트(FND) · 피에조 | `fnd_decoder`, `fnd_array`, `bin2bcd`, `updown_fnd`, `piezo_counter`(키 입력별 음계) |
| [lab09](lab09) | 텍스트 LCD 제어 | `lcd_example`(문자 출력·시프트), `lcd_blink`(깜빡임), `lcd_app`(버튼으로 깜빡임·좌우 시프트) |
| [project](project) | **기말 프로젝트: UART + LCD 미니게임** | 아래 참고 |

각 실습 폴더는 Vivado 프로젝트 단위로 나뉘어 있고, 소스는 `*.srcs/` 아래에 있습니다.

- `sources_1/` — 설계 모듈
- `sim_1/` — 테스트벤치(`tb_*.v`)
- `constrs_1/` — 핀 배치 제약 파일(`*.xdc`)

## 기말 프로젝트 — UART + 텍스트 LCD 미니게임

PC와 FPGA를 UART(9600 baud, 50MHz 클럭)로 연결하고, PC 키보드 입력을 받아 텍스트 LCD에서 미니게임을 실행합니다.

**동작 흐름**: PC 키 입력 → `UART_RX` 수신 → 받은 바이트를 `UART_TX`로 PC에 되돌려 보냄(에코) + LED 표시 + `LCD_CONTROL`로 전달 → LCD 화면 갱신

**게임 메뉴** (`1` / `2` 선택, `ESC` 종료)

1. **DINO** — 장애물(선인장)을 `Space`로 점프해 피하는 러너 게임, 최고 기록 표시
2. **REACT** — 신호가 뜨면 최대한 빨리 `Space`를 누르는 반응속도 테스트

단계별로 Vivado 프로젝트를 나눠 하나씩 검증하며 쌓아 올렸습니다.

| 프로젝트 | 내용 | 소스 (`project/src/`) |
|---|---|---|
| `UART_TX` / `UART_RX` | UART 송신기 · 수신기 단독 시뮬레이션 | `UART_TX.v`, `UART_RX.v`, `TB_UART_*.v` |
| `EV_UART_TX` / `EV_UART_RX` | 보드 검증 — 버튼을 누르면 PC로 문자 전송 / PC에서 받은 바이트를 LED로 표시 | `EV_UART_TX.v`, `EV_UART_RX.v` |
| `UART_LBACK` | 수신한 데이터를 그대로 되돌려 보내는 루프백 | `UART_LBACK.v` |
| `LCD_CONTROL` | 텍스트 LCD 초기화 · 문자 출력 | `LCD_CONTROL.v`, `TB_LCD_CONTROL.v` |
| `UART_LCD` | UART로 받은 문자를 LCD에 표시 | `UART_LCD.v` + `LCD_CONTROL.v` |
| **`LCD_FINAL`** | **최종본 — 메뉴 + DINO + REACT 게임** | `UART_LCD.v` + `LCD_CONTROL_10.v` |

- `project/src/UART_LCD.xdc` — 최종본 핀 배치(USB-UART, LED, LCD)
- `project/UART_LCD_Demo_50MHz.bit` — 바로 보드에 올려볼 수 있는 데모 비트스트림
- `project/backup/LCD_CONTROL_10_4games.v` — DINO · TYPE · SLOT · REACT 4종 게임과 피에조 효과음을 넣은 확장 버전(백업)

## 열어보기

1. Vivado 2022.2에서 원하는 실습의 `.xpr` 파일을 엽니다.
2. 시뮬레이션: *Run Simulation → Run Behavioral Simulation*
3. 보드 실행: *Generate Bitstream* 후 *Open Hardware Manager*에서 프로그래밍

빌드 부산물(`*.runs`, `*.sim`, `*.cache` 등)은 저장소에 넣지 않았으므로, 처음 열 때 Vivado가 다시 생성합니다.
