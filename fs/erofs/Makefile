# SPDX-License-Identifier: GPL-2.0-only

obj-$(CONFIG_EROFS_FS) += erofs.o
erofs-objs := super.o inode.o data.o namei.o dir.o utils.o pcpubuf.o
erofs-$(CONFIG_EROFS_FS_XATTR) += xattr.o
erofs-$(CONFIG_EROFS_FS_ZIP) += decompressor.o zmap.o zdata.o
erofs-$(CONFIG_EROFS_FS_ZIP_LZMA) += decompressor_lzma.o

# ponytail: upstream v6.1 code uses C99 declarations after statements;
# 4.9 builds with -Werror=declaration-after-statement. Per-file gnu11
# keeps the ported logic verbatim; drop when tree switches to gnu11.
CFLAGS_zmap.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_zdata.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_super.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_data.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_inode.o += -std=gnu11 -Wno-declaration-after-statement
CFLAGS_decompressor.o += -std=gnu11 -Wno-declaration-after-statement
