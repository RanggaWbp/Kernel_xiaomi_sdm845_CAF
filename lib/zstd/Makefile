# SPDX-License-Identifier: GPL-2.0+ OR BSD-3-Clause
# 4.9 fase-1 (v6.18 decompress-only): compress/ (~7.6k lines) belum masuk.
# ZSTD_COMPRESS di-gate BROKEN di lib/Kconfig; jangan hidupkan sebelum
# fase-2 port compress/zstd_compress.c + turunannya dan port pemakai
# (crypto/zstd.c, fs/f2fs/compress.c) ke API baru 1.5.7.
obj-$(CONFIG_ZSTD_DECOMPRESS) += zstd_decompress.o
obj-$(CONFIG_ZSTD_COMMON) += zstd_common.o

zstd_decompress-y := \
		zstd_decompress_module.o \
		decompress/huf_decompress.o \
		decompress/zstd_ddict.o \
		decompress/zstd_decompress.o \
		decompress/zstd_decompress_block.o \

zstd_common-y := \
		zstd_common_module.o \
		common/debug.o \
		common/entropy_common.o \
		common/error_private.o \
		common/fse_decompress.o \
		common/zstd_common.o \
