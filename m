Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68221606A31D
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ms71lIKe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F5BE10E04A;
	Sat, 12 Dec 2026 18:13:51 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A92610E196
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:01:04 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc368896a1so3980655e9.0
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098462; x=1797703262; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3BCfYL8JbdL6TejtajkRmq6rVPkQQeFHpn8Ez+HYtCk=;
 b=Ms71lIKeZBmxy1SHMqRcNBvnuhlLEo47V9ye+EEd1LLLNfnvC3WnGakGeP70L/hxXj
 e7Fe3X9REqvN0IpFlB0tmweZqgVVqkBvirSZ2KhLbNyVlQtYVxoSudGyjkRCPjm/Di9x
 ZEbruST1GIfv6InyXGnqmnzj97esMFrXby4zjMYIXXTzRGwPK49jBeWZctuYOIpXbBDR
 FjCer8LOtaq5ccqGrCqHNowKIAU/XluEYMeFomR7ziK8xE6PJqTdSnrMfC/L2GCOkK+N
 RcKJaiqt/dcC4GtKrbe9Fc2PitGCLE55xBOch1C+3ohAF/bNFeR8KVVIgrPvquZ0dtLd
 8UpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098462; x=1797703262;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3BCfYL8JbdL6TejtajkRmq6rVPkQQeFHpn8Ez+HYtCk=;
 b=mkKAB9Mff/G6LmJXYodRpCrxXYC+k+RGtIsF+zXxMSochZ1eSs965d1KWvBzy67GHO
 wDvoPm3OEeaROuv74xIh8cdUcc89t+44H9Aw8onHmyv3tZCdb3OjkKR4Dq+z0aiV/qqZ
 W4Ksa0P/c+qaqIesyaNutKp4O0mozSR1gp/lwsY144YMasqOQOHMj4z8Ud0AV3QDxXd/
 QQlkzBfl+VEUoQ+Iw79Qp8E0arj/mnyxUfCM4VXfExxSkwp5YeFpBNu70wk+F5W71KH/
 DG0ee4q2yiKgQcrfecJqrrc+nNdyoNQ35KlE/FLFC4GJqiVsQNv/EWx4ZvWuh6PyFE8R
 eA9g==
X-Gm-Message-State: APuU4Z8ON7dG15XljWE67yXht9dRPi8/GCVSKN1+Vg/EUWPYJCDVhY1K
 4VK/Wx73ubfBcwwiiQcFpIJnT2qYNTNDI5dFMoOplmEjWGJKIxyXHjng+X5RHaf+xpg=
X-Gm-Gg: AZFdTZeugmRhUmzpDRZRJELsUKz+6ycAqv1ecPRFejspLaRwUIIhSk0BNUPu4O28DpQ
 MTORyGFUQgoDhUKQBIh/pS5DcWhZXlzD7yGERZweaU2IoNf2pWjaqN4MpijZqXNZkdHoki1+oAa
 TzH604BaXsyU+Y6Ft6Szlosr4U7etS7xTxE4Jy/+NBgqR1wiKubc1/ZWHHEQ4QU1BUoP8he4YiF
 4duxB/6lljvLn30xO0oKMaMb/CDKSbDx7JkizBDRqP/4hlHJtQLhnp8QVJTjvILnQ6YKgzqN+l9
 f0uglOVR4bgNCNWU/4CNbcl9TepkFMC0sxYYBzRKHbGLi3q3zmdlnLbPMmisnWHE/SOBl6kCBL7
 ed1diOp4acmPsQ+XXbOOtl5McOJFp3YNHUwLjYvHSwaWs86bJyhE4dL6y/IzCXN/q4HS5It+lzs
 RW1TUcFz6/mAjyEhwG4K4Lzd1FxtI4ZOgakUCGBYuy/3TS691AEEJgUURIklQKlf2Po0b5NxsgW
 Ce1gjRsuunKrLSX7R13SuObPK7WYaLmc+v6qK7zwPnoJ0KAII5IKKayg0x9HuuPoHnMbx/T2NDb
 W9P2d2apuVXEsXNhlROnX1xs3Oo+xTEDW2WwNR7xQN6Qqi9f1eNeYul+MdImT5AUrC1XLYpt2h/
 sKzBUPaWkTCYb
X-Received: by 2002:a05:600c:83c8:b0:4bc:1c3e:c345 with SMTP id
 5b1f17b1804b1-4bc34d3574amr41415635e9.22.1797098462238; 
 Sat, 12 Dec 2026 10:01:02 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.01.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:01:01 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 13/20] lib/amdgpu: Convert doc comments to gtk-doc format
