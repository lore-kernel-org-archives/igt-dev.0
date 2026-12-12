Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE75C606A32E
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMpNW3kY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6739B10E1F8;
	Sat, 12 Dec 2026 18:11:52 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C42B610E07B
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:01:01 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso1183268f8f.1
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098460; x=1797703260; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gWPeF1+sz+nJDzDvj2z9IuSMRN7R0HTdTr9/URRRH7o=;
 b=zMpNW3kY/lAT+lSV0/f9CXPgxR/qp4n0vK41BL5/kKM+XuQlDSrdtg2ufOANLNLzSf
 9yUtYbptRVqn5PMba++i23dK6gaWx1oWw6SLIQ53qs90AJ3Bh4AIowxJaEEQNLKQN+yx
 objq2/0nT5hIi6Dv3F8vtS7va4ybDvDteGwYajX4ulb8rUSfRFt8PhEhegOkHedTuaCg
 TTRUp95EG8QLFvYenQlrM+ziFZNoHCrjYrlLigu0D0znL5BhfsBQQZN6/0NDc1A9An0M
 //KVKqSyUJe+il6Q3LzM66XUaGRavys0sT8YzLcxnfUVfb22aijFwmnASV2wGtOmkKD9
 n3Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098460; x=1797703260;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gWPeF1+sz+nJDzDvj2z9IuSMRN7R0HTdTr9/URRRH7o=;
 b=cKj3SNrZ7K3s/6gY42Qz5IXm4LMirFlLw8ZC+YKjJa3j/7mhlWBOvEfVzqsdgadOrr
 oFdSsuzplosnDABlkzFuPS8YUr3yGLoECuSR7qJCOgXiP9JsWW83NsMoXtTJVPwpPqrI
 Z18zpgy9Jb+tacqXCxP96i66cLKSsRJlVk+hGMVam04HKpKoa1GkHjTqwCzuZ/mWo2z6
 7gG2417Qa+fEPHXLfyYOFHkMZAzPOkPoRZGf7ylulvoXc3Jgty2/vw5okvpyRYplMUMz
 bG+EBVA2RlfpiGUsSLPCiYaK0JUgxF6huHWUCcaUK5/sMCLDjBJIJ77OrLZ94quH0FhZ
 UdKg==
X-Gm-Message-State: APuU4Z8zPFmpKTn9VvIteYeVACO6533aWAghTIsGnrj4pmrg5xe+d+X0
 bGk12nB8oiirCVImB/stFiGvORqILWde7KzT+uFVhStUPeA9gg9hLCcNsXW5C9bWkg0=
X-Gm-Gg: AZFdTZfGfp8SAKW+dxYfNXE2pb+A7yFFs3osEXzpkwMZPWOOAV2m01DVnZ1k7hegFXg
 acZN35n/o0GC8qKDWNP3IMmIijT+8WfnF35b66ixiFIDCB1EuFzLS54oVBR9uyBJFktkb41yc44
 510Ec+EKggVS42D7D2M7czk4yysCrmtcxQkx66lpD/ax1HrCkcohQILI9KGEpVVCV+ne8fpMuGk
 /2oLbNL707xN9Ue0XwRDM/owGsKsVgenNGsGKfbwWx5HfShb6GD+EnO8jvvyy7ed7EQ2joXGGAM
 GZ2FpEiwUjiVhR5fwl1YRo3kOmjtcQmb5qL/WgtPKTCT1m1iIV9Gn48p2BD3kVBhrk6NpenSEKu
 7O7DMOUv8nZakYJP078SYDqyuLS3mIvFVuefJrvrvgZ4oiW7GTQR/VjzbCdrrnnoLfgK4htmq2h
 NUXCoNX9zJboRNHv0qlD5AoOsBYjsStov9iTSDoacJu1o6vMRXeLekkl4GzUtEnUugiHd/dZlmM
 Y5js5T0RRzVb4eQwO6ZuyYp75gROB0qkleJeY/DsfsSakstYsSGeyoc53QS6V3VsYYBDYuFC4TD
 SjJu0ElEo7WMr0At5jYu21pqoDcjQbOlVgWuvetniEuSf3G3S/FETMqrAlxfdixenQtJZYg7QdF
 R7eixWDv1+UWv
X-Received: by 2002:a05:600c:34d6:b0:4bb:60b1:4409 with SMTP id
 5b1f17b1804b1-4bc368b9761mr30628805e9.19.1797098460050; 
 Sat, 12 Dec 2026 10:01:00 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.00.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:00:59 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 11/20] lib/amdgpu/amd_command_submission: Convert doc
 comments to gtk-doc
Date: Sat, 12 Dec 2026 17:59:42 +0000
Message-ID: <20261212175952.61212-12-lmamrikishvili01@gmail.com>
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

Many doc comments in amd_command_submission.c and
amd_command_submission.h use Doxygen syntax (@param, @return), have no
symbol line, or put a short description on the symbol line, which
gtk-doc can't parse, and building docs reports "Symbol name not found at
the start of the comment block" for them. Convert them to the gtk-doc
layout: symbol line, parameters, description, then Returns.

