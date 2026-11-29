import Answer14Data
import Compressed14
import CompressedCheck
namespace PackedGraph14
open Inc Landmark Answer14
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r24576_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24576 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24640_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24640 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24576_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 24576 128 := append r24576_64 r24640_64
theorem r24704_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24704 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24768_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24768 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24704_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 24704 128 := append r24704_64 r24768_64
theorem r24576_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 24576 256 := append r24576_128 r24704_128
theorem r24832_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24832 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24896_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24896 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24832_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 24832 128 := append r24832_64 r24896_64
theorem r24960_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24960 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25024_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25024 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24960_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 24960 128 := append r24960_64 r25024_64
theorem r24832_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 24832 256 := append r24832_128 r24960_128
theorem r24576_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 24576 512 := append r24576_256 r24832_256
theorem r25088_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25088 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25152_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25152 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25088_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 25088 128 := append r25088_64 r25152_64
theorem r25216_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25216 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25280_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25280 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25216_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 25216 128 := append r25216_64 r25280_64
theorem r25088_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 25088 256 := append r25088_128 r25216_128
theorem r25344_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25344 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25408_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25408 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25344_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 25344 128 := append r25344_64 r25408_64
theorem r25472_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25472 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25536_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25536 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25472_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 25472 128 := append r25472_64 r25536_64
theorem r25344_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 25344 256 := append r25344_128 r25472_128
theorem r25088_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 25088 512 := append r25088_256 r25344_256
theorem r24576_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 24576 1024 := append r24576_512 r25088_512
theorem r25600_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25600 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25664_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25664 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25600_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 25600 128 := append r25600_64 r25664_64
theorem r25728_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25728 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25792_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25792 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25728_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 25728 128 := append r25728_64 r25792_64
theorem r25600_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 25600 256 := append r25600_128 r25728_128
theorem r25856_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25856 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25920_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25920 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25856_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 25856 128 := append r25856_64 r25920_64
theorem r25984_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 25984 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26048_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26048 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r25984_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 25984 128 := append r25984_64 r26048_64
theorem r25856_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 25856 256 := append r25856_128 r25984_128
theorem r25600_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 25600 512 := append r25600_256 r25856_256
theorem r26112_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26112 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26176_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26176 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26112_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 26112 128 := append r26112_64 r26176_64
theorem r26240_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26240 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26304_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26304 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26240_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 26240 128 := append r26240_64 r26304_64
theorem r26112_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 26112 256 := append r26112_128 r26240_128
theorem r26368_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26368 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26432_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26432 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26368_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 26368 128 := append r26368_64 r26432_64
theorem r26496_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26496 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26560_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 26560 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r26496_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 26496 128 := append r26496_64 r26560_64
theorem r26368_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 26368 256 := append r26368_128 r26496_128
theorem r26112_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 26112 512 := append r26112_256 r26368_256
theorem r25600_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 25600 1024 := append r25600_512 r26112_512
theorem r24576_2048 : Block (packedOK Compressed14.atV Data14.table z pairs) 24576 2048 := append r24576_1024 r25600_1024
end PackedGraph14
