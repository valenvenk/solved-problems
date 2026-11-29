import Answer14Data
import Compressed14
import CompressedCheck
namespace PackedGraph14
open Inc Landmark Answer14
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r22528_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22528 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22592_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22592 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22528_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 22528 128 := append r22528_64 r22592_64
theorem r22656_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22656 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22720_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22720 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22656_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 22656 128 := append r22656_64 r22720_64
theorem r22528_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 22528 256 := append r22528_128 r22656_128
theorem r22784_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22784 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22848_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22848 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22784_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 22784 128 := append r22784_64 r22848_64
theorem r22912_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22912 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22976_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 22976 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r22912_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 22912 128 := append r22912_64 r22976_64
theorem r22784_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 22784 256 := append r22784_128 r22912_128
theorem r22528_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 22528 512 := append r22528_256 r22784_256
theorem r23040_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23040 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23104_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23104 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23040_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 23040 128 := append r23040_64 r23104_64
theorem r23168_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23168 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23232_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23232 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23168_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 23168 128 := append r23168_64 r23232_64
theorem r23040_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 23040 256 := append r23040_128 r23168_128
theorem r23296_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23296 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23360_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23360 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23296_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 23296 128 := append r23296_64 r23360_64
theorem r23424_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23424 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23488_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23488 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23424_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 23424 128 := append r23424_64 r23488_64
theorem r23296_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 23296 256 := append r23296_128 r23424_128
theorem r23040_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 23040 512 := append r23040_256 r23296_256
theorem r22528_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 22528 1024 := append r22528_512 r23040_512
theorem r23552_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23552 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23616_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23616 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23552_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 23552 128 := append r23552_64 r23616_64
theorem r23680_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23680 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23744_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23744 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23680_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 23680 128 := append r23680_64 r23744_64
theorem r23552_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 23552 256 := append r23552_128 r23680_128
theorem r23808_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23808 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23872_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23872 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23808_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 23808 128 := append r23808_64 r23872_64
theorem r23936_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 23936 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24000_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24000 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r23936_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 23936 128 := append r23936_64 r24000_64
theorem r23808_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 23808 256 := append r23808_128 r23936_128
theorem r23552_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 23552 512 := append r23552_256 r23808_256
theorem r24064_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24064 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24128_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24128 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24064_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 24064 128 := append r24064_64 r24128_64
theorem r24192_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24192 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24256_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24256 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24192_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 24192 128 := append r24192_64 r24256_64
theorem r24064_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 24064 256 := append r24064_128 r24192_128
theorem r24320_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24320 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24384_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24384 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24320_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 24320 128 := append r24320_64 r24384_64
theorem r24448_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24448 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24512_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 24512 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r24448_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 24448 128 := append r24448_64 r24512_64
theorem r24320_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 24320 256 := append r24320_128 r24448_128
theorem r24064_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 24064 512 := append r24064_256 r24320_256
theorem r23552_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 23552 1024 := append r23552_512 r24064_512
theorem r22528_2048 : Block (packedOK Compressed14.atV Data14.table z pairs) 22528 2048 := append r22528_1024 r23552_1024
end PackedGraph14
