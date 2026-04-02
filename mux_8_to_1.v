// -----------------------------------------------------------------------------
// 模組名稱：mux_8_to_1
// 功能說明：8 對 1 多工器（Multiplexer）
// 設計概念：
//   1. 共有 8 路 1-bit 輸入（i0 ~ i7）。
//   2. 使用 3-bit 選擇訊號 sel 決定輸出 y 連到哪一路輸入。
//   3. 本模組採用組合邏輯設計，輸入或選擇線改變時，輸出立即更新。
// -----------------------------------------------------------------------------
module mux_8_to_1 (
	// 8 路資料輸入端（每一路皆為 1 bit）
	input  wire i0,
	input  wire i1,
	input  wire i2,
	input  wire i3,
	input  wire i4,
	input  wire i5,
	input  wire i6,
	input  wire i7,

	// 3-bit 選擇端：可表示 0~7，共 8 種選擇狀態
	input  wire [2:0] sel,

	// 多工器輸出端（1 bit）
	output reg  y
);

// 組合邏輯區塊：
// 使用 always @(*) 表示敏感度清單自動涵蓋所有右值訊號，
// 可避免遺漏訊號造成模擬與綜合結果不一致。
always @(*) begin
	// 依據 sel 的值，將對應輸入指派到輸出 y
	case (sel)
		// sel = 0 時，輸出 i0
		3'b000: y = i0;
		// sel = 1 時，輸出 i1
		3'b001: y = i1;
		// sel = 2 時，輸出 i2
		3'b010: y = i2;
		// sel = 3 時，輸出 i3
		3'b011: y = i3;
		// sel = 4 時，輸出 i4
		3'b100: y = i4;
		// sel = 5 時，輸出 i5
		3'b101: y = i5;
		// sel = 6 時，輸出 i6
		3'b110: y = i6;
		// sel = 7 時，輸出 i7
		3'b111: y = i7;

		// 預設分支：
		// 在理論上 3-bit sel 已完整覆蓋 000~111，
		// 仍保留 default 可提升程式健壯性，避免未知狀態傳遞。
		default: y = 1'b0;
	endcase
end

endmodule
