# WHAT THIS PULL REQUEST ENTAILS;

## Changed Proc or function cases to camelCase (Nim naming conventions): 
Current function were in Pascal Case, they've being renamed to camelCase

## Added convenience procs to make use of this library easier and faster to type: 
Instead of manually creating a context through to finalizing it, helper procs have being added to make is easier and useful for one time hashes, minimizing lines of code to write just to hash a word in md4.

**Here are those procs (Nim MD5 library Inspired)**
1. `toMD4(data: string)` = Accepts the value or data to hash and return results to string
2. `computeMD4(data: string)` = Accepts value or data, hashes it and return results in array of bytes
3. `$(hashed: array[16, byte])` = Convert the array of bytes to string

**How To Use These Procs**
```nim
  toMD4("hello") #returns results in string
  let hashed = computeMD4("hello") #returns results in MD4Digest(array[16, byte])
  #convert computeMD4 results to string by using "$"
  $hashed # now a string

```

## Conversion from bytes [MD4Digest]: 
**Conversion to string was so much to call so a helper function was created** 
 
 **current**: `map(result_array, proc(x: byte): string = toLowerAscii(toHex(x))).join`
 
 **replacement**: a proc has being created, just prefix **$** to the [MD4Digests] results variable.


## Exception Handling:
Re-finalizing will throw and error as well as update-after-final