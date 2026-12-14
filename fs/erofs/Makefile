# SPDX-License-Identifier: GPL-2.0-only

obj-$(CONFIG_EROFS_FS) += erofs.o
erofs-objs := super.o inode.o data.o namei.o dir.o utils.o pcpubuf.o
erofs-$(CONFIG_EROFS_FS_XATTR) += xattr.o
erofs-$(CONFIG_EROFS_FS_ZIP) += decompressor.o zmap.o zdata.o
erofs-$(CONFIG_EROFS_FS_ZIP_DEFLATE) += decompressor_deflate.o
erofs-$(CONFIG_EROFS_FS_ZIP_ZSTD) += decompressor_zstd.o
erofs-$(CONFIG_EROFS_FS_ZIP) += zutil.o
# ponytail: decompressor_lzma.o intentionally absent. XZ_DEC_MICROLZMA
# does not exist in 4.9 lib/xz, so CONFIG_EROFS_FS_ZIP_LZMA is invisible
# and decompressor_lzma.c is not ported. Guard was removed (was a build
# trap if the symbol was ever forced); add the line back with the file.

# ponytail: upstream v6.1 code uses C99 declarations after statements;
# 4.9 builds with -Werror=declaration-after-statement. Per-file gnu11
# keeps the ported logic verbatim; drop when tree switches to gnu11.
CFLAGS_zmap.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_zdata.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_super.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_data.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_inode.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_decompressor.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_decompressor_deflate.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_decompressor_zstd.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_zutil.o += -std=gnu11 -Wno-declaration-after-statement