While at it:
- amdgpu_command_submission_const_fill_helper() and
  amdgpu_command_submission_copy_linear_helper() documented an
  @ip_type parameter they don't have; document @ip_block instead
- document the missing device, ip_type, user_queue and ctx parameters
  in a few functions, with the wording already used in this file
- cmd_context_create() documented a @write_length parameter it no
  longer has; remove it

No functional changes. This removes all "Symbol name not found"
warnings for amd_command_submission.c and amd_command_submission.h
from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/amdgpu/amd_command_submission.c | 69 ++++++++++++++++++++---------
 lib/amdgpu/amd_command_submission.h |  9 ++++
 2 files changed, 57 insertions(+), 21 deletions(-)

diff --git a/lib/amdgpu/amd_command_submission.c b/lib/amdgpu/amd_command_submission.c
index aa9b37d87..c9d8df1fd 100644
--- a/lib/amdgpu/amd_command_submission.c
+++ b/lib/amdgpu/amd_command_submission.c
@@ -514,10 +514,10 @@ void amdgpu_command_submission_write_linear_helper(amdgpu_device_handle device,
 
 
 /**
- *
- * @param device
- * @param ip_type
- * @param user_queue
+ * amdgpu_command_submission_const_fill_helper:
+ * @device: AMDGPU device handle
+ * @ip_block: IP block type (GFX, DMA, etc.)
+ * @user_queue: Whether to use user queue mode
  */
 void amdgpu_command_submission_const_fill_helper(amdgpu_device_handle device,
 						 const struct amdgpu_ip_block_version *ip_block,
@@ -625,10 +625,10 @@ void amdgpu_command_submission_const_fill_helper(amdgpu_device_handle device,
 }
 
 /**
- *
- * @param device
- * @param ip_type
- * @param user_queue
+ * amdgpu_command_submission_copy_linear_helper:
+ * @device: AMDGPU device handle
+ * @ip_block: IP block type (GFX, DMA, etc.)
+ * @user_queue: Whether to use user queue mode
  */
 void amdgpu_command_submission_copy_linear_helper(amdgpu_device_handle device,
 						  const struct amdgpu_ip_block_version *ip_block,
@@ -912,15 +912,13 @@ amdgpu_command_ce_write_fence(amdgpu_device_handle dev,
 }
 
 /**
- * command context creation
+ * cmd_context_create:
+ * @device: AMDGPU device handle
+ * @ip_type: IP block type (GFX, DMA, etc.)
+ * @ring_id: Ring index to use
+ * @user_queue: Whether to use user queue mode
  *
- * @param device AMDGPU device handle
- * @param ip_type IP block type (GFX, DMA, etc.)
- * @param ring_id Ring index to use
- * @param user_queue Whether to use user queue mode
- * @param write_length Default per-packet transfer size in bytes (overridden per
- *                     packet by cmd_packet_params_t::size)
- * @return New command context, or NULL on failure
+ * Returns: New command context, or NULL on failure
  */
 cmd_context_t* cmd_context_create(amdgpu_device_handle device,
                                     enum amd_ip_block_type ip_type,
@@ -1049,9 +1047,8 @@ cmd_context_t* cmd_context_create(amdgpu_device_handle device,
 }
 
 /**
- * context destruction function
- *
- * @param ctx Command context to destroy
+ * cmd_context_destroy:
+ * @ctx: Command context to destroy
  */
 void cmd_context_destroy(cmd_context_t *ctx)
 {
@@ -1129,6 +1126,9 @@ static void cmd_clear_packet_inputs(cmd_context_t *ctx)
 }
 
 /**
+ * cmd_submit_packet:
+ * @ctx: Command context to submit
+ *
  * Submit command packet without waiting - Fixed submission logic
  */
 int cmd_submit_packet(cmd_context_t *ctx)
@@ -1389,6 +1389,9 @@ int cmd_place_packet(cmd_context_t *ctx, const cmd_packet_params_t *params)
 }
 
 /**
+ * cmd_place_and_submit_packet:
+ * @ctx: Command context to submit
+ *
  * Build and submit packet in one operation
  */
 int cmd_place_and_submit_packet(cmd_context_t *ctx, const cmd_packet_params_t *params)
@@ -1403,6 +1406,8 @@ int cmd_place_and_submit_packet(cmd_context_t *ctx, const cmd_packet_params_t *p
 }
 
 /**
+ * cmd_submit_write_linear:
+ *
  * Convenience function for write linear
  */
 int cmd_submit_write_linear(cmd_context_t *ctx, uint64_t dst_addr, uint32_t size, uint32_t data)
@@ -1418,6 +1423,8 @@ int cmd_submit_write_linear(cmd_context_t *ctx, uint64_t dst_addr, uint32_t size
 }
 
 /**
+ * cmd_submit_copy_linear:
+ *
  * Convenience function for copy linear
  */
 int cmd_submit_copy_linear(cmd_context_t *ctx, uint64_t src_addr, uint64_t dst_addr, uint32_t size)
@@ -1433,6 +1440,8 @@ int cmd_submit_copy_linear(cmd_context_t *ctx, uint64_t src_addr, uint64_t dst_a
 }
 
 /**
+ * cmd_submit_const_fill:
+ *
  * Convenience function for constant fill
  */
 int cmd_submit_const_fill(cmd_context_t *ctx, uint64_t dst_addr, uint32_t size, uint32_t data)
@@ -1448,6 +1457,8 @@ int cmd_submit_const_fill(cmd_context_t *ctx, uint64_t dst_addr, uint32_t size,
 }
 
 /**
+ * cmd_submit_atomic:
+ *
  * Convenience function for atomic operation
  */
 int cmd_submit_atomic(cmd_context_t *ctx, uint64_t dst_addr, uint32_t data)
@@ -1462,6 +1473,9 @@ int cmd_submit_atomic(cmd_context_t *ctx, uint64_t dst_addr, uint32_t data)
 }
 
 /**
+ * cmd_wait_completion:
+ * @ctx: Command context
+ *
  * Wait for all submitted packets to complete (equivalent to Wait4PacketConsumption)
  */
 int cmd_wait_completion(cmd_context_t *ctx)
@@ -1504,6 +1518,8 @@ int cmd_wait_completion(cmd_context_t *ctx)
 }
 
 /**
+ * cmd_ring_available:
+ *
  * Check if ring is available
  */
 bool cmd_ring_available(amdgpu_device_handle device,
@@ -1530,6 +1546,11 @@ bool cmd_ring_available(amdgpu_device_handle device,
 }
 
 /**
+ * cmd_get_available_rings:
+ * @device: AMDGPU device handle
+ * @ip_type: IP block type (GFX, DMA, etc.)
+ * @user_queue: Whether to use user queue mode
+ *
  * Get number of available rings
  */
 uint32_t cmd_get_available_rings(amdgpu_device_handle device,
@@ -1551,7 +1572,9 @@ uint32_t cmd_get_available_rings(amdgpu_device_handle device,
 }
 
 /**
- * get_sdma_max_bytes - query SDMA IP version and return max transfer size
+ * get_sdma_max_bytes:
+ *
+ * Queries SDMA IP version and returns max transfer size.
  *
  * The SDMA COUNT field width varies by generation.
  * On v4 (Vega) and newer, the COUNT field encodes COUNT-1, i.e.,
@@ -1595,6 +1618,8 @@ get_sdma_max_bytes(amdgpu_device_handle device)
 }
 
 /**
+ * GFX_CP_DMA_MAX_BYTES:
+ *
  * GFX/Compute use PACKET3_DMA_DATA for fill/copy whose size field is
  * 26 bits in BYTES (max 64 MB).  PACKET3_WRITE_DATA inline count
  * is 14 bits in DWORDs (max 16384 DW = 64 KB), but that limit is
@@ -1603,11 +1628,13 @@ get_sdma_max_bytes(amdgpu_device_handle device)
 #define GFX_CP_DMA_MAX_BYTES   ((1ULL << 26) - 4)  /* 64 MB, 26-bit byte_count, DWORD-aligned */
 
 /**
- * get_gfx_cp_dma_max_bytes - return max CP DMA (PACKET3_DMA_DATA) transfer size
+ * get_gfx_cp_dma_max_bytes:
  *
  * The register spec says 26 bits (64 MB) for all generations, but pre-GFX9
  * hardware (Polaris / GFX8 and older) silently truncates at 20 bits (1 MB).
  * Observed: const_fill on Polaris writes only 2 MB, rest stays zero.
+ *
+ * Returns: max CP DMA (PACKET3_DMA_DATA) transfer size.
  */
 static uint64_t
 get_gfx_cp_dma_max_bytes(amdgpu_device_handle device)
diff --git a/lib/amdgpu/amd_command_submission.h b/lib/amdgpu/amd_command_submission.h
index cf20ff457..ef42d87fd 100644
--- a/lib/amdgpu/amd_command_submission.h
+++ b/lib/amdgpu/amd_command_submission.h
@@ -29,6 +29,8 @@
 #include "amd_ip_blocks.h"
 
 /**
+ * cmd_packet_type_t:
+ *
  * Packet types supported by the command submission library
  */
 typedef enum {
@@ -42,6 +44,8 @@ typedef enum {
 } cmd_packet_type_t;
 
 /**
+ * cmd_context_t:
+ *
  * Command submission context structure
  */
 typedef struct {
@@ -64,6 +68,8 @@ typedef struct {
 } cmd_context_t;
 
 /**
+ * cmd_packet_params_t:
+ *
  * Packet building parameters
  */
 typedef struct {
@@ -211,6 +217,9 @@ uint32_t cmd_get_available_rings(amdgpu_device_handle device,
                                 bool user_queue);
 
 /**
+ * amdgpu_dma_limits_query:
+ * @device: AMDGPU device handle
+ *
  * Query HW and populate DMA transfer limits.
  * All fields in the returned struct are in BYTES.
  */
-- 
2.53.0

