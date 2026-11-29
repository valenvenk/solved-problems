import FastSound15
open Inc
namespace D15Inc.Part3
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b18432_256 : Block Fast15.ok 18432 256 := block_of_test _ _ _ (by decide +kernel)
theorem b18688_256 : Block Fast15.ok 18688 256 := block_of_test _ _ _ (by decide +kernel)
theorem b18944_256 : Block Fast15.ok 18944 256 := block_of_test _ _ _ (by decide +kernel)
theorem b18688_512 : Block Fast15.ok 18688 512 := append b18688_256 b18944_256
theorem b18432_768 : Block Fast15.ok 18432 768 := append b18432_256 b18688_512
theorem b19200_256 : Block Fast15.ok 19200 256 := block_of_test _ _ _ (by decide +kernel)
theorem b19456_256 : Block Fast15.ok 19456 256 := block_of_test _ _ _ (by decide +kernel)
theorem b19712_256 : Block Fast15.ok 19712 256 := block_of_test _ _ _ (by decide +kernel)
theorem b19456_512 : Block Fast15.ok 19456 512 := append b19456_256 b19712_256
theorem b19200_768 : Block Fast15.ok 19200 768 := append b19200_256 b19456_512
theorem b18432_1536 : Block Fast15.ok 18432 1536 := append b18432_768 b19200_768
theorem b19968_256 : Block Fast15.ok 19968 256 := block_of_test _ _ _ (by decide +kernel)
theorem b20224_256 : Block Fast15.ok 20224 256 := block_of_test _ _ _ (by decide +kernel)
theorem b20480_256 : Block Fast15.ok 20480 256 := block_of_test _ _ _ (by decide +kernel)
theorem b20224_512 : Block Fast15.ok 20224 512 := append b20224_256 b20480_256
theorem b19968_768 : Block Fast15.ok 19968 768 := append b19968_256 b20224_512
theorem b20736_256 : Block Fast15.ok 20736 256 := block_of_test _ _ _ (by decide +kernel)
theorem b20992_256 : Block Fast15.ok 20992 256 := block_of_test _ _ _ (by decide +kernel)
theorem b21248_256 : Block Fast15.ok 21248 256 := block_of_test _ _ _ (by decide +kernel)
theorem b20992_512 : Block Fast15.ok 20992 512 := append b20992_256 b21248_256
theorem b20736_768 : Block Fast15.ok 20736 768 := append b20736_256 b20992_512
theorem b19968_1536 : Block Fast15.ok 19968 1536 := append b19968_768 b20736_768
theorem b18432_3072 : Block Fast15.ok 18432 3072 := append b18432_1536 b19968_1536
theorem b21504_256 : Block Fast15.ok 21504 256 := block_of_test _ _ _ (by decide +kernel)
theorem b21760_256 : Block Fast15.ok 21760 256 := block_of_test _ _ _ (by decide +kernel)
theorem b22016_256 : Block Fast15.ok 22016 256 := block_of_test _ _ _ (by decide +kernel)
theorem b21760_512 : Block Fast15.ok 21760 512 := append b21760_256 b22016_256
theorem b21504_768 : Block Fast15.ok 21504 768 := append b21504_256 b21760_512
theorem b22272_256 : Block Fast15.ok 22272 256 := block_of_test _ _ _ (by decide +kernel)
theorem b22528_256 : Block Fast15.ok 22528 256 := block_of_test _ _ _ (by decide +kernel)
theorem b22784_256 : Block Fast15.ok 22784 256 := block_of_test _ _ _ (by decide +kernel)
theorem b22528_512 : Block Fast15.ok 22528 512 := append b22528_256 b22784_256
theorem b22272_768 : Block Fast15.ok 22272 768 := append b22272_256 b22528_512
theorem b21504_1536 : Block Fast15.ok 21504 1536 := append b21504_768 b22272_768
theorem b23040_256 : Block Fast15.ok 23040 256 := block_of_test _ _ _ (by decide +kernel)
theorem b23296_256 : Block Fast15.ok 23296 256 := block_of_test _ _ _ (by decide +kernel)
theorem b23552_256 : Block Fast15.ok 23552 256 := block_of_test _ _ _ (by decide +kernel)
theorem b23296_512 : Block Fast15.ok 23296 512 := append b23296_256 b23552_256
theorem b23040_768 : Block Fast15.ok 23040 768 := append b23040_256 b23296_512
theorem b23808_256 : Block Fast15.ok 23808 256 := block_of_test _ _ _ (by decide +kernel)
theorem b24064_256 : Block Fast15.ok 24064 256 := block_of_test _ _ _ (by decide +kernel)
theorem b24320_256 : Block Fast15.ok 24320 256 := block_of_test _ _ _ (by decide +kernel)
theorem b24064_512 : Block Fast15.ok 24064 512 := append b24064_256 b24320_256
theorem b23808_768 : Block Fast15.ok 23808 768 := append b23808_256 b24064_512
theorem b23040_1536 : Block Fast15.ok 23040 1536 := append b23040_768 b23808_768
theorem b21504_3072 : Block Fast15.ok 21504 3072 := append b21504_1536 b23040_1536
theorem b18432_6144 : Block Fast15.ok 18432 6144 := append b18432_3072 b21504_3072
end D15Inc.Part3
