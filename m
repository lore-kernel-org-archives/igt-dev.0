Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1015606A32D
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJeBcFyr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D03910E196;
	Sat, 12 Dec 2026 18:08:55 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B37110E07B
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:00:56 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so989783f8f.3
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098454; x=1797703254; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6Cfh0tlrr0N5L+ndbOic5om4idF0+HQRqhNbXl+Nkm0=;
 b=EJeBcFyr8hyknUsnu/kNQfA3FL0m4a1n63CE0pqB0TE6vwelPXyhDh5tQLWYVWPGtt
 vOrEbeCUESH0GPG2YMZCc5u+X98n6rjdzKTOOhQRiqqtqElR3DgQ4CVYziS5QQPxKtCu
 3VAJeVK9OxmXpcVzV3SvXWQyAP0nz4fYk84QYeNKu09PhRlj8ULdtftWo9N6unkKgNdI
 d4zCVMInq9Wy0TFRb1ZMAiCTw+4fxcNT2X3YC/E9aCDs6/WkLyvv267/iXhCVaRW4osH
 SzQdYnbG3x6NEcw2nthQJ7uXiC+rI4KGMx9N0E5H708fqs4ck35FYqitxZQkZmObqqK2
 EiJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098454; x=1797703254;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6Cfh0tlrr0N5L+ndbOic5om4idF0+HQRqhNbXl+Nkm0=;
 b=ZHj3MBcgSDH39GIEWKMcjXW7WHxo6ulBPNSp7gQ/dnxm64m35rugmYvhlNjrMWp0XU
 +VwPMyRLvwwd2EflhpsFdOWnQEmxgKTndTn0RntV5ApjCSlwkJoOBAGQXMEnSqUZHgMZ
 8IPzgDolqXk5GXTiR3kJ3ijOQhQu8UcFpix3DUViLZ8qaSwNQg0tWw00qDDkP8dcmcKR
 DXdDadVsstvLOlbTVesngoBtrSFz5qHHclO988tIkW927n4/3XcUgmbx7lSnCFYALiDh
 ppz/wTgNGMP4k4ecysiB3h7woPC0oWS9G0hG8vf9K6DHP/Ue0+kLrUShK37l2g2s+6FM
 WwNA==
X-Gm-Message-State: APuU4Z8L/dnf2tYHvTGx0e2LIPmdC3Kc2HRAD7N6xhSx4UZflGuOsK8B
 lpRX4YcYX0zPFtfpZe7gaH2JgNaWniL6Myyj3FLvrhw+LCda60dbSuHMGobqDCLi9/k=
X-Gm-Gg: AZFdTZdZerOamrOCcTpq2zDg0EXbHDvyWusOechjO3hO9erVOgvGPLHnGiZCkpAZ7gX
 QltKGcdvVluGrNPLyFyttVqMvoxYhLgT5M2I6ZjLu/clS+UFj9Aa9UCHtYa3boRTDPpwCBjISGI
 +AtULOKndqzwGtuzvVz4d6Zv7f2g8JxfNmLtWGPgiMAbiGUYS/T62w8DHQNpa13i4TCdRheW5d9
 JIA/20qswiaSBZBkiFrzJUS9vaHH+874UF0T3/klFKIAbt5FAXSqJeD+IF26KbcrZYUrQrREiQF
 eyTOv/DDyqpCMKB31Fa3SAkXItyf7NUCa2tAHKKN6BGNarbcvIy28DxFI9mRzWQKqsn3w2CpmfQ
 t9P9kCgqC785b5KEle39mIXPWjyr/nW9/p85wy9uu7XxXlhW2iYsOw10dSrfRpQNDBhgOqR7G5+
 fBcbshyKZbsq9JB0nF6m/Gh3e6smrDKLA0Z1KU2e5EquGDTuhSJ3i67tNfQ17yeF8UmrQuKx8wI
 UXn6E99+/I36PmTnlOpp5amUMZaYhVbmyG+4c/0/WRjtCTohI6C8vcEzpV/JfbkApXItjIYiUCx
 kxYK4edAiliJR90QSbgBV/eHFARB8t3LU0AWjazeyAaqmgHxZzRD9ASICZb4l8c03JXtQHmpPaO
 3OyxMSpVRgwd+cQ==
X-Received: by 2002:a05:600c:524c:b0:4bc:2528:e971 with SMTP id
 5b1f17b1804b1-4bc34d1a5f3mr43750315e9.11.1797098454308; 
 Sat, 12 Dec 2026 10:00:54 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.00.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:00:53 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 07/20] lib/xe: Convert doc comments to gtk-doc format
