Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3309D606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QAOn9Ci3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4AA4112068;
	Tue, 15 Dec 2026 15:50:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E91A10ED0F
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349642; x=1828885642;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=GN9dU2Xor9EWu1NsdgaCiRaEfAFKtrK7CCRzGvBOCuI=;
 b=QAOn9Ci3Aj69yEMKL1yPOxS6+Qn5qm4FvVRuIPinii9FXDDq5PwWkASA
 +1hge5nmgnSf3xOv2NzB+mniUJI3w1sYgQ0nngo9bAPYPgp1INnqaeLRs
 Qwf4cUt7ZqYhAo00Da0pWooQSUbG2NbaRiQHuNd155RZQMcOUWLUILneW
 I8XbTisKrBVITXV7fCG/sJO8FmF1ZSWXUFnzSkSXzNx9d+toivmiQOljq
 djdlyWK/hCbYUuagYyI0tzhtT4sMz1gFMsXBgIW38N7oC1++LBbrhm+qT
 VJecB5BUquswfU2yikplF5SAJTopEzksM+OWUoPzO8rLVDGINVNDmR+P4 Q==;
X-CSE-ConnectionGUID: qBdrFWV3Q+qj+lPtRe2I7w==
X-CSE-MsgGUID: YXX1hc0eR62wE1Cbfs+Geg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663525"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663525"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:21 -0800
X-CSE-ConnectionGUID: RwF3uIYuRlKp573w+UPwqg==
X-CSE-MsgGUID: 2NFxoWuhTwmqqNNJJ1PbTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970169"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:20 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:12 +0100
Subject: [PATCH v2 06/17] lib/iga64_macros: provide non-regioning version
 of payload macros
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-xe3p_lib_changes-v2-6-7127568e9f02@intel.com>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
In-Reply-To: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=4566;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=GN9dU2Xor9EWu1NsdgaCiRaEfAFKtrK7CCRzGvBOCuI=;
 b=kA0DAAoBI2Kyk94Q/dcByyZiAGshYIaiU2IjDmh7g6ZT5/EejcAs6XDkDfdRUrCBFf9aqpFmX
 YkBswQAAQoAHRYhBPyoRDE03b9d4X8DTSNispPeEP3XBQJrIWCGAAoJECNispPeEP3XLD8MAIcy
 H53IMXXIfprU+KooDysRE0PlfFpfozmO3AFPUCa1cM7ZbWCEX0dJfvbtLP5t6vJVbbjXP/YIoEW
 TLnc3XAYZUmf1WTFaWj1A89Y6AbC47AfCvmPAUM4HGA5MZVtP5KphvEraHd7VV7KqPFJwfyqAkX
 OZvVypA9+hdIeqq6fVxqJqLX0sU7XVdWf9ZVYLJvMJQrO7f5vxUv+H2Pr+zIs7ZZjBnoBO3Xq7r
 Z0gxyMIr6L4vwvPNOgo9c0Qp3j4ReD9flGKuEPxYRq96tM6lX0FhN9Re3EdLGEdYlHyfFidj6Jb
 TlUiV81y4phF+wsDAPpYaHW5FiIIRzrZZqeoLWxqpNGBnEnXevDEiohBIWyx2MTUdoqYG0OaRy4
 Eja8eKGtUW+PGtfZfx3Oriylm6hxSYGMx8Gy1VJj6pbvz/xE7NUbEu1h+YjJaJ2iwbFFC2WJWQG
 YAG3Eyml9yTrEfprgqa7TtZgXDHopF06zDh7Gqy8bdEtZT2kJOTHrS5yB35w==
X-Developer-Key: i=andrzej.hajda@intel.com; a=openpgp;
 fpr=FCA8443134DDBF5DE17F034D2362B293DE10FDD7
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In some contexts (mad instruction) different regioning should be used.
Dropping regioning and type in macros allows to customize it per user.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_fill.c.gen.iga64_codes.c                |  2 +-
 lib/gpgpu_shader.c.gen.iga64_codes.c              |  2 +-
 lib/iga64_macros.h                                | 22 ++++++++++++++--------
 tests/intel/xe_eudebug_online.c.gen.iga64_codes.c |  2 +-
 tests/intel/xe_exec_sip.c.gen.iga64_codes.c       |  2 +-
 tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c |  2 +-
 6 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/lib/gpgpu_fill.c.gen.iga64_codes.c b/lib/gpgpu_fill.c.gen.iga64_codes.c
