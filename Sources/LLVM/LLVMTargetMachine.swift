import LLVMC
import SystemPackage

@safe public final class LLVMTargetMachine {

  @usableFromInline
  internal let _rawTargetMachine: LLVMTargetMachineRef

  @inlinable
  public init(target: LLVMTarget, triple: String) {
    precondition(
      !triple.contains("\0"), "Unexpected character \"\\0\" in \(triple.debugDescription)")
    let options = unsafe LLVMCreateTargetMachineOptions() as LLVMTargetMachineOptionsRef
    unsafe self._rawTargetMachine = unsafe LLVMCreateTargetMachineWithOptions(
      target._rawTarget, triple, options)
    unsafe LLVMDisposeTargetMachineOptions(options)
  }

  @inlinable
  deinit {
    unsafe LLVMDisposeTargetMachine(_rawTargetMachine)
  }

  @inlinable
  public func makeDataLayout() -> LLVMDataLayout {
    unsafe LLVMDataLayout(_rawDataLayout: LLVMCreateTargetDataLayout(_rawTargetMachine))
  }

  @inlinable
  public func write(
    _ module: LLVMModule,
    to path: FilePath,
    as fileType: LLVMCodeGenerationFileType
  ) throws(LLVMError) {
    var rawMessage = unsafe nil as UnsafeMutablePointer<CChar>?
    guard
      unsafe LLVMTargetMachineEmitToFile(
        _rawTargetMachine,
        module._rawModule,
        path.string,
        fileType._rawFileType,
        &rawMessage
      ) == 0
    else {
      defer {
        unsafe LLVMDisposeMessage(rawMessage)
      }
      throw unsafe LLVMError(_rawMessage: rawMessage!)
    }
  }
}

extension LLVMTargetMachine: Equatable {

  @inlinable
  public static func == (lhs: LLVMTargetMachine, rhs: LLVMTargetMachine) -> Bool {
    unsafe lhs._rawTargetMachine == rhs._rawTargetMachine
  }
}

extension LLVMTargetMachine: Hashable {

  @inlinable
  public func hash(into hasher: inout Hasher) {
    unsafe hasher.combine(_rawTargetMachine)
  }
}

extension LLVMTargetMachine: CustomReflectable {

  @inlinable
  public var customMirror: Mirror { Mirror(self, children: [:], displayStyle: .class) }
}
