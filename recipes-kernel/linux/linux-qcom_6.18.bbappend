# Auto-load tpm_tis_spi at boot when tpm2 is a MACHINE_FEATURE.
# tpm_tis_spi is built as a module (=m); udev does not auto-load it via
# SPI modalias on this platform, so generate /usr/lib/modules-load.d/tpm_tis_spi.conf.

KERNEL_MODULE_AUTOLOAD:append = " \
    ${@bb.utils.contains('MACHINE_FEATURES', 'tpm2', 'tpm_tis_spi', '', d)} \
"
