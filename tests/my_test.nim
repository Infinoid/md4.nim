import md4, std/[strutils, sequtils]


let word = "hello"

#test buffer mode
var digest = newMD4()
digest.update(word)
digest.final()
let result_hexstr = map(result_array, proc(x: byte): string = toLowerAscii(toHex(x))).join

let res_hexStr = getMD4(word)

let boole = if res_hexStr == result_hexstr: true else: false
echo "RESULTS =  ", boole
