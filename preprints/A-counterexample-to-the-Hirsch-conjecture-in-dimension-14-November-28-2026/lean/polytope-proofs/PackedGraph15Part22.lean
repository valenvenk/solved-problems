import Answer15Data
import Compressed15
import CompressedCheck
namespace PackedGraph15
open Inc Landmark Answer15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem r45056_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45056 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45120_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45120 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45056_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 45056 128 := append r45056_64 r45120_64
theorem r45184_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45184 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45248_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45248 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45184_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 45184 128 := append r45184_64 r45248_64
theorem r45056_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 45056 256 := append r45056_128 r45184_128
theorem r45312_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45312 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45376_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45376 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45312_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 45312 128 := append r45312_64 r45376_64
theorem r45440_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45440 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45504_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45504 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45440_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 45440 128 := append r45440_64 r45504_64
theorem r45312_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 45312 256 := append r45312_128 r45440_128
theorem r45056_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 45056 512 := append r45056_256 r45312_256
theorem r45568_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45568 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45632_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45632 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45568_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 45568 128 := append r45568_64 r45632_64
theorem r45696_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45696 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45760_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45760 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45696_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 45696 128 := append r45696_64 r45760_64
theorem r45568_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 45568 256 := append r45568_128 r45696_128
theorem r45824_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45824 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45888_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45888 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45824_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 45824 128 := append r45824_64 r45888_64
theorem r45952_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 45952 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46016_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46016 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r45952_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 45952 128 := append r45952_64 r46016_64
theorem r45824_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 45824 256 := append r45824_128 r45952_128
theorem r45568_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 45568 512 := append r45568_256 r45824_256
theorem r45056_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 45056 1024 := append r45056_512 r45568_512
theorem r46080_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46080 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46144_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46144 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46080_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 46080 128 := append r46080_64 r46144_64
theorem r46208_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46208 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46272_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46272 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46208_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 46208 128 := append r46208_64 r46272_64
theorem r46080_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 46080 256 := append r46080_128 r46208_128
theorem r46336_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46336 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46400_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46400 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46336_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 46336 128 := append r46336_64 r46400_64
theorem r46464_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46464 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46528_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46528 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46464_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 46464 128 := append r46464_64 r46528_64
theorem r46336_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 46336 256 := append r46336_128 r46464_128
theorem r46080_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 46080 512 := append r46080_256 r46336_256
theorem r46592_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46592 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46656_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46656 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46592_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 46592 128 := append r46592_64 r46656_64
theorem r46720_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46720 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46784_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46784 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46720_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 46720 128 := append r46720_64 r46784_64
theorem r46592_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 46592 256 := append r46592_128 r46720_128
theorem r46848_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46848 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46912_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46912 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46848_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 46848 128 := append r46848_64 r46912_64
theorem r46976_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 46976 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r47040_64 : Block (packedOK Compressed15.atV Data15.table z pairs) 47040 64 := decide_part _ _ _ _ _ _ (by decide +kernel)
theorem r46976_128 : Block (packedOK Compressed15.atV Data15.table z pairs) 46976 128 := append r46976_64 r47040_64
theorem r46848_256 : Block (packedOK Compressed15.atV Data15.table z pairs) 46848 256 := append r46848_128 r46976_128
theorem r46592_512 : Block (packedOK Compressed15.atV Data15.table z pairs) 46592 512 := append r46592_256 r46848_256
theorem r46080_1024 : Block (packedOK Compressed15.atV Data15.table z pairs) 46080 1024 := append r46080_512 r46592_512
theorem r45056_2048 : Block (packedOK Compressed15.atV Data15.table z pairs) 45056 2048 := append r45056_1024 r46080_1024
end PackedGraph15
