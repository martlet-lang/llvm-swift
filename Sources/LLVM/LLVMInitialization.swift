import LLVMC

@inlinable
public func llvmInitializeTargetInfos() {
  LLVMInitializeAllTargetInfos()
}

@inlinable
public func llvmInitializeTargets() {
  LLVMInitializeAllTargets()
}

@inlinable
public func llvmInitializeTargetMachineCodes() {
  LLVMInitializeAllTargetMCs()
}

@inlinable
public func llvmInitializeAssemblyPrinters() {
  LLVMInitializeAllAsmPrinters()
}
