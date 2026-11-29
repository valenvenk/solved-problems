import Answer14Data
import Compressed14
import CompressedCheck
namespace PackedGraph14
open Inc Landmark Answer14
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r14336_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 14336 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14400_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 14400 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14336_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 14336 128 := append r14336_64 r14400_64
theorem r14464_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 14464 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14528_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 14528 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14464_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 14464 128 := append r14464_64 r14528_64
theorem r14336_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 14336 256 := append r14336_128 r14464_128
theorem r14592_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 14592 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14656_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 14656 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14592_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 14592 128 := append r14592_64 r14656_64
theorem r14720_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 14720 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14784_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 14784 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14720_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 14720 128 := append r14720_64 r14784_64
theorem r14592_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 14592 256 := append r14592_128 r14720_128
theorem r14336_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 14336 512 := append r14336_256 r14592_256
theorem r14848_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 14848 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14912_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 14912 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14848_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 14848 128 := append r14848_64 r14912_64
theorem r14976_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 14976 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15040_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15040 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r14976_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 14976 128 := append r14976_64 r15040_64
theorem r14848_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 14848 256 := append r14848_128 r14976_128
theorem r15104_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15104 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15168_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15168 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15104_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 15104 128 := append r15104_64 r15168_64
theorem r15232_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15232 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15296_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15296 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15232_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 15232 128 := append r15232_64 r15296_64
theorem r15104_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 15104 256 := append r15104_128 r15232_128
theorem r14848_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 14848 512 := append r14848_256 r15104_256
theorem r14336_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 14336 1024 := append r14336_512 r14848_512
theorem r15360_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15360 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15424_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15424 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15360_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 15360 128 := append r15360_64 r15424_64
theorem r15488_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15488 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15552_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15552 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15488_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 15488 128 := append r15488_64 r15552_64
theorem r15360_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 15360 256 := append r15360_128 r15488_128
theorem r15616_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15616 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15680_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15680 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15616_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 15616 128 := append r15616_64 r15680_64
theorem r15744_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15744 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15808_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15808 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15744_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 15744 128 := append r15744_64 r15808_64
theorem r15616_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 15616 256 := append r15616_128 r15744_128
theorem r15360_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 15360 512 := append r15360_256 r15616_256
theorem r15872_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15872 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15936_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 15936 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r15872_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 15872 128 := append r15872_64 r15936_64
theorem r16000_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16000 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16064_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16064 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16000_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 16000 128 := append r16000_64 r16064_64
theorem r15872_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 15872 256 := append r15872_128 r16000_128
theorem r16128_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16128 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16192_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16192 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16128_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 16128 128 := append r16128_64 r16192_64
theorem r16256_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16256 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16320_64 : Block (packedOK Compressed14.atV Data14.table z pairs) 16320 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r16256_128 : Block (packedOK Compressed14.atV Data14.table z pairs) 16256 128 := append r16256_64 r16320_64
theorem r16128_256 : Block (packedOK Compressed14.atV Data14.table z pairs) 16128 256 := append r16128_128 r16256_128
theorem r15872_512 : Block (packedOK Compressed14.atV Data14.table z pairs) 15872 512 := append r15872_256 r16128_256
theorem r15360_1024 : Block (packedOK Compressed14.atV Data14.table z pairs) 15360 1024 := append r15360_512 r15872_512
theorem r14336_2048 : Block (packedOK Compressed14.atV Data14.table z pairs) 14336 2048 := append r14336_1024 r15360_1024
end PackedGraph14
