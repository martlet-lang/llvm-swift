import LLVMC

@safe public struct LLVMTarget {

  @usableFromInline
  internal let _rawTarget: LLVMTargetRef

  @inlinable
  public init(from triple: String) throws(LLVMError) {
    precondition(
      !triple.contains("\0"), "Unexpected character \"\\0\" in \(triple.debugDescription)")
    var rawTarget = unsafe nil as LLVMTargetRef?
    var rawMessage = unsafe nil as UnsafeMutablePointer<CChar>?
    guard unsafe LLVMGetTargetFromTriple(triple, &rawTarget, &rawMessage) == 0 else {
      defer {
        unsafe LLVMDisposeMessage(rawMessage)
      }
      throw unsafe LLVMError(_rawMessage: rawMessage!)
    }
    unsafe self._rawTarget = unsafe rawTarget!
  }
}

extension LLVMTarget: Equatable {

  @inlinable
  public static func == (lhs: LLVMTarget, rhs: LLVMTarget) -> Bool {
    unsafe lhs._rawTarget == rhs._rawTarget
  }
}

extension LLVMTarget: Hashable {

  @inlinable
  public func hash(into hasher: inout Hasher) {
    unsafe hasher.combine(_rawTarget)
  }
}

extension LLVMTarget: CustomReflectable {

  @inlinable
  public var customMirror: Mirror { Mirror(self, children: [:]) }
}
