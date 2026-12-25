import LLVMC

@inlinable
public var llvmDefaultTargetTriple: String {
  let rawMessage = unsafe LLVMGetDefaultTargetTriple() as UnsafeMutablePointer<CChar>
  defer {
    unsafe LLVMDisposeMessage(rawMessage)
  }
  return unsafe String(cString: rawMessage)
}
