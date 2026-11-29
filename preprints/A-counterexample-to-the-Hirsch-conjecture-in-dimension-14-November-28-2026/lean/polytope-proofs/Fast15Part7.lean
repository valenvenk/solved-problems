import FastSound15
open Inc
namespace D15Inc.Part7
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem b43008_256 : Block Fast15.ok 43008 256 := block_of_test _ _ _ (by decide +kernel)
theorem b43264_256 : Block Fast15.ok 43264 256 := block_of_test _ _ _ (by decide +kernel)
theorem b43008_512 : Block Fast15.ok 43008 512 := append b43008_256 b43264_256
theorem b43520_256 : Block Fast15.ok 43520 256 := block_of_test _ _ _ (by decide +kernel)
theorem b43776_256 : Block Fast15.ok 43776 256 := block_of_test _ _ _ (by decide +kernel)
theorem b44032_256 : Block Fast15.ok 44032 256 := block_of_test _ _ _ (by decide +kernel)
theorem b43776_512 : Block Fast15.ok 43776 512 := append b43776_256 b44032_256
theorem b43520_768 : Block Fast15.ok 43520 768 := append b43520_256 b43776_512
theorem b43008_1280 : Block Fast15.ok 43008 1280 := append b43008_512 b43520_768
theorem b44288_256 : Block Fast15.ok 44288 256 := block_of_test _ _ _ (by decide +kernel)
theorem b44544_256 : Block Fast15.ok 44544 256 := block_of_test _ _ _ (by decide +kernel)
theorem b44800_256 : Block Fast15.ok 44800 256 := block_of_test _ _ _ (by decide +kernel)
theorem b44544_512 : Block Fast15.ok 44544 512 := append b44544_256 b44800_256
theorem b44288_768 : Block Fast15.ok 44288 768 := append b44288_256 b44544_512
theorem b45056_256 : Block Fast15.ok 45056 256 := block_of_test _ _ _ (by decide +kernel)
theorem b45312_256 : Block Fast15.ok 45312 256 := block_of_test _ _ _ (by decide +kernel)
theorem b45568_256 : Block Fast15.ok 45568 256 := block_of_test _ _ _ (by decide +kernel)
theorem b45312_512 : Block Fast15.ok 45312 512 := append b45312_256 b45568_256
theorem b45056_768 : Block Fast15.ok 45056 768 := append b45056_256 b45312_512
theorem b44288_1536 : Block Fast15.ok 44288 1536 := append b44288_768 b45056_768
theorem b43008_2816 : Block Fast15.ok 43008 2816 := append b43008_1280 b44288_1536
theorem b45824_256 : Block Fast15.ok 45824 256 := block_of_test _ _ _ (by decide +kernel)
theorem b46080_256 : Block Fast15.ok 46080 256 := block_of_test _ _ _ (by decide +kernel)
theorem b46336_256 : Block Fast15.ok 46336 256 := block_of_test _ _ _ (by decide +kernel)
theorem b46080_512 : Block Fast15.ok 46080 512 := append b46080_256 b46336_256
theorem b45824_768 : Block Fast15.ok 45824 768 := append b45824_256 b46080_512
theorem b46592_256 : Block Fast15.ok 46592 256 := block_of_test _ _ _ (by decide +kernel)
theorem b46848_256 : Block Fast15.ok 46848 256 := block_of_test _ _ _ (by decide +kernel)
theorem b47104_256 : Block Fast15.ok 47104 256 := block_of_test _ _ _ (by decide +kernel)
theorem b46848_512 : Block Fast15.ok 46848 512 := append b46848_256 b47104_256
theorem b46592_768 : Block Fast15.ok 46592 768 := append b46592_256 b46848_512
theorem b45824_1536 : Block Fast15.ok 45824 1536 := append b45824_768 b46592_768
theorem b47360_256 : Block Fast15.ok 47360 256 := block_of_test _ _ _ (by decide +kernel)
theorem b47616_256 : Block Fast15.ok 47616 256 := block_of_test _ _ _ (by decide +kernel)
theorem b47872_256 : Block Fast15.ok 47872 256 := block_of_test _ _ _ (by decide +kernel)
theorem b47616_512 : Block Fast15.ok 47616 512 := append b47616_256 b47872_256
theorem b47360_768 : Block Fast15.ok 47360 768 := append b47360_256 b47616_512
theorem b48128_256 : Block Fast15.ok 48128 256 := block_of_test _ _ _ (by decide +kernel)
theorem b48384_256 : Block Fast15.ok 48384 256 := block_of_test _ _ _ (by decide +kernel)
theorem b48640_256 : Block Fast15.ok 48640 256 := block_of_test _ _ _ (by decide +kernel)
theorem b48896_160 : Block Fast15.ok 48896 160 := block_of_test _ _ _ (by decide +kernel)
theorem b48640_416 : Block Fast15.ok 48640 416 := append b48640_256 b48896_160
theorem b48384_672 : Block Fast15.ok 48384 672 := append b48384_256 b48640_416
theorem b48128_928 : Block Fast15.ok 48128 928 := append b48128_256 b48384_672
theorem b47360_1696 : Block Fast15.ok 47360 1696 := append b47360_768 b48128_928
theorem b45824_3232 : Block Fast15.ok 45824 3232 := append b45824_1536 b47360_1696
theorem b43008_6048 : Block Fast15.ok 43008 6048 := append b43008_2816 b45824_3232
end D15Inc.Part7