index f54c32afaa25..dce3d4ba289f 100644
--- a/lib/gpgpu_fill.c.gen.iga64_codes.c
+++ b/lib/gpgpu_fill.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 6bc130f820f6031eb017bb5945f612c0
+#define MD5_SUM_IGA64_ASMS c111f799d2e16a48b151d3b560a3aac3
 
 struct iga64_template const iga64_code_xe3p_gpgpu_fill[] = {
 	{ .gfx_ver = 3500, .size = 144, .code = (const uint32_t []) {
diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
index 25621f9366a9..ab545b1a672c 100644
--- a/lib/gpgpu_shader.c.gen.iga64_codes.c
+++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 2e95a2f5bfc69c6a74f2fb4569ba3fc4
+#define MD5_SUM_IGA64_ASMS e8a4a5e7e962d037f8d101329dd25f64
 
 struct iga64_template const iga64_code_read_a64_d32[] = {
 	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
diff --git a/lib/iga64_macros.h b/lib/iga64_macros.h
index 79d585cb683c..9ccc8ebbde34 100644
--- a/lib/iga64_macros.h
+++ b/lib/iga64_macros.h
@@ -17,17 +17,23 @@
 #endif
 
 /* GPGPU_R0Payload fields, Bspec: 55396, 56587 */
-#define R0_TGIDX r0.1:ud
-#define R0_TGIDY r0.6:ud
-#define R0_FFTID r0.5:ud
+#  define TGID_X r0.1
+#  define TGID_Y r0.6
+#  define R0_TGIDX TGID_X:ud
+#  define R0_TGIDY TGID_Y:ud
+#  define R0_FFTID r0.5:ud
 
-/* Inline data from COMPUTE_WALKER*, Bspec: 47203, 73584
+/* Inline data from COMPUTE_WALKER*, Bspec: 47203
  * Filled by __xe*_gpgpu_execfunc.
  */
-#define R1_TGT_ADDRESS r1.0:uq
-#define R1_TGT_WIDTH r1.2:ud
-#define R1_TGT_HEIGHT r1.3:ud
-#define R1_DIM_X r1.4:ud
+#  define TGT_ADDRESS r1.0
+#  define TGT_WIDTH r1.2
+#  define TGT_HEIGHT r1.3
+#  define DIM_X r1.4
+#  define R1_TGT_ADDRESS TGT_ADDRESS:uq
+#  define R1_TGT_WIDTH TGT_WIDTH:ud
+#  define R1_TGT_HEIGHT TGT_HEIGHT:ud
+#  define R1_DIM_X DIM_X:ud
 
 #define SET_SHARED_MEDIA_BLOCK_MSG_HDR(dst, y, width)	\
 (W)	mov (8)		dst.0:ud	0x0:ud		;\
diff --git a/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c b/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c
index 9b97c8ef8ec8..e6427b5604ba 100644
--- a/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c
+++ b/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 30e6842da49b20a25956f297e7d6ed6b
+#define MD5_SUM_IGA64_ASMS 574b0a8fc7663205d08a40fd01652d70
 
 struct iga64_template const iga64_code_store_sr0_0[] = {
 	{ .gfx_ver = 3500, .size = 52, .code = (const uint32_t []) {
diff --git a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
index 9520ab667f41..43456394cbe7 100644
--- a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
+++ b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 888c79943d64854daed8b0f666ead111
+#define MD5_SUM_IGA64_ASMS de3b163fb8cc6ec55849b525ab10fcf8
 
 struct iga64_template const iga64_code_xe_exec_sip_illegal[] = {
 	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
diff --git a/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c b/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
index 8ed55e2dc758..a5bc7f1495ad 100644
--- a/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
+++ b/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS c9681e16fe48f96df83a486d696d0af3
+#define MD5_SUM_IGA64_ASMS 31aabb33d87acd0369d32ac8d6696a7c
 
 struct iga64_template const iga64_code_xe_l2_prefetch_fault_prefetch[] = {
 	{ .gfx_ver = 3500, .size = 28, .code = (const uint32_t []) {

-- 
2.55.0