Date: Sat, 12 Dec 2026 17:59:38 +0000
Message-ID: <20261212175952.61212-8-lmamrikishvili01@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
References: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several doc comments in lib/xe use kernel-doc syntax ("name - short
description" or "name: short description"), which gtk-doc can't parse,
and building docs reports "Symbol name not found at the start of the
comment block" for them. Convert them to the gtk-doc layout: symbol
line, parameters, description, then Returns.

In xe_mmio.c, the symbol line of two blocks was on the "/**" line;
move it to its own line. In xe_query.h, two fields of struct xe_device
have a "/**" comment above them, which gtk-doc reads as a separate
doc block; turn them into plain "/*" comments.

While at it:
- the prototypes of xe_mmio_ggtt_read() and xe_mmio_ggtt_write() in
  xe_mmio.h named their parameter pte_offset, while the definitions
  and comments use offset; rename them to offset
- the prototypes of xe_bind_unbind_async(), xe_nsec_to_ticks(),
  xe_cork_sync_start() and xe_force_gt_reset_all() named their
  parameters differently from the definitions; rename them to match
- xe_memregion_dynamic_subtest_name() documented @igt_collection
  instead of @set
- xe_cork_sync_start() had an empty line before its parameters, so
  gtk-doc didn't read them as parameters; remove it
- document the missing fd parameter of xe_spin_create(),
  xe_force_gt_reset_all() and the fd field of struct xe_spin_mem_copy

No functional changes. This removes all "Symbol name not found" warnings
for lib/xe from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/xe/xe_gt.c    |  1 +
 lib/xe/xe_gt.h    |  2 +-
 lib/xe/xe_ioctl.c |  2 +-
 lib/xe/xe_mmio.c  |  6 ++++--
 lib/xe/xe_mmio.h  |  4 ++--
 lib/xe/xe_query.h |  4 ++--
 lib/xe/xe_spin.c  |  4 ++--
 lib/xe/xe_spin.h  |  7 ++++---
 lib/xe/xe_util.c  |  8 +++++---
 lib/xe/xe_util.h  |  4 ++--
 lib/xe/xe_wa.c    | 14 ++++++++++----
 11 files changed, 34 insertions(+), 22 deletions(-)

diff --git a/lib/xe/xe_gt.c b/lib/xe/xe_gt.c
index b34e5cd64..7f9ecd6ee 100644
--- a/lib/xe/xe_gt.c
+++ b/lib/xe/xe_gt.c
@@ -87,6 +87,7 @@ void xe_force_gt_reset_sync(int fd, int gt)
 
 /**
  * xe_force_gt_reset_all:
+ * @xe_fd: open xe drm file descriptor
  *
  * Forces reset of all the GT's.
  */
diff --git a/lib/xe/xe_gt.h b/lib/xe/xe_gt.h
index 3a6dd1b87..08c64e2e2 100644
--- a/lib/xe/xe_gt.h
+++ b/lib/xe/xe_gt.h
@@ -11,7 +11,7 @@
 #include "xe_query.h"
 
 bool has_xe_gt_reset(int fd);
-void xe_force_gt_reset_all(int fd);
+void xe_force_gt_reset_all(int xe_fd);
 void xe_force_gt_reset_async(int fd, int gt);
 void xe_force_gt_reset_sync(int fd, int gt);
 
diff --git a/lib/xe/xe_ioctl.c b/lib/xe/xe_ioctl.c
index c8ed99182..9673eb6ee 100644
--- a/lib/xe/xe_ioctl.c
+++ b/lib/xe/xe_ioctl.c
@@ -605,7 +605,7 @@ void *xe_bo_map_fixed(int fd, uint32_t bo, size_t size, uint64_t addr)
 }
 
 /**
- * xe_bo_map_aligned: Maps a buffer object (bo) into CPU address space with a specified alignment
+ * xe_bo_map_aligned:
  * @fd: The device file-descriptor
  * @bo: The buffer object
  * @size: The size of the map
diff --git a/lib/xe/xe_mmio.c b/lib/xe/xe_mmio.c
index 94e516417..d9d296686 100644
--- a/lib/xe/xe_mmio.c
+++ b/lib/xe/xe_mmio.c
@@ -121,7 +121,8 @@ void xe_mmio_write64(struct xe_mmio *mmio, uint32_t offset, uint64_t val)
 	return iowrite64(mmio->intel_mmio.igt_mmio, offset, val);
 }
 
-/** xe_mmio_tile_read32:
+/**
+ * xe_mmio_tile_read32:
  * @mmio: xe mmio structure for IO operations
  * @tile: tile id
  * @offset: mmio register offset in the tile
@@ -135,7 +136,8 @@ uint32_t xe_mmio_tile_read32(struct xe_mmio *mmio, uint8_t tile, uint32_t offset
 	return xe_mmio_read32(mmio, offset + (TILE_MMIO_SIZE * tile));
 }
 
-/** xe_mmio_tile_read64:
+/**
+ * xe_mmio_tile_read64:
  * @mmio: xe mmio structure for IO operations
  * @tile: tile id
  * @offset: mmio register offset in the @tile
diff --git a/lib/xe/xe_mmio.h b/lib/xe/xe_mmio.h
index 65aea65ea..61d594221 100644
--- a/lib/xe/xe_mmio.h
+++ b/lib/xe/xe_mmio.h
@@ -35,7 +35,7 @@ uint64_t xe_mmio_tile_read64(struct xe_mmio *mmio, uint8_t tile, uint32_t offset
 void xe_mmio_tile_write32(struct xe_mmio *mmio, uint8_t tile, uint32_t offset, uint32_t val);
 void xe_mmio_tile_write64(struct xe_mmio *mmio, uint8_t tile, uint32_t offset, uint64_t val);
 
-xe_ggtt_pte_t xe_mmio_ggtt_read(struct xe_mmio *mmio, uint8_t tile, uint32_t pte_offset);
-void xe_mmio_ggtt_write(struct xe_mmio *mmio, uint8_t tile, uint32_t pte_offset, xe_ggtt_pte_t pte);
+xe_ggtt_pte_t xe_mmio_ggtt_read(struct xe_mmio *mmio, uint8_t tile, uint32_t offset);
+void xe_mmio_ggtt_write(struct xe_mmio *mmio, uint8_t tile, uint32_t offset, xe_ggtt_pte_t pte);
 
 #endif	/* XE_MMIO_H */
