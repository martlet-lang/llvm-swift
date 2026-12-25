import LLVMC

public enum LLVMCodeGenerationFileType: Hashable, Sendable {
  case assembly
  case object
}

extension LLVMCodeGenerationFileType {

  @inlinable
  internal var _rawFileType: LLVMCodeGenFileType {
    switch self {
    case .assembly:
      LLVMAssemblyFile
    case .object:
      LLVMObjectFile
    }
  }
}
