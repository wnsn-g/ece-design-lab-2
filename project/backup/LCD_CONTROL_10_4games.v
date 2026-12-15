module LCD_CONTROL (
    input        i_Rst,
    input        i_Clock,
    input  [7:0] in_data,
    input        flag,
    output       lcd_rs,
    output       lcd_rw,
    output       lcd_e,
    output [7:0] lcd_data,
    output       piezo
    );

    parameter CLK_DIV     = 50000;
    parameter BLINK_TICKS = 500;
    parameter SHIFT_TICKS = 250;
    parameter GAME_TICKS  = 100;
    parameter TYPE_TICKS  = 150;
    parameter SLOT_TICKS  = 50;
    parameter MENU_TICKS  = 500;
    parameter BEEP_TICKS  = 40;
    parameter TONE_DIV    = 16667;

    localparam [8*16-1:0] ID_LINE1   = "2023440042      ";
    localparam [8*16-1:0] ID_LINE2   = "Park Sangwon    ";
    localparam [8*16-1:0] OVER_LINE  = "GAME OVER       ";
    localparam [8*16-1:0] RETRY_LINE = "SPACE: RETRY    ";
    localparam [8*16-1:0] SCORE_LINE = "SCORE           ";
    localparam [8*16-1:0] COIN_LINE  = "COIN            ";
    localparam [8*16-1:0] MENU_LINE1 = "1.DINO  2.TYPE  ";
    localparam [8*16-1:0] MENU_LINE2 = "3.SLOT  4.REACT ";
    localparam [8*16-1:0] BEST_LINE  = "BEST       SPACE";
    localparam [8*16-1:0] DBEST_LINE = "        BEST    ";
    localparam [8*16-1:0] RX_TITLE   = "REACTION TEST   ";
    localparam [8*16-1:0] RX_PRESS   = "PRESS SPACE     ";
    localparam [8*16-1:0] RX_WAIT    = "WAIT...         ";
    localparam [8*16-1:0] RX_GO      = ">>>>> GO! <<<<<<";
    localparam [8*16-1:0] RX_EARLY   = "TOO EARLY!      ";
    localparam [8*16-1:0] RX_TIME    = "TIME     ms     ";

    localparam [8*16-1:0] BIG_LINE1 = {
        8'h00, 8'h01, 8'h01, 8'h20, 8'h00, 8'h06, 8'h02, 8'h20,
        8'h05, 8'h02, 8'h00, 8'h05, 8'h20, 8'h05, 8'h06, 8'h06 };
    localparam [8*16-1:0] BIG_LINE2 = {
        8'h03, 8'h04, 8'h02, 8'h20, 8'h05, 8'h20, 8'h05, 8'h20,
        8'h05, 8'h20, 8'h20, 8'h05, 8'h20, 8'h05, 8'h07, 8'h07 };

    localparam [8*8-1:0] MSG_SPACE = " SPACE  ";
    localparam [8*8-1:0] MSG_STOP  = " STOP!  ";
    localparam [8*8-1:0] MSG_JACK  = "JACKPOT!";
    localparam [8*8-1:0] MSG_NICE  = " NICE!  ";
    localparam [8*8-1:0] MSG_MISS  = " MISS   ";
    localparam [8*8-1:0] MSG_OVER  = "GAMEOVER";

    localparam JUMP_STEPS = 3'd3;
    localparam MIN_GAP    = 4'd5;
    localparam DINO_COL   = 4'd1;
    localparam TYPE_GAP   = 4'd2;

    localparam G_DINO = 3'd0;
    localparam G_REACT = 3'd1;
    localparam G_TYPE = 3'd2;
    localparam G_SLOT = 3'd3;
    localparam G_MENU = 3'd4;

    localparam C_DINO_A = 8'h00;
    localparam C_DINO_B = 8'h01;
    localparam C_CACTUS = 8'h02;

    localparam [8*64-1:0] CG_DINO = {
        8'h07, 8'h05, 8'h07, 8'h16, 8'h1F, 8'h0E, 8'h08, 8'h0C,
        8'h07, 8'h05, 8'h07, 8'h16, 8'h1F, 8'h0E, 8'h02, 8'h03,
        8'h04, 8'h05, 8'h15, 8'h15, 8'h17, 8'h1C, 8'h04, 8'h04,
        320'd0 };

    localparam [8*64-1:0] CG_SLOT = {
        8'h00, 8'h0A, 8'h1F, 8'h1F, 8'h1F, 8'h0E, 8'h04, 8'h00,
        8'h00, 8'h04, 8'h0E, 8'h1F, 8'h1F, 8'h0E, 8'h04, 8'h00,
        8'h1F, 8'h01, 8'h02, 8'h04, 8'h08, 8'h08, 8'h08, 8'h00,
        8'h04, 8'h0E, 8'h0E, 8'h0E, 8'h1F, 8'h00, 8'h04, 8'h00,
        8'h02, 8'h04, 8'h0A, 8'h11, 8'h1B, 8'h1B, 8'h00, 8'h00,
        8'h04, 8'h04, 8'h1F, 8'h0E, 8'h0E, 8'h1B, 8'h11, 8'h00,
        128'd0 };

    localparam [8*64-1:0] CG_MENU = {
        8'h07, 8'h0F, 8'h1F, 8'h1F, 8'h1F, 8'h1F, 8'h1F, 8'h1F,
        8'h1F, 8'h1F, 8'h1F, 8'h00, 8'h00, 8'h00, 8'h00, 8'h00,
        8'h1C, 8'h1E, 8'h1F, 8'h1F, 8'h1F, 8'h1F, 8'h1F, 8'h1F,
        8'h1F, 8'h1F, 8'h1F, 8'h1F, 8'h1F, 8'h1F, 8'h0F, 8'h07,
        8'h00, 8'h00, 8'h00, 8'h00, 8'h00, 8'h1F, 8'h1F, 8'h1F,
        8'h1F, 8'h1F, 8'h1F, 8'h1F, 8'h1F, 8'h1F, 8'h1F, 8'h1F,
        8'h1F, 8'h1F, 8'h1F, 8'h00, 8'h00, 8'h00, 8'h1F, 8'h1F,
        8'h1F, 8'h00, 8'h00, 8'h00, 8'h00, 8'h1F, 8'h1F, 8'h1F };

    localparam K_CTRL_A = 8'h01;
    localparam K_CTRL_B = 8'h02;
    localparam K_CTRL_C = 8'h03;
    localparam K_CTRL_F = 8'h06;
    localparam K_CTRL_G = 8'h07;
    localparam K_BS     = 8'h08;
    localparam K_CTRL_L = 8'h0C;
    localparam K_ENTER  = 8'h0D;
    localparam K_CTRL_N = 8'h0E;
    localparam K_CTRL_R = 8'h12;
    localparam K_CTRL_U = 8'h15;
    localparam K_ESC    = 8'h1B;
    localparam K_SPACE  = 8'h20;
    localparam K_DEL    = 8'h7F;

    localparam S_FUNC_SET   = 3'd0;
    localparam S_ENTRY_MODE = 3'd1;
    localparam S_MSG        = 3'd2;
    localparam S_RUN        = 3'd3;
    localparam S_GAME_INIT  = 3'd4;
    localparam S_GAME       = 3'd5;

    localparam M_NONE  = 3'd0;
    localparam M_BLINK = 3'd1;
    localparam M_SHR   = 3'd2;
    localparam M_SHL   = 3'd3;

    localparam P_IDLE  = 2'd0;
    localparam P_SPIN3 = 2'd1;
    localparam P_SPIN2 = 2'd2;
    localparam P_SPIN1 = 2'd3;

    localparam X_READY  = 3'd0;
    localparam X_WAIT   = 3'd1;
    localparam X_GO     = 3'd2;
    localparam X_RESULT = 3'd3;
    localparam X_FOUL   = 3'd4;

    localparam R_SPACE = 3'd0;
    localparam R_STOP  = 3'd1;
    localparam R_JACK  = 3'd2;
    localparam R_NICE  = 3'd3;
    localparam R_MISS  = 3'd4;
    localparam R_OVER  = 3'd5;

    function [7:0] f_Disp;
        input D, C;
        f_Disp = {5'b00001, D, C, 1'b0};
    endfunction

    function [7:0] f_Char;
        input [8*16-1:0] line;
        input [3:0]      k;
        f_Char = line[8*(15-k) +: 8];
    endfunction

    function [7:0] f_Char8;
        input [8*8-1:0] line;
        input [2:0]     k;
        f_Char8 = line[8*(7-k) +: 8];
    endfunction

    function [7:0] f_Pat;
        input [2:0] g;
        input [5:0] k;
        reg [8*64-1:0] p;
        begin
            case (g)
                G_DINO  : p = CG_DINO;
                G_SLOT  : p = CG_SLOT;
                G_MENU  : p = CG_MENU;
                default : p = 512'd0;
            endcase
            f_Pat = p[8*(63-k) +: 8];
        end
    endfunction

    function [11:0] f_Inc;
        input [11:0] s;
        begin
            if (s == 12'h999)
                f_Inc = s;
            else if (s[3:0] != 4'd9)
                f_Inc = {s[11:4], s[3:0] + 4'd1};
            else if (s[7:4] != 4'd9)
                f_Inc = {s[11:8], s[7:4] + 4'd1, 4'd0};
            else
                f_Inc = {s[11:8] + 4'd1, 8'h00};
        end
    endfunction

    function [7:0] f_Coin_Dec;
        input [7:0] c;
        begin
            if (c == 8'h00)
                f_Coin_Dec = c;
            else if (c[3:0] == 4'd0)
                f_Coin_Dec = {c[7:4] - 4'd1, 4'd9};
            else
                f_Coin_Dec = {c[7:4], c[3:0] - 4'd1};
        end
    endfunction

    function [7:0] f_Coin_Add2;
        input [7:0] c;
        begin
            if (c[3:0] < 4'd8)
                f_Coin_Add2 = {c[7:4], c[3:0] + 4'd2};
            else if (c[7:4] == 4'd9)
                f_Coin_Add2 = 8'h99;
            else
                f_Coin_Add2 = {c[7:4] + 4'd1, c[3:0] - 4'd8};
        end
    endfunction

    function [7:0] f_Coin_Add10;
        input [7:0] c;
        begin
            if (c[7:4] == 4'd9)
                f_Coin_Add10 = 8'h99;
            else
                f_Coin_Add10 = {c[7:4] + 4'd1, c[3:0]};
        end
    endfunction

    function [4:0] f_Word;
        input [3:0] w;
        input [2:0] p;
        reg [8*7-1:0] s;
        reg [7:0]     c;
        begin
            case (w)
                4'd0    : s = "fpga   ";
                4'd1    : s = "uart   ";
                4'd2    : s = "lcd    ";
                4'd3    : s = "verilog";
                4'd4    : s = "clock  ";
                4'd5    : s = "reset  ";
                4'd6    : s = "logic  ";
                4'd7    : s = "gate   ";
                4'd8    : s = "wire   ";
                4'd9    : s = "dino   ";
                4'd10   : s = "game   ";
                4'd11   : s = "code   ";
                4'd12   : s = "chip   ";
                4'd13   : s = "byte   ";
                4'd14   : s = "baud   ";
                default : s = "xilinx ";
            endcase
            if (p == 3'd7)
                f_Word = 5'd0;
            else
            begin
                c      = s[8*(6-p) +: 8];
                f_Word = c[4:0];
            end
        end
    endfunction

    function [7:0] f_Dig;
        input [11:0] v;
        input [1:0]  k;
        begin
            case (k)
                2'd0    : f_Dig = {4'h3, v[11:8]};
                2'd1    : f_Dig = {4'h3, v[7:4]};
                default : f_Dig = {4'h3, v[3:0]};
            endcase
        end
    endfunction

    function [2:0] f_Mod6;
        input [2:0] v;
        f_Mod6 = (v >= 3'd6) ? (v - 3'd6) : v;
    endfunction

    function [2:0] f_Up6;
        input [2:0] v;
        f_Up6 = (v == 3'd5) ? 3'd0 : (v + 3'd1);
    endfunction

    function [2:0] f_Dn6;
        input [2:0] v;
        f_Dn6 = (v == 3'd0) ? 3'd5 : (v - 3'd1);
    endfunction

    reg [15:0] r_Div_Cnt = 16'd0;
    reg        r_Clk_LCD = 1'b0;
    wire       w_Tick = (r_Div_Cnt == CLK_DIV-1) && (r_Clk_LCD == 1'b0);

    always @(posedge i_Clock or posedge i_Rst)
    begin
        if (i_Rst)
        begin
            r_Div_Cnt <= 16'd0;
            r_Clk_LCD <= 1'b0;
        end
        else if (r_Div_Cnt == CLK_DIV-1)
        begin
            r_Div_Cnt <= 16'd0;
            r_Clk_LCD <= ~r_Clk_LCD;
        end
        else
            r_Div_Cnt <= r_Div_Cnt + 1'b1;
    end

    assign lcd_e = r_Clk_LCD;

    reg  [2:0] r_State     = S_FUNC_SET;
    reg  [2:0] r_Mode      = M_NONE;
    reg  [6:0] r_Idx       = 7'd0;
    reg        r_D         = 1'b1;
    reg        r_C         = 1'b1;
    reg        r_Next_V    = 1'b0;
    reg  [7:0] r_Next      = 8'h00;
    reg  [8:0] r_Tick_Cnt  = 9'd0;

    reg        r_RS   = 1'b0;
    reg        r_RW   = 1'b1;
    reg  [7:0] r_DATA = 8'h00;

    reg  [7:0] r_Buf  = 8'h00;
    reg        r_Full = 1'b0;

    wire w_In_Game = (r_State == S_GAME_INIT) || (r_State == S_GAME);

    wire w_Read = w_Tick && r_Full &&
                  (((r_State == S_RUN) && !r_Next_V) || w_In_Game);

    always @(posedge i_Clock or posedge i_Rst)
    begin
        if (i_Rst)
        begin
            r_Buf  <= 8'h00;
            r_Full <= 1'b0;
        end
        else if (flag)
        begin
            r_Buf  <= in_data;
            r_Full <= 1'b1;
        end
        else if (w_Read)
            r_Full <= 1'b0;
    end

    reg [8:0] w_Period;
    always @(*)
    begin
        case (r_Mode)
            M_BLINK : w_Period = BLINK_TICKS;
            M_SHR,
            M_SHL   : w_Period = SHIFT_TICKS;
            default : w_Period = 9'd0;
        endcase
    end

    wire w_Mode_Due = (r_Mode != M_NONE) && (r_Tick_Cnt >= w_Period-1);

    reg  [2:0]  r_Game   = G_DINO;
    reg  [11:0] r_Score  = 12'd0;
    reg  [3:0]  r_Gap    = 4'd0;
    reg  [8:0]  r_GCnt   = 9'd0;
    reg         r_Frame  = 1'b0;
    reg         r_Over   = 1'b0;
    reg         r_Draw   = 1'b0;
    reg         r_Dirty  = 1'b0;

    reg  [15:0] r_Cactus = 16'd0;
    reg  [2:0]  r_Jump   = 3'd0;

    reg  [95:0] r_Let    = 96'd0;
    reg         r_WAct   = 1'b0;
    reg  [3:0]  r_WIdx   = 4'd0;
    reg  [2:0]  r_WPos   = 3'd0;

    reg  [2:0]  r_RPh    = X_READY;
    reg  [11:0] r_RCnt   = 12'd0;

    reg  [11:0] r_Best_D = 12'd0;
    reg  [11:0] r_Best_T = 12'd0;
    reg  [11:0] r_Best_R = 12'h999;

    reg  [5:0]  r_Beep   = 6'd0;
    reg  [14:0] r_Tone   = 15'd0;
    reg         r_Piezo  = 1'b0;

    reg  [1:0]  r_SPh    = P_IDLE;
    reg  [2:0]  r_Msg    = R_SPACE;
    reg  [7:0]  r_Coin   = 8'h10;
    reg  [2:0]  r_Reel0  = 3'd0;
    reg  [2:0]  r_Reel1  = 3'd1;
    reg  [2:0]  r_Reel2  = 3'd2;

    reg  [15:0] r_LFSR = 16'hACE1;
    always @(posedge i_Clock or posedge i_Rst)
    begin
        if (i_Rst)
            r_LFSR <= 16'hACE1;
        else
            r_LFSR <= {r_LFSR[14:0], r_LFSR[15] ^ r_LFSR[13] ^ r_LFSR[12] ^ r_LFSR[10]};
    end

    wire w_Key_ESC   = r_Full && (r_Buf == K_ESC);
    wire w_Key_Space = r_Full && (r_Buf == K_SPACE);
    wire w_Key_Num   = r_Full && (r_Buf >= 8'h31) && (r_Buf <= 8'h34);
    wire w_Key_Let   = r_Full && (((r_Buf >= 8'h41) && (r_Buf <= 8'h5A)) ||
                                  ((r_Buf >= 8'h61) && (r_Buf <= 8'h7A)));

    reg [8:0] w_GPer;
    always @(*)
    begin
        case (r_Game)
            G_TYPE  : w_GPer = TYPE_TICKS;
            G_SLOT  : w_GPer = SLOT_TICKS;
            G_MENU  : w_GPer = MENU_TICKS;
            default : w_GPer = GAME_TICKS;
        endcase
    end

    wire w_Step = (r_GCnt >= w_GPer-1);

    wire       w_Jump_Key = w_Key_Space && !r_Over && (r_Jump == 3'd0);
    wire [2:0] w_Jump_Now = w_Jump_Key ? JUMP_STEPS : r_Jump;
    wire [2:0] w_Jump_Nxt = (w_Jump_Now != 3'd0) ? (w_Jump_Now - 1'b1) : 3'd0;

    wire        w_Spawn      = (r_Gap >= MIN_GAP) && ((r_LFSR[1:0] == 2'b00) || (r_Gap == 4'd15));
    wire [15:0] w_Cactus_Nxt = {w_Spawn, r_Cactus[15:1]};

    wire w_Hit = w_Cactus_Nxt[DINO_COL] && (w_Jump_Nxt == 3'd0);

    integer     i;
    reg  [3:0]  w_Front;
    reg         w_Front_V;
    always @(*)
    begin
        w_Front   = 4'd0;
        w_Front_V = 1'b0;
        for (i = 15; i >= 0; i = i - 1)
        begin
            if (r_Let[6*i +: 5] != 5'd0)
            begin
                w_Front   = i;
                w_Front_V = 1'b1;
            end
        end
    end

    wire [4:0] w_Front_L  = r_Let[6*w_Front +: 5];
    wire       w_Front_E  = r_Let[6*w_Front + 5];
    wire       w_Type_Hit = w_Key_Let && w_Front_V && !r_Over && (r_Buf[4:0] == w_Front_L);

    reg [95:0] w_Let_K;
    always @(*)
    begin
        w_Let_K = r_Let;
        if (w_Type_Hit)
            w_Let_K[6*w_Front +: 6] = 6'd0;
    end

    wire [4:0] w_WL      = f_Word(r_WIdx, r_WPos);
    wire [4:0] w_WL_Nxt  = f_Word(r_WIdx, r_WPos + 3'd1);
    wire       w_WEmit   = r_WAct && (w_WL != 5'd0);
    wire       w_WLast   = (r_WPos == 3'd6) || (w_WL_Nxt == 5'd0);
    wire [5:0] w_New_Cell = w_WEmit ? {w_WLast, w_WL} : 6'd0;

    wire w_Jack = (r_Reel0 == r_Reel1) && (r_Reel1 == r_Reel2);
    wire w_Pair = (r_Reel0 == r_Reel1) || (r_Reel1 == r_Reel2) || (r_Reel0 == r_Reel2);

    reg [8*8-1:0] w_Msg_Line;
    always @(*)
    begin
        case (r_Msg)
            R_STOP  : w_Msg_Line = MSG_STOP;
            R_JACK  : w_Msg_Line = MSG_JACK;
            R_NICE  : w_Msg_Line = MSG_NICE;
            R_MISS  : w_Msg_Line = MSG_MISS;
            R_OVER  : w_Msg_Line = MSG_OVER;
            default : w_Msg_Line = MSG_SPACE;
        endcase
    end

    wire       w_Line  = (r_Idx >= 7'd18);
    wire [3:0] w_Col1  = r_Idx - 7'd1;
    wire [3:0] w_Col2  = r_Idx - 7'd18;
    wire [3:0] w_Col   = w_Line ? w_Col2 : w_Col1;
    wire [4:0] w_Cell  = r_Let[6*w_Col +: 5];
    wire [2:0] w_MsgK  = w_Col - 4'd8;
    wire [1:0] w_K5    = w_Col - 4'd5;
    wire [1:0] w_K13   = w_Col - 4'd13;
    wire       w_In5   = (w_Col >= 4'd5) && (w_Col <= 4'd7);
    wire [11:0] w_RWait = {1'b0, r_LFSR[10:0]} + 12'd500;

    wire [7:0] w_Sc2 = {4'h3, r_Score[11:8]};
    wire [7:0] w_Sc1 = {4'h3, r_Score[7:4]};
    wire [7:0] w_Sc0 = {4'h3, r_Score[3:0]};

    reg  [7:0] w_Ch;
    always @(*)
    begin
        w_Ch = 8'h20;
        case (r_Game)
        G_DINO :
            begin
                if (!w_Line)
                begin
                    if (w_Col == 4'd13)
                        w_Ch = w_Sc2;
                    else if (w_Col == 4'd14)
                        w_Ch = w_Sc1;
                    else if (w_Col == 4'd15)
                        w_Ch = w_Sc0;
                    else if (r_Over)
                        w_Ch = f_Char(OVER_LINE, w_Col);
                    else if (w_Col == DINO_COL && r_Jump != 3'd0)
                        w_Ch = C_DINO_A;
                end
                else
                begin
                    if (r_Over && w_Col >= 4'd13)
                        w_Ch = f_Dig(r_Best_D, w_K13);
                    else if (r_Over && w_Col >= 4'd8)
                        w_Ch = f_Char(DBEST_LINE, w_Col);
                    else if (w_Col == DINO_COL && r_Over)
                        w_Ch = 8'h58;
                    else if (w_Col == DINO_COL && r_Jump == 3'd0)
                        w_Ch = r_Frame ? C_DINO_B : C_DINO_A;
                    else if (r_Cactus[w_Col])
                        w_Ch = C_CACTUS;
                end
            end

        G_TYPE :
            begin
                if (r_Over)
                begin
                    if (!w_Line && w_Col == 4'd13)
                        w_Ch = w_Sc2;
                    else if (!w_Line && w_Col == 4'd14)
                        w_Ch = w_Sc1;
                    else if (!w_Line && w_Col == 4'd15)
                        w_Ch = w_Sc0;
                    else if (w_Line && w_In5)
                        w_Ch = f_Dig(r_Best_T, w_K5);
                    else
                        w_Ch = w_Line ? f_Char(BEST_LINE, w_Col) : f_Char(OVER_LINE, w_Col);
                end
                else if (!w_Line)
                begin
                    if (w_Col == 4'd6)
                        w_Ch = w_Sc2;
                    else if (w_Col == 4'd7)
                        w_Ch = w_Sc1;
                    else if (w_Col == 4'd8)
                        w_Ch = w_Sc0;
                    else
                        w_Ch = f_Char(SCORE_LINE, w_Col);
                end
                else if (w_Cell != 5'd0)
                    w_Ch = (w_Col == w_Front) ? {3'b010, w_Cell} : {3'b011, w_Cell};
            end

        G_REACT :
            begin
                case (r_RPh)
                    X_READY : w_Ch = w_Line ? f_Char(RX_PRESS, w_Col)   : f_Char(RX_TITLE, w_Col);
                    X_WAIT  : w_Ch = w_Line ? 8'h20                     : f_Char(RX_WAIT, w_Col);
                    X_GO    : w_Ch = w_Line ? 8'h20                     : f_Char(RX_GO, w_Col);
                    X_FOUL  : w_Ch = w_Line ? f_Char(RETRY_LINE, w_Col) : f_Char(RX_EARLY, w_Col);
                    default :
                        begin
                            if (w_In5)
                                w_Ch = w_Line ? f_Dig(r_Best_R, w_K5) : f_Dig(r_Score, w_K5);
                            else
                                w_Ch = w_Line ? f_Char(BEST_LINE, w_Col) : f_Char(RX_TIME, w_Col);
                        end
                endcase
            end

        G_MENU :
            begin
                if (r_Gap < 4'd2)
                    w_Ch = w_Line ? f_Char(BIG_LINE2, w_Col)  : f_Char(BIG_LINE1, w_Col);
                else
                    w_Ch = w_Line ? f_Char(MENU_LINE2, w_Col) : f_Char(MENU_LINE1, w_Col);
            end

        G_SLOT :
            begin
                if (!w_Line)
                begin
                    case (w_Col)
                        4'd1, 4'd5, 4'd9   : w_Ch = 8'h5B;
                        4'd3, 4'd7, 4'd11  : w_Ch = 8'h5D;
                        4'd2               : w_Ch = {5'd0, r_Reel0};
                        4'd6               : w_Ch = {5'd0, r_Reel1};
                        4'd10              : w_Ch = {5'd0, r_Reel2};
                        default            : w_Ch = 8'h20;
                    endcase
                end
                else
                begin
                    if (w_Col == 4'd5)
                        w_Ch = {4'h3, r_Coin[7:4]};
                    else if (w_Col == 4'd6)
                        w_Ch = {4'h3, r_Coin[3:0]};
                    else if (w_Col >= 4'd8)
                        w_Ch = f_Char8(w_Msg_Line, w_MsgK);
                    else
                        w_Ch = f_Char(COIN_LINE, w_Col);
                end
            end

        default : w_Ch = 8'h20;
        endcase
    end

    reg        w_G_RS;
    reg  [7:0] w_G_DATA;
    always @(*)
    begin
        if (r_Idx == 7'd0)
        begin
            w_G_RS   = 1'b0;
            w_G_DATA = 8'h80;
        end
        else if (r_Idx == 7'd17)
        begin
            w_G_RS   = 1'b0;
            w_G_DATA = 8'hC0;
        end
        else
        begin
            w_G_RS   = 1'b1;
            w_G_DATA = w_Ch;
        end
    end

    task t_Game_Reset;
        begin
            r_Score  <= 12'd0;
            r_Gap    <= 4'd0;
            r_GCnt   <= 9'd0;
            r_Frame  <= 1'b0;
            r_Over   <= 1'b0;
            r_Dirty  <= 1'b1;
            r_Cactus <= 16'd0;
            r_Jump   <= 3'd0;
            r_Let    <= 96'd0;
            r_WAct   <= 1'b0;
            r_WIdx   <= 4'd0;
            r_WPos   <= 3'd0;
            r_RPh    <= X_READY;
            r_RCnt   <= 12'd0;
            r_SPh    <= P_IDLE;
            r_Msg    <= R_SPACE;
            r_Coin   <= 8'h10;
            r_Reel0  <= 3'd0;
            r_Reel1  <= 3'd1;
            r_Reel2  <= 3'd2;
        end
    endtask

    always @(posedge i_Clock or posedge i_Rst)
    begin
        if (i_Rst)
        begin
            r_State    <= S_FUNC_SET;
            r_Mode     <= M_NONE;
            r_Idx      <= 7'd0;
            r_D        <= 1'b1;
            r_C        <= 1'b1;
            r_Next_V   <= 1'b0;
            r_Next     <= 8'h00;
            r_Tick_Cnt <= 9'd0;
            r_RS       <= 1'b0;
            r_RW       <= 1'b1;
            r_DATA     <= 8'h00;
            r_Game     <= G_DINO;
            r_Draw     <= 1'b0;
            r_Score    <= 12'd0;
            r_Gap      <= 4'd0;
            r_GCnt     <= 9'd0;
            r_Frame    <= 1'b0;
            r_Over     <= 1'b0;
            r_Dirty    <= 1'b0;
            r_Cactus   <= 16'd0;
            r_Jump     <= 3'd0;
            r_Let      <= 96'd0;
            r_WAct     <= 1'b0;
            r_WIdx     <= 4'd0;
            r_WPos     <= 3'd0;
            r_RPh      <= X_READY;
            r_RCnt     <= 12'd0;
            r_Best_D   <= 12'd0;
            r_Best_T   <= 12'd0;
            r_Best_R   <= 12'h999;
            r_SPh      <= P_IDLE;
            r_Msg      <= R_SPACE;
            r_Coin     <= 8'h10;
            r_Reel0    <= 3'd0;
            r_Reel1    <= 3'd1;
            r_Reel2    <= 3'd2;
        end
        else if (w_Tick)
        begin
            {r_RS, r_RW, r_DATA} <= {2'b01, 8'h00};

            if (r_Mode != M_NONE && !w_Mode_Due)
                r_Tick_Cnt <= r_Tick_Cnt + 1'b1;

            case (r_State)
            S_FUNC_SET :
                begin
                    {r_RS, r_RW, r_DATA} <= {2'b00, 8'h38};
                    r_State <= S_ENTRY_MODE;
                end

            S_ENTRY_MODE :
                begin
                    {r_RS, r_RW, r_DATA} <= {2'b00, 8'h06};
                    r_Idx   <= 7'd0;
                    r_D     <= 1'b1;
                    r_C     <= 1'b1;
                    r_State <= S_MSG;
                end

            S_MSG :
                begin
                    if (r_Idx == 7'd0)
                        {r_RS, r_RW, r_DATA} <= {2'b00, f_Disp(r_D, r_C)};
                    else if (r_Idx == 7'd1)
                        {r_RS, r_RW, r_DATA} <= {2'b00, 8'h01};
                    else if (r_Idx == 7'd2)
                        {r_RS, r_RW, r_DATA} <= {2'b00, 8'h80};
                    else if (r_Idx <= 7'd18)
                        {r_RS, r_RW, r_DATA} <= {2'b10, f_Char(ID_LINE1, r_Idx - 7'd3)};
                    else if (r_Idx == 7'd19)
                        {r_RS, r_RW, r_DATA} <= {2'b00, 8'hC0};
                    else
                        {r_RS, r_RW, r_DATA} <= {2'b10, f_Char(ID_LINE2, r_Idx - 7'd20)};

                    if (r_Idx == 7'd35)
                    begin
                        r_State    <= S_RUN;
                        r_Mode     <= M_NONE;
                        r_Tick_Cnt <= 9'd0;
                    end
                    else
                        r_Idx <= r_Idx + 1'b1;
                end

            S_RUN :
                begin
                    if (r_Next_V)
                    begin
                        {r_RS, r_RW, r_DATA} <= {2'b00, r_Next};
                        r_Next_V <= 1'b0;
                    end
                    else if (r_Full)
                    begin
                        if (r_Buf >= 8'h20 && r_Buf <= 8'h7D)
                            {r_RS, r_RW, r_DATA} <= {2'b10, r_Buf};
                        else
                        begin
                            case (r_Buf)
                            K_ENTER :
                                {r_RS, r_RW, r_DATA} <= {2'b00, 8'hC0};
                            K_BS, K_DEL :
                                {r_RS, r_RW, r_DATA} <= {2'b00, 8'h10};
                            K_CTRL_A :
                                {r_RS, r_RW, r_DATA} <= {2'b00, 8'h02};
                            K_CTRL_C :
                                begin
                                    {r_RS, r_RW, r_DATA} <= {2'b00, 8'h01};
                                    r_Mode   <= M_NONE;
                                    r_D      <= 1'b1;
                                    r_C      <= 1'b1;
                                    r_Next   <= f_Disp(1'b1, 1'b1);
                                    r_Next_V <= 1'b1;
                                end
                            K_CTRL_N :
                                begin
                                    {r_RS, r_RW, r_DATA} <= {2'b00, f_Disp(r_D, 1'b0)};
                                    r_C <= 1'b0;
                                end
                            K_CTRL_U :
                                begin
                                    {r_RS, r_RW, r_DATA} <= {2'b00, f_Disp(1'b1, 1'b1)};
                                    r_Mode <= M_NONE;
                                    r_D    <= 1'b1;
                                    r_C    <= 1'b1;
                                end
                            K_CTRL_F :
                                begin
                                    {r_RS, r_RW, r_DATA} <= {2'b00, f_Disp(1'b0, r_C)};
                                    r_Mode <= M_NONE;
                                    r_D    <= 1'b0;
                                end
                            K_CTRL_B :
                                begin
                                    {r_RS, r_RW, r_DATA} <= {2'b00, f_Disp(1'b1, 1'b0)};
                                    r_Mode     <= M_BLINK;
                                    r_D        <= 1'b1;
                                    r_C        <= 1'b0;
                                    r_Tick_Cnt <= 9'd0;
                                end
                            K_ESC :
                                begin
                                    {r_RS, r_RW, r_DATA} <= {2'b00, f_Disp(1'b1, r_C)};
                                    r_Mode <= M_NONE;
                                    r_D    <= 1'b1;
                                end
                            K_CTRL_R :
                                begin
                                    {r_RS, r_RW, r_DATA} <= {2'b00, f_Disp(1'b1, 1'b0)};
                                    r_Mode     <= M_SHR;
                                    r_D        <= 1'b1;
                                    r_C        <= 1'b0;
                                    r_Tick_Cnt <= 9'd0;
                                end
                            K_CTRL_L :
                                begin
                                    {r_RS, r_RW, r_DATA} <= {2'b00, f_Disp(1'b1, 1'b0)};
                                    r_Mode     <= M_SHL;
                                    r_D        <= 1'b1;
                                    r_C        <= 1'b0;
                                    r_Tick_Cnt <= 9'd0;
                                end
                            K_CTRL_G :
                                begin
                                    r_Mode  <= M_NONE;
                                    r_D     <= 1'b1;
                                    r_C     <= 1'b0;
                                    r_Idx   <= 7'd0;
                                    r_Game  <= G_MENU;
                                    r_State <= S_GAME_INIT;
                                end
                            default : ;
                            endcase
                        end
                    end
                    else if (w_Mode_Due)
                    begin
                        r_Tick_Cnt <= 9'd0;
                        case (r_Mode)
                        M_BLINK :
                            begin
                                {r_RS, r_RW, r_DATA} <= {2'b00, f_Disp(~r_D, 1'b0)};
                                r_D <= ~r_D;
                            end
                        M_SHR :
                            {r_RS, r_RW, r_DATA} <= {2'b00, 8'h1C};
                        M_SHL :
                            {r_RS, r_RW, r_DATA} <= {2'b00, 8'h18};
                        default : ;
                        endcase
                    end
                end

            S_GAME_INIT :
                begin
                    if (w_Key_ESC && r_Game != G_MENU)
                    begin
                        r_Game  <= G_MENU;
                        r_Idx   <= 7'd0;
                        r_State <= S_GAME_INIT;
                    end
                    else if (w_Key_ESC)
                    begin
                        {r_RS, r_RW, r_DATA} <= {2'b00, 8'h01};
                        r_C      <= 1'b1;
                        r_Next   <= f_Disp(1'b1, 1'b1);
                        r_Next_V <= 1'b1;
                        r_State  <= S_RUN;
                    end
                    else
                    begin
                        if (r_Idx == 7'd0)
                            {r_RS, r_RW, r_DATA} <= {2'b00, f_Disp(1'b1, 1'b0)};
                        else if (r_Idx == 7'd1)
                            {r_RS, r_RW, r_DATA} <= {2'b00, 8'h01};
                        else if (r_Idx == 7'd2)
                            {r_RS, r_RW, r_DATA} <= {2'b00, 8'h40};
                        else
                            {r_RS, r_RW, r_DATA} <= {2'b10, f_Pat(r_Game, r_Idx - 7'd3)};

                        if (r_Idx == 7'd66)
                        begin
                            t_Game_Reset;
                            r_Draw  <= 1'b0;
                            r_State <= S_GAME;
                        end
                        else
                            r_Idx <= r_Idx + 1'b1;
                    end
                end

            S_GAME :
                begin
                    if (w_Key_ESC && r_Game != G_MENU)
                    begin
                        r_Game  <= G_MENU;
                        r_Idx   <= 7'd0;
                        r_State <= S_GAME_INIT;
                    end
                    else if (w_Key_ESC)
                    begin
                        {r_RS, r_RW, r_DATA} <= {2'b00, 8'h01};
                        r_C      <= 1'b1;
                        r_Next   <= f_Disp(1'b1, 1'b1);
                        r_Next_V <= 1'b1;
                        r_State  <= S_RUN;
                    end
                    else
                    begin
                        if (r_Draw)
                        begin
                            {r_RS, r_RW, r_DATA} <= {w_G_RS, 1'b0, w_G_DATA};
                            if (r_Idx == 7'd33)
                                r_Draw <= 1'b0;
                            else
                                r_Idx <= r_Idx + 1'b1;
                        end
                        else if (r_Dirty)
                        begin
                            r_Draw  <= 1'b1;
                            r_Dirty <= 1'b0;
                            r_Idx   <= 7'd0;
                        end

                        r_GCnt <= w_Step ? 9'd0 : (r_GCnt + 1'b1);

                        if (r_Game == G_DINO && r_Score > r_Best_D)
                            r_Best_D <= r_Score;
                        if (r_Game == G_TYPE && r_Score > r_Best_T)
                            r_Best_T <= r_Score;

                        case (r_Game)
                        G_DINO :
                            begin
                                if (r_Over)
                                begin
                                    if (w_Key_Space)
                                        t_Game_Reset;
                                end
                                else if (w_Step)
                                begin
                                    r_Cactus <= w_Cactus_Nxt;
                                    r_Jump   <= w_Jump_Nxt;
                                    r_Frame  <= ~r_Frame;
                                    r_Gap    <= w_Spawn ? 4'd0 : ((r_Gap == 4'd15) ? 4'd15 : r_Gap + 1'b1);
                                    r_Over   <= w_Hit;
                                    r_Dirty  <= 1'b1;
                                    if (r_Cactus[DINO_COL])
                                        r_Score <= f_Inc(r_Score);
                                end
                                else if (w_Jump_Key)
                                begin
                                    r_Jump  <= JUMP_STEPS;
                                    r_Dirty <= 1'b1;
                                end
                            end

                        G_TYPE :
                            begin
                                if (r_Over)
                                begin
                                    if (w_Key_Space)
                                        t_Game_Reset;
                                end
                                else
                                begin
                                    if (w_Type_Hit)
                                    begin
                                        r_Let   <= w_Let_K;
                                        r_Dirty <= 1'b1;
                                        if (w_Front_E)
                                            r_Score <= f_Inc(r_Score);
                                    end

                                    if (w_Step)
                                    begin
                                        r_Let   <= {w_New_Cell, w_Let_K[95:6]};
                                        r_Over  <= (w_Let_K[10:6] != 5'd0);
                                        r_Dirty <= 1'b1;
                                        if (w_WEmit)
                                        begin
                                            if (w_WLast)
                                            begin
                                                r_WAct <= 1'b0;
                                                r_Gap  <= 4'd0;
                                            end
                                            else
                                                r_WPos <= r_WPos + 1'b1;
                                        end
                                        else if (r_Gap >= TYPE_GAP - 1'b1)
                                        begin
                                            r_WAct <= 1'b1;
                                            r_WIdx <= r_LFSR[3:0];
                                            r_WPos <= 3'd0;
                                        end
                                        else
                                            r_Gap <= r_Gap + 1'b1;
                                    end
                                end
                            end

                        G_REACT :
                            begin
                                case (r_RPh)
                                X_READY :
                                    begin
                                        if (w_Key_Space)
                                        begin
                                            r_RPh   <= X_WAIT;
                                            r_RCnt  <= w_RWait;
                                            r_Dirty <= 1'b1;
                                        end
                                    end
                                X_WAIT :
                                    begin
                                        if (r_Full)
                                        begin
                                            r_RPh   <= X_FOUL;
                                            r_Dirty <= 1'b1;
                                        end
                                        else if (r_RCnt == 12'd0)
                                        begin
                                            r_RPh   <= X_GO;
                                            r_Score <= 12'd0;
                                            r_Dirty <= 1'b1;
                                        end
                                        else
                                            r_RCnt <= r_RCnt - 1'b1;
                                    end
                                X_GO :
                                    begin
                                        if (r_Full || r_Score >= 12'h998)
                                        begin
                                            r_RPh   <= X_RESULT;
                                            r_Dirty <= 1'b1;
                                        end
                                        else if (!r_Dirty && (!r_Draw || r_Idx > 7'd3))
                                            r_Score <= f_Inc(f_Inc(r_Score));
                                    end
                                default :
                                    begin
                                        if (r_RPh == X_RESULT && r_Score < r_Best_R)
                                        begin
                                            r_Best_R <= r_Score;
                                            r_Dirty  <= 1'b1;
                                        end
                                        if (w_Key_Space)
                                        begin
                                            r_RPh   <= X_WAIT;
                                            r_RCnt  <= w_RWait;
                                            r_Dirty <= 1'b1;
                                        end
                                    end
                                endcase
                            end

                        G_MENU :
                            begin
                                if (w_Key_Num)
                                begin
                                    case (r_Buf)
                                        8'h31   : r_Game <= G_DINO;
                                        8'h32   : r_Game <= G_TYPE;
                                        8'h33   : r_Game <= G_SLOT;
                                        default : r_Game <= G_REACT;
                                    endcase
                                    r_Idx   <= 7'd0;
                                    r_State <= S_GAME_INIT;
                                end
                                else if (w_Step)
                                begin
                                    r_Gap   <= (r_Gap == 4'd5) ? 4'd0 : (r_Gap + 1'b1);
                                    r_Dirty <= 1'b1;
                                end
                            end

                        G_SLOT :
                            begin
                                if (r_SPh == P_IDLE)
                                begin
                                    if (w_Key_Space)
                                    begin
                                        if (r_Over)
                                            t_Game_Reset;
                                        else
                                        begin
                                            r_Coin  <= f_Coin_Dec(r_Coin);
                                            r_SPh   <= P_SPIN3;
                                            r_Msg   <= R_STOP;
                                            r_Reel0 <= f_Mod6(r_LFSR[2:0]);
                                            r_Reel1 <= f_Mod6(r_LFSR[5:3]);
                                            r_Reel2 <= f_Mod6(r_LFSR[8:6]);
                                            r_GCnt  <= 9'd0;
                                            r_Dirty <= 1'b1;
                                        end
                                    end
                                end
                                else if (w_Key_Space)
                                begin
                                    r_Dirty <= 1'b1;
                                    if (r_SPh == P_SPIN1)
                                    begin
                                        r_SPh <= P_IDLE;
                                        if (w_Jack)
                                        begin
                                            r_Coin <= f_Coin_Add10(r_Coin);
                                            r_Msg  <= R_JACK;
                                        end
                                        else if (w_Pair)
                                        begin
                                            r_Coin <= f_Coin_Add2(r_Coin);
                                            r_Msg  <= R_NICE;
                                        end
                                        else if (r_Coin == 8'h00)
                                        begin
                                            r_Over <= 1'b1;
                                            r_Msg  <= R_OVER;
                                        end
                                        else
                                            r_Msg <= R_MISS;
                                    end
                                    else
                                        r_SPh <= r_SPh + 1'b1;
                                end
                                else if (w_Step)
                                begin
                                    r_Dirty <= 1'b1;
                                    if (r_SPh == P_SPIN3)
                                        r_Reel0 <= f_Up6(r_Reel0);
                                    if (r_SPh != P_SPIN1)
                                        r_Reel1 <= f_Dn6(r_Reel1);
                                    r_Reel2 <= f_Up6(r_Reel2);
                                end
                            end

                        default : ;
                        endcase
                    end
                end

            default :
                r_State <= S_FUNC_SET;
            endcase
        end
    end

    wire w_Beep_Start = w_Tick && (r_State == S_GAME) && (r_Game == G_DINO) &&
                        !w_Key_ESC && w_Jump_Key;

    always @(posedge i_Clock or posedge i_Rst)
    begin
        if (i_Rst)
        begin
            r_Beep  <= 6'd0;
            r_Tone  <= 15'd0;
            r_Piezo <= 1'b0;
        end
        else
        begin
            if (w_Beep_Start)
                r_Beep <= BEEP_TICKS;
            else if (w_Tick && r_Beep != 6'd0)
                r_Beep <= r_Beep - 1'b1;

            if (r_Beep == 6'd0)
            begin
                r_Tone  <= 15'd0;
                r_Piezo <= 1'b0;
            end
            else if (r_Tone >= TONE_DIV - 1)
            begin
                r_Tone  <= 15'd0;
                r_Piezo <= ~r_Piezo;
            end
            else
                r_Tone <= r_Tone + 1'b1;
        end
    end

    assign piezo    = r_Piezo;
    assign lcd_rs   = r_RS;
    assign lcd_rw   = r_RW;
    assign lcd_data = r_DATA;

endmodule