diff --git a/lib/xe/xe_query.h b/lib/xe/xe_query.h
index 3f5cc1bf1..a9205cc43 100644
--- a/lib/xe/xe_query.h
+++ b/lib/xe/xe_query.h
@@ -84,13 +84,13 @@ struct xe_device {
 	/** @wa_cache: cached data for xe_wa() and related functions. */
 	struct xe_wa_cache *wa_cache;
 
-	/**
+	/*
 	 * @multi_lrc_mask: bitmask of engine classes supporting multi-LRC.
 	 * UINT16_MAX if not available (older kernel).
 	 */
 	uint16_t multi_lrc_mask;
 
-	/**
+	/*
 	 * @multi_queue_engine_class_mask: bitmask of engine classes supporting
 	 * multi-queue. UINT16_MAX if not available (older kernel).
 	 */
diff --git a/lib/xe/xe_spin.c b/lib/xe/xe_spin.c
index 6bedf13e5..c2feae2d9 100644
--- a/lib/xe/xe_spin.c
+++ b/lib/xe/xe_spin.c
@@ -292,6 +292,7 @@ void xe_spin_preempt_nowait(struct xe_spin *spin)
 
 /**
  * xe_spin_create:
+ * @fd: xe device fd
  * @opt: controlling options such as allocator handle, exec_queue, vm etc
  *
  * igt_spin_new for xe, xe_spin_create submits a batch using xe_spin_init
@@ -358,7 +359,7 @@ xe_spin_create(int fd, const struct igt_spin_factory *opt)
 }
 
 /**
- * xe_spin_sync_wait - Wait for a GPU spin workload to complete
+ * xe_spin_sync_wait:
  * @fd: File descriptor for the DRM device
  * @spin: Pointer to an igt_spin structure representing the spin workload
  *
@@ -490,7 +491,6 @@ xe_cork_create(int fd, struct drm_xe_engine_class_instance *hwe,
 
 /**
  * xe_cork_sync_start:
- *
  * @fd: xe device fd
  * @cork: pointer to xe_cork structure
  *
diff --git a/lib/xe/xe_spin.h b/lib/xe/xe_spin.h
index d919cee00..f8534f291 100644
--- a/lib/xe/xe_spin.h
+++ b/lib/xe/xe_spin.h
@@ -26,7 +26,8 @@ void xe_spin_free(int fd, struct igt_spin *spin);
  */
 
 /**
- * struct xe_spin_mem_copy
+ * xe_spin_mem_copy:
+ * @fd: xe device fd
  * @src: source BLT object
  * @dst: destination BLT object
  * @src_offset: source offset
@@ -43,7 +44,7 @@ struct xe_spin_mem_copy {
 };
 
 /**
- * struct xe_spin_opts
+ * xe_spin_opts:
  * @fd: xe device fd, needed with @ctx_ticks, @multi_queue_switch or
  * @multi_queue_switch_on_wait to pick the semaphore wait instruction
  * @addr: offset of spinner within vm
@@ -130,7 +131,7 @@ struct xe_cork *xe_cork_create(int fd, struct drm_xe_engine_class_instance *hwe,
 	xe_cork_create(fd, hwe, vm, width, num_placements, \
 			&((struct xe_cork_opts){__VA_ARGS__}))
 void xe_cork_destroy(int fd, struct xe_cork *ctx);
-void xe_cork_sync_start(int fd, struct xe_cork *ctx);
+void xe_cork_sync_start(int fd, struct xe_cork *cork);
 void xe_cork_sync_end(int fd, struct xe_cork *ctx);
 
 #endif	/* XE_SPIN_H */
diff --git a/lib/xe/xe_util.c b/lib/xe/xe_util.c
index 93bef6fe0..88033155a 100644
--- a/lib/xe/xe_util.c
+++ b/lib/xe/xe_util.c
@@ -61,7 +61,7 @@ __xe_get_memory_region_set(int xe, uint32_t *mem_regions_type, int num_regions)
 /**
  * xe_memregion_dynamic_subtest_name:
  * @xe: drm fd of Xe device
- * @igt_collection: memory region collection
+ * @set: memory region collection
  *
  * Function iterates over all memory regions inside the collection (keeped
  * in the value field) and generates the name which can be used during dynamic
@@ -269,11 +269,13 @@ static uint64_t div64_u64_round_up(const uint64_t x, const uint64_t y)
 }
 
 /**
- * xe_nsec_to_ticks: convert time in nanoseconds to timestamp ticks
+ * xe_nsec_to_ticks:
  * @fd: opened device
  * @gt_id: tile id
  * @nsec: time in nanoseconds
  *
+ * Converts time in nanoseconds to timestamp ticks.
+ *
  * Return: Time converted to context timestamp ticks.
  */
 uint32_t xe_nsec_to_ticks(int fd, int gt_id, uint64_t nsec)
@@ -284,7 +286,7 @@ uint32_t xe_nsec_to_ticks(int fd, int gt_id, uint64_t nsec)
 }
 
 /**
- * xe_fast_copy: simplify fast-copy from src to dst bo
+ * xe_fast_copy:
  * @fd: opened device
  * @src_bo: src bo handle
  * @src_region: src region
diff --git a/lib/xe/xe_util.h b/lib/xe/xe_util.h
index d4e5e8b03..0f7a19539 100644
--- a/lib/xe/xe_util.h
+++ b/lib/xe/xe_util.h
@@ -44,11 +44,11 @@ struct xe_object {
 	struct igt_list_head link;
 };
 
-void xe_bind_unbind_async(int fd, uint32_t vm, uint32_t bind_engine,
+void xe_bind_unbind_async(int xe, uint32_t vm, uint32_t bind_engine,
 			  struct igt_list_head *obj_list,
 			  uint32_t sync_in, uint32_t sync_out);
 
-uint32_t xe_nsec_to_ticks(int fd, int gt_id, uint64_t ns);
+uint32_t xe_nsec_to_ticks(int fd, int gt_id, uint64_t nsec);
 
 void xe_fast_copy(int fd,
 		  uint32_t src_bo, uint32_t src_region, uint8_t src_pat_index,
diff --git a/lib/xe/xe_wa.c b/lib/xe/xe_wa.c
index ca65ea879..29472e0c1 100644
--- a/lib/xe/xe_wa.c
+++ b/lib/xe/xe_wa.c
@@ -181,7 +181,7 @@ int xe_wa_test_debugfs_dump_has_wa(char *dump, const char *wa)
 }
 
 /**
- * xe_wa_from_cache: Check if a workaround is enabled for the device.
+ * xe_wa_from_cache:
  * @xe_dev: Xe device where the cached data is stashed.
  * @wa: Name of the workaround to be checked.
  *
@@ -209,10 +209,12 @@ bool xe_wa_from_cache(struct xe_device *xe_dev, const char *wa)
 }
 
 /**
- * xe_wa: Check if a workaround is enabled for the device.
+ * xe_wa:
  * @fd: A drm file descriptor.
  * @wa: Name of the workaround to be checked.
  *
+ * Checks if a workaround is enabled for the device.
+ *
  * Return a boolean indicating whether the workaround is enabled.
  */
 bool xe_wa(int fd, const char *wa)
@@ -221,8 +223,10 @@ bool xe_wa(int fd, const char *wa)
 }
 
 /**
- * xe_wa_build_cache: Build cached data for xe_wa().
+ * xe_wa_build_cache:
  * @xe_dev: Xe device where the cache will be stashed.
+ *
+ * Builds cached data for xe_wa().
  */
 void xe_wa_build_cache(struct xe_device *xe_dev)
 {
@@ -230,8 +234,10 @@ void xe_wa_build_cache(struct xe_device *xe_dev)
 }
 
 /**
- * xe_wa_free_cache: Free cached data that was built with xe_wa_build_cache().
+ * xe_wa_free_cache:
  * @xe_dev: Xe device where the cached data is stashed.
+ *
+ * Frees cached data that was built with xe_wa_build_cache().
  */
 void xe_wa_free_cache(struct xe_device *xe_dev)
 {
-- 
2.53.0