Date: Sat, 12 Dec 2026 17:59:44 +0000
Message-ID: <20261212175952.61212-14-lmamrikishvili01@gmail.com>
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

Several doc comments in lib/amdgpu use kernel-doc syntax ("name - short
description", "struct name - ..."), are empty Doxygen templates ("@param
name" lines without any description), or have no symbol line, which
gtk-doc can't parse, and building docs reports "Symbol name not found at
the start of the comment block" for them. Convert them to the gtk-doc
layout: symbol line, parameters, description, then Returns. Remove the
empty "@param" lines, since they hold no text.

The fields of struct amdgpu_cs_request_radv, struct amdgpu_dma_limits
and struct amd_asic_range were described in comments next to the
fields, which gtk-doc doesn't read. Move these descriptions into the
struct comment blocks, without changing the text. In amd_platform.c,
turn the "/**" file comment above the platform data structures into a
plain "/*" comment, since it doesn't document a symbol.

While at it, fix the parameter lines of asic_rings_readness(), which
had "@device handle" instead of "@device_handle" and a missing colon
after "@arr".

No functional changes. This removes all "Symbol name not found" warnings
for these files from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/amdgpu/amd_compute.c                      |  4 +--
 lib/amdgpu/amd_cs_radv.h                      | 33 +++++++------------
 lib/amdgpu/amd_gfx.c                          |  6 ++--
 lib/amdgpu/amd_ip_blocks.c                    | 24 +++++++++-----
 lib/amdgpu/amd_ip_blocks.h                    | 32 ++++++++++++------
 lib/amdgpu/amd_platform.c                     | 19 +++++++----
 lib/amdgpu/amd_platform.h                     |  8 +++--
 lib/amdgpu/amd_utils.c                        |  2 +-
 lib/amdgpu/amd_utils.h                        |  2 +-
 .../compute_utils/amd_dispatch_helpers.c      |  2 +-
 .../compute_utils/amd_dispatch_helpers.h      |  8 +++--
 11 files changed, 79 insertions(+), 61 deletions(-)

diff --git a/lib/amdgpu/amd_compute.c b/lib/amdgpu/amd_compute.c
index ec230f587..10de40a91 100644
--- a/lib/amdgpu/amd_compute.c
+++ b/lib/amdgpu/amd_compute.c
@@ -28,9 +28,7 @@
 #include "amd_sdma.h"
 
 /**
- *
- * @param device
- * @param user_queue
+ * amdgpu_command_submission_nop:
  */
 void amdgpu_command_submission_nop(amdgpu_device_handle device, enum amd_ip_block_type type, bool user_queue)
 {
diff --git a/lib/amdgpu/amd_cs_radv.h b/lib/amdgpu/amd_cs_radv.h
index 044f49f7b..29c59e336 100644
--- a/lib/amdgpu/amd_cs_radv.h
+++ b/lib/amdgpu/amd_cs_radv.h
@@ -63,36 +63,25 @@ struct amdgpu_ctx_radv {
 };
 
 
-
+/**
+ * amdgpu_cs_request_radv:
+ * @ip_type: Specify HW IP block type to which to send the IB
+ * @ip_instance: IP instance index if there are several IPs of the same type
+ * @ring: Specify ring index of the IP. We could have several rings
+ *        in the same IP. E.g. 0 for SDMA0 and 1 for SDMA1
+ * @handles: BO list handles used by this request
+ * @number_of_ibs: Number of IBs to submit in the field ibs
+ * @ibs: IBs to submit. Those IBs will be submitted together as single entity
+ * @seq_no: The returned sequence number for the command submission
+ */
 struct amdgpu_cs_request_radv {
-	/** Specify HW IP block type to which to send the IB. */
 	uint32_t ip_type;
-
-	/** IP instance index if there are several IPs of the same type. */
 	uint32_t ip_instance;
-
-	/**
-	 * Specify ring index of the IP. We could have several rings
-	 * in the same IP. E.g. 0 for SDMA0 and 1 for SDMA1.
-	 */
 	uint32_t ring;
-
-	/**
-	 * BO list handles used by this request.
-	 */
 	struct drm_amdgpu_bo_list_entry *handles;
 	uint32_t num_handles;
-
-	/** Number of IBs to submit in the field ibs. */
 	uint32_t number_of_ibs;
-
-	/**
-	 * IBs to submit. Those IBs will be submitted together as single entity
-	 */
 	struct amdgpu_cs_ib_info_radv ibs[AMDGPU_CS_GANG_SIZE];
-	/**
-	 * The returned sequence number for the command submission
-	 */
 	uint64_t seq_no;
 };
 
diff --git a/lib/amdgpu/amd_gfx.c b/lib/amdgpu/amd_gfx.c
index ff9f869a8..808218f46 100644
--- a/lib/amdgpu/amd_gfx.c
+++ b/lib/amdgpu/amd_gfx.c
@@ -43,8 +43,7 @@ bool amdgpu_ce_cs_enabled(void)
 }
 
 /**
- *
- * @param device
+ * amdgpu_command_submission_gfx_separate_ibs:
  */
 void amdgpu_command_submission_gfx_separate_ibs(amdgpu_device_handle device)
 {
@@ -135,8 +134,7 @@ void amdgpu_command_submission_gfx_separate_ibs(amdgpu_device_handle device)
 }
 
 /**
- *
- * @param device
+ * amdgpu_command_submission_gfx_shared_ib:
  */
 void amdgpu_command_submission_gfx_shared_ib(amdgpu_device_handle device)
 {
diff --git a/lib/amdgpu/amd_ip_blocks.c b/lib/amdgpu/amd_ip_blocks.c
index ab8d2579d..9d99c297c 100644
--- a/lib/amdgpu/amd_ip_blocks.c
+++ b/lib/amdgpu/amd_ip_blocks.c
@@ -1837,9 +1837,9 @@ void asic_userq_readiness(amdgpu_device_handle device_handle, bool arr[AMD_IP_MA
 
 /**
  * asic_rings_readness:
- * @device handle: handle to driver internal information
+ * @device_handle: handle to driver internal information
  * @mask: number of rings we are interested in checking the availability and readiness
- * @arr array all possible IP ring readiness for the given mask
+ * @arr: array all possible IP ring readiness for the given mask
  *
  * Enumerate all possible IPs by checking their readiness for the given mask.
  */
@@ -1940,11 +1940,13 @@ is_reset_enable(enum amd_ip_block_type ip_type, uint32_t reset_type, const struc
 }
 
 /**
- * get_pci_addr_from_fd - Extracts the PCI device address from a file descriptor.
+ * get_pci_addr_from_fd:
  * @fd: The file descriptor to extract the address from.
  * @pci: Pointer to a pci_addr struct to store the extracted address.
  *
- * Returns 0 on success, or a negative error code on failure.
+ * Extracts the PCI device address from a file descriptor.
+ *
+ * Returns: 0 on success, or a negative error code on failure.
  */
 int get_pci_addr_from_fd(int fd, struct pci_addr *pci)
 {
@@ -2001,9 +2003,12 @@ int get_pci_addr_from_fd(int fd, struct pci_addr *pci)
 }
 
 /**
- * Find corresponding dri_id from PCI address
- * @param pci Pointer to PCI address structure
- * @return Found dri_id, -1 if failed
+ * find_dri_id_by_pci:
+ * @pci: Pointer to PCI address structure
+ *
+ * Finds corresponding dri_id from PCI address.
+ *
+ * Returns: Found dri_id, -1 if failed.
  */
 int find_dri_id_by_pci(const struct pci_addr *pci)
 {
@@ -2099,7 +2104,10 @@ bool is_apu(const struct amdgpu_gpu_info *info)
 }
 
 /**
- * Get IP block name string
+ * cmd_get_ip_name:
+ * @ip_type: such as gfx, compute and dma.
+ *
+ * Gets IP block name string.
  */
 const char *cmd_get_ip_name(enum amd_ip_block_type ip_type)
 {
diff --git a/lib/amdgpu/amd_ip_blocks.h b/lib/amdgpu/amd_ip_blocks.h
index 5aa697f4d..1b1b2027d 100644
--- a/lib/amdgpu/amd_ip_blocks.h
+++ b/lib/amdgpu/amd_ip_blocks.h
@@ -227,7 +227,15 @@ struct amdgpu_userq_params {
 };
 
 /**
- * struct amdgpu_dma_limits - hardware transfer limits per IP block
+ * amdgpu_dma_limits:
+ * @sdma_max_bytes: max SDMA write/fill/copy per packet
+ * @gfx_max_bytes: max GFX CP_DMA fill/copy per packet
+ * @compute_max_bytes: max Compute CP_DMA per packet
+ * @sdma_default_bytes: safe small sizes for quick smoke tests (bytes)
+ * @gfx_default_bytes: safe small sizes for quick smoke tests (bytes)
+ * @compute_default_bytes: safe small sizes for quick smoke tests (bytes)
+ *
+ * Hardware transfer limits per IP block.
  *
  * All sizes are in BYTES.  Packet builders convert internally
  * (e.g. /4 for DWORD counts in SDMA inline data or GFX PACKET3).
@@ -235,18 +243,18 @@ struct amdgpu_userq_params {
  * Queried once with amdgpu_dma_limits_query(), then passed to helpers.
  */
 struct amdgpu_dma_limits {
-	uint64_t sdma_max_bytes;        /* max SDMA write/fill/copy per packet */
-	uint64_t gfx_max_bytes;         /* max GFX CP_DMA fill/copy per packet */
-	uint64_t compute_max_bytes;     /* max Compute CP_DMA per packet */
-
-	/* safe small sizes for quick smoke tests (bytes) */
+	uint64_t sdma_max_bytes;
+	uint64_t gfx_max_bytes;
+	uint64_t compute_max_bytes;
 	uint64_t sdma_default_bytes;
 	uint64_t gfx_default_bytes;
 	uint64_t compute_default_bytes;
 };
 
 /**
- * amdgpu_dma_max_bytes - return HW max transfer size for an IP type
+ * amdgpu_dma_max_bytes:
+ *
+ * Returns: HW max transfer size for an IP type.
  */
 static inline uint64_t
 amdgpu_dma_max_bytes(const struct amdgpu_dma_limits *lim,
@@ -261,7 +269,9 @@ amdgpu_dma_max_bytes(const struct amdgpu_dma_limits *lim,
 }
 
 /**
- * amdgpu_dma_default_bytes - return safe small test size for an IP type
+ * amdgpu_dma_default_bytes:
+ *
+ * Returns: safe small test size for an IP type.
  */
 static inline uint64_t
 amdgpu_dma_default_bytes(const struct amdgpu_dma_limits *lim,
@@ -632,10 +642,12 @@ bool is_spx_mode(const struct pci_addr *pci);
 int
 get_dri_index_from_device(amdgpu_device_handle device, int fd);
 /**
- * is_apu - Check if the GPU is an APU (accelerated processing unit)
+ * is_apu:
  * @info: Pointer to amdgpu_gpu_info structure containing device info
  *
- * Returns true if the device is an APU, false otherwise.
+ * Checks if the GPU is an APU (accelerated processing unit).
+ *
+ * Returns: true if the device is an APU, false otherwise.
  */
 bool is_apu(const struct amdgpu_gpu_info *info);
 
diff --git a/lib/amdgpu/amd_platform.c b/lib/amdgpu/amd_platform.c
index ea4a37b37..6094a3f51 100644
--- a/lib/amdgpu/amd_platform.c
+++ b/lib/amdgpu/amd_platform.c
@@ -17,7 +17,7 @@
 #include "amd_platform.h"
 #include "amdgpu_asic_addr.h"
 
-/**
+/*
  * AMD platform data structures
  *
  * These structures define how AMD ASICs are matched for filtering.
@@ -28,19 +28,26 @@
 #define MAX_ASIC_RANGES 4
 
 /**
- * struct amd_asic_range - ASIC family range for matching
+ * amd_asic_range:
+ * @family_id: FAMILY_NV, FAMILY_GFX1200, etc.
+ * @chip_id_min: Min chip revision
+ * @chip_id_max: Max chip revision
+ *
+ * ASIC family range for matching.
  *
  * Similar to struct used in amd_queue_reset.c for defining ASIC ranges.
  * Uses definitions from amdgpu_asic_addr.h
  */
 struct amd_asic_range {
-	int family_id;      /* FAMILY_NV, FAMILY_GFX1200, etc. */
-	int chip_id_min;    /* Min chip revision */
-	int chip_id_max;    /* Max chip revision */
+	int family_id;
+	int chip_id_min;
+	int chip_id_max;
 };
 
 /**
- * struct amd_platform_data - AMD platform matching data
+ * amd_platform_data:
+ *
+ * AMD platform matching data.
  *
  * This is stored in platform_skip_entry->platform_data field.
  * Contains array of ASIC ranges to match against.
diff --git a/lib/amdgpu/amd_platform.h b/lib/amdgpu/amd_platform.h
index fd233a053..24f04f1ae 100644
--- a/lib/amdgpu/amd_platform.h
+++ b/lib/amdgpu/amd_platform.h
@@ -35,16 +35,20 @@
  */
 
 /**
- * amd_platform_filter_init - Initialize AMD platform filtering
+ * amd_platform_filter_init:
  * @gpu_info: AMDGPU GPU information structure
  *
+ * Initializes AMD platform filtering.
+ *
  * Convenience wrapper that initializes the generic platform filter
  * with AMD-specific operations and GPU info.
  */
 void amd_platform_filter_init(const struct amdgpu_gpu_info *gpu_info);
 
 /**
- * amd_platform_get_ops - Get AMD platform filter operations
+ * amd_platform_get_ops:
+ *
+ * Gets AMD platform filter operations.
  *
  * Returns: AMD platform_filter_ops structure
  */
diff --git a/lib/amdgpu/amd_utils.c b/lib/amdgpu/amd_utils.c
index 62af7f366..11698d997 100644
--- a/lib/amdgpu/amd_utils.c
+++ b/lib/amdgpu/amd_utils.c
@@ -21,7 +21,7 @@ static const char * const lockdep_violation_patterns[] = {
 };
 
 /**
- * log_total_time - record start time and print total runtime
+ * log_total_time:
  * @enter: true to start timing, false to print and stop
  * @binary: binary name to include in the message (e.g., igt_test_name())
  *
diff --git a/lib/amdgpu/amd_utils.h b/lib/amdgpu/amd_utils.h
index 1e33b1003..319b7d10b 100644
--- a/lib/amdgpu/amd_utils.h
+++ b/lib/amdgpu/amd_utils.h
@@ -13,7 +13,7 @@ struct amd_lockdep_state {
 };
 
 /**
-* log_total_time - record start time and print total runtime
+* log_total_time:
 * @enter: true to start timing, false to print and stop
 * @binary: binary name to include in the message (e.g., igt_test_name())
 *
diff --git a/lib/amdgpu/compute_utils/amd_dispatch_helpers.c b/lib/amdgpu/compute_utils/amd_dispatch_helpers.c
index cbaea3e98..8bd925a90 100644
--- a/lib/amdgpu/compute_utils/amd_dispatch_helpers.c
+++ b/lib/amdgpu/compute_utils/amd_dispatch_helpers.c
@@ -266,7 +266,7 @@ amdgpu_dispatch_write_direct(struct amdgpu_cmd_base *base,
 }
 
 /**
- * execute_compute_dispatch - Execute a single compute dispatch for memory copy
+ * execute_compute_dispatch:
  * @device: AMDGPU device handle
  * @version: GPU version for register programming
  * @shader_mc_addr: Shader buffer GPU address
diff --git a/lib/amdgpu/compute_utils/amd_dispatch_helpers.h b/lib/amdgpu/compute_utils/amd_dispatch_helpers.h
index 6dd3c5260..9a7fe4dfd 100644
--- a/lib/amdgpu/compute_utils/amd_dispatch_helpers.h
+++ b/lib/amdgpu/compute_utils/amd_dispatch_helpers.h
@@ -48,7 +48,7 @@ int execute_compute_dispatch(amdgpu_device_handle device,
 				   uint32_t expected_value);
 
 /**
- * struct amdgpu_dispatch_shader_req - Description of a generic compute dispatch
+ * amdgpu_dispatch_shader_req:
  * @version: GPU version used for the compute state init (9/10/11/12)
  * @shader_mc_addr: GPU address of the shader ISA to execute
  * @rsrc1: value written to COMPUTE_PGM_RSRC1
@@ -67,6 +67,8 @@ int execute_compute_dispatch(amdgpu_device_handle device,
  *       internally, so this list only needs the shader and data BOs
  * @num_bos: number of entries in @bos
  *
+ * Description of a generic compute dispatch.
+ *
  * All shader-binding state (RSRC*, thread dims, user data, grid) is supplied by
  * the caller so that any shader can be executed without changing the emitter.
  */
@@ -95,7 +97,7 @@ struct amdgpu_dispatch_shader_req {
 };
 
 /**
- * amdgpu_dispatch_shader - Execute a generic compute dispatch
+ * amdgpu_dispatch_shader:
  * @device: AMDGPU device handle
  * @req: Description of the dispatch to execute
  *
@@ -110,7 +112,7 @@ int amdgpu_dispatch_shader(amdgpu_device_handle device,
 			       const struct amdgpu_dispatch_shader_req *req);
 
 /**
- * amdgpu_compute_copy_dword - Copy a single DWORD from src to dst via compute
+ * amdgpu_compute_copy_dword:
  * @device: AMDGPU device handle
  * @src_bo: BO backing @src_va, or NULL if there is no BO to track
  *          (for example, an SVM/HMM address)
-- 
2.53.0

