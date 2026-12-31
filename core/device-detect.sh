#!/system/bin/sh
getprop_value() { getprop "$1" 2>/dev/null | tr -d '\r'; }
echo "=== RealUI device report ==="
echo "Manufacturer: $(getprop_value ro.product.manufacturer)"
echo "Brand: $(getprop_value ro.product.brand)"
echo "Model: $(getprop_value ro.product.model)"
echo "Device: $(getprop_value ro.product.device)"
echo "Product: $(getprop_value ro.build.product)"
echo "Android release: $(getprop_value ro.build.version.release)"
echo "SDK: $(getprop_value ro.build.version.sdk)"
echo "Build fingerprint: $(getprop_value ro.build.fingerprint)"
echo "Kernel: $(uname -r 2>/dev/null)"
echo "Architecture: $(uname -m 2>/dev/null)"
echo "KernelSU version: $(getprop_value ro.ksu.version)"
