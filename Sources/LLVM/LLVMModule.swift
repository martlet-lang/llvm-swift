import LLVMC
import SystemPackage

@safe public final class LLVMModule {

  @usableFromInline
  internal let _rawModule: LLVMModuleRef

  public let context: LLVMContext

  @inlinable
  public init(
    id: String = "", triple: String? = nil, dataLayout: LLVMDataLayout? = nil,
    in context: LLVMContext
  ) {
    precondition(!id.contains("\0"), "Unexpected character \"\\0\" in \(id.debugDescription)")
    unsafe self._rawModule = unsafe LLVMModuleCreateWithNameInContext(id, context._rawContext)
    self.context = context
    if let triple {
      precondition(
        !triple.contains("\0"), "Unexpected character \"\\0\" in \(triple.debugDescription)")
      unsafe LLVMSetTarget(_rawModule, triple)
    }
    if let dataLayout {
      unsafe LLVMSetModuleDataLayout(_rawModule, dataLayout._rawDataLayout)
    }
  }

  @inlinable
  deinit {
    unsafe LLVMDisposeModule(_rawModule)
  }

  @inlinable
  public func writeIR(to path: FilePath) throws(LLVMError) {
    var rawMessage = unsafe nil as UnsafeMutablePointer<CChar>?
    guard unsafe LLVMPrintModuleToFile(_rawModule, path.string, &rawMessage) == 0 else {
      defer {
        unsafe LLVMDisposeMessage(rawMessage)
      }
      throw unsafe LLVMError(_rawMessage: rawMessage!)
    }
  }
}

extension LLVMModule: Equatable {

  @inlinable
  public static func == (lhs: LLVMModule, rhs: LLVMModule) -> Bool {
    unsafe lhs._rawModule == rhs._rawModule
  }
}

extension LLVMModule: Hashable {

  @inlinable
  public func hash(into hasher: inout Hasher) {
    unsafe hasher.combine(_rawModule)
  }
}

extension LLVMModule: CustomReflectable {

  @inlinable
  public var customMirror: Mirror { Mirror(self, children: [:], displayStyle: .class) }
}
