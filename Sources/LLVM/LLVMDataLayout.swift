import LLVMC

@safe public final class LLVMDataLayout {

  @usableFromInline
  internal let _rawDataLayout: LLVMTargetDataRef

  @inlinable
  internal init(_rawDataLayout: LLVMTargetDataRef) {
    unsafe self._rawDataLayout = unsafe _rawDataLayout
  }

  @inlinable
  deinit {
    unsafe LLVMDisposeTargetData(_rawDataLayout)
  }

  @inlinable
  public func pointerSize(forAddressSpace addressSpace: Int = 0) -> Int {
    unsafe Int(LLVMPointerSizeForAS(_rawDataLayout, UInt32(addressSpace)))
  }
}

extension LLVMDataLayout: Equatable {

  @inlinable
  public static func == (lhs: LLVMDataLayout, rhs: LLVMDataLayout) -> Bool {
    unsafe lhs._rawDataLayout == rhs._rawDataLayout
  }
}

extension LLVMDataLayout: Hashable {

  @inlinable
  public func hash(into hasher: inout Hasher) {
    unsafe hasher.combine(_rawDataLayout)
  }
}

extension LLVMDataLayout: CustomReflectable {

  @inlinable
  public var customMirror: Mirror { Mirror(self, children: [:], displayStyle: .class) }
}
