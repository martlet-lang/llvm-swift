import LLVMC

@safe public final class LLVMContext {

  @usableFromInline
  internal let _rawContext = unsafe LLVMContextCreate() as LLVMContextRef

  @inlinable
  public init() {}

  @inlinable
  deinit {
    unsafe LLVMContextDispose(_rawContext)
  }
}

extension LLVMContext: Equatable {

  @inlinable
  public static func == (lhs: LLVMContext, rhs: LLVMContext) -> Bool {
    unsafe lhs._rawContext == rhs._rawContext
  }
}

extension LLVMContext: Hashable {

  @inlinable
  public func hash(into hasher: inout Hasher) {
    unsafe hasher.combine(_rawContext)
  }
}

extension LLVMContext: CustomReflectable {

  @inlinable
  public var customMirror: Mirror { Mirror(self, children: [:], displayStyle: .class) }
}
