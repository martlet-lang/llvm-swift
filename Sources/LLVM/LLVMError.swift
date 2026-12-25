public struct LLVMError: Hashable, Error {

  public let message: String

  @inlinable
  internal init(_rawMessage: UnsafeMutablePointer<CChar>) {
    self.message = unsafe String(cString: _rawMessage)
  }
}

extension LLVMError: CustomStringConvertible {

  @inlinable
  public var description: String { message }
}

extension LLVMError: CustomDebugStringConvertible {

  @inlinable
  public var debugDescription: String { "LLVM.LLVMError(message: \(message.debugDescription))" }
}
