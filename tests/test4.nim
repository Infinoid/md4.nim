#Test for new additions here
import unittest
include md4

let testCases: seq[tuple[input: string, hexOutput: string]] = @[
    ("", "31d6cfe0d16ae931b73c59d7e0c089c0"),
    ("a", "bde52cb31de33e46245e05fbdbd6fb24"),
    ("abc", "a448017aaf21d8525fc10ae87aa6729d"),
    ("message digest", "d9130a8164549fe818874806e1c7014b"),
    ("abcdefghijklmnopqrstuvwxyz", "d79e1c308aa5bbcdeea8ed63df412da9"),
    ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789", "043f8582f241db351ce627e153e7f0e4"),
    ("12345678901234567890123456789012345678901234567890123456789012345678901234567890", "e33b4ddc9c38f2199c3e7b164fcc0536"),
]


suite "Convenience Procs":
  test "Bytes (MD4 Digest) To String Conversion":
    #Check if "$" works 
    #This "$" is not the default nim string conversion operator, but a custom proc in md4 library
    #This "$" is an inspiration of the what the nim md5 library uses for MD5Digest to string conversion
    for testCase in testCases:
      var ctx = newMd4()
      ctx.update(testCase.input)
      #string conversion check
      check $ctx.final() == testCase.hexOutput

  test "computeMD4 Proc Output Type":
    #computeMD4() returns an array of bytes
    #let's verify
    check computeMD4("world") is type array[16, byte]
  
  test "computeMD4 Proc Output Validity":  
    #results validity
    for testCase in testCases:
      #since testCasehexOutput is string, lets convert computeMD4 results to string
      check $computeMD4(testCase.input) == testCase.hexOutput

    
  test "toMD4 Proc Output Type":
    #toMD4() returns a string
    check toMD4("hello") is type string

  test "toMD4 Proc Output Validity":
    for testCase in testCases:
      check toMd4(testCase.input) == testCase.hexOutput

suite "Error Propagation":
  test "Throw Error On Update After Finalizing":
    var ctx = newMD4()
    ctx.update("hello")
    discard ctx.final()  #ctx is done 
    #update after finalize [ERROR]
    expect (MD4StateError):
      ctx.update("world")

  test "Throw Error On Re-finalizing":
    var ctx = newMD4()
    ctx.update("hello")
    discard ctx.final()
    #Refinalize [ERROR]
    expect (MD4StateError):
      discard ctx.final()
    

  
