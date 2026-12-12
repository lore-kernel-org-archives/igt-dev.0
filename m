Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5CF606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=na/wjMpQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AA5510E1D8;
	Sat, 12 Dec 2026 18:21:47 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADFDA10E04A
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:01:00 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc35989ec3so4181085e9.0
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098459; x=1797703259; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1tU1Bv7j0pqw+RuN15m9ul6Ho2GBL9kTIAPrbORmTP0=;
 b=na/wjMpQaL0sjDULSVuKL2mC/m+6nYieMxDRicW10yOepEfxcdtRzQ/c7o4juRjZEb
 pED2iIvtqAiVd214oLsZlsu0KD773+4763qchO028IeTJzwxuOdHQsfxpHg6N5bW5IZz
 bBRsTYelcMv//SVnpFItkViny211NndszsmbdI8OZt8R4lPY6vBJbEQheLZu/9K8NfPQ
 34YcclWUEDxzzJ8040NwBvRBX/UxWooqENV4vCIL7+PyBAjWP9L9258tCKTzrQ2STO5L
 KOpWu3AkMpupXhh7QXaD+ZoEaBp4bpNSW++lybyG11R0jOBzS/CIHCjMT49Fv3+3+gwu
 3RXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098459; x=1797703259;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1tU1Bv7j0pqw+RuN15m9ul6Ho2GBL9kTIAPrbORmTP0=;
 b=MgGUuNQdyP4N+kBjif4IwFPWlIl9pxqNmNzcaGe7qPjpzchSb6oCLHWNR34l3Q+Wm9
 59SlUsfUyI/FOxqlETPLXhasCvX96qpx8XCf5JwH/FAXaVSLZKSjx/VkrrWb0LWP1iaT
 z3haKP80oeAfrbX0MrdhrmDwuzOzIHt2/5GemjS8L+Mo/aDs2zIvCgObyLcbZDDmLUyW
 zBDgnmfXHbfzbvbMUmvNLuHUIUtwYJKYhK+cKHDgfMmYDwiIQo5h7nO2cLHF7JW2yISQ
 26klUCFmUrHoP6P7TYy4Enrr9Oem0yaULIfxZNOzpqI0I57IFbHPVqonvNVrFJrgope6
 AeWw==
X-Gm-Message-State: APuU4Z+itwL0URx9MAn/N0ffCowpyFqf6gQxjUefGcqbdfl5HKLwVR6W
 mRhDiRG0mE8EASFPBSC8waFbJMeXboOIsF/W6Tw6ACQk94yfoseh3+VwuUguFgPMqKQ=
X-Gm-Gg: AZFdTZcBUK+m3luW5TrMXSz+OaNmX1ZAFiHwkK85mLW2fvSnYbX4IFZ15buxY+v4iHs
 NhVt57RiLYtZoNMLn8cesiEdVOU96NTxqVpBevNyirhpJMa+zIZptEhqfkTWKARFzZCbzbeXUTN
 DD4LMUS3P0+CV+j0lV4RxXby4EZVYKfHSDFxpz7ywm5x1gOEZjIx38vqN3PmmiPujmKVuj00Qpe
 2Aeh4kx9z3DlKHtsi7BaE7WImrJH2guWYGlvbA39ay6g12GUXKtU4KQOUCPgJSSkq49oZzppYTN
 Qfm6tu4rAZOuxPDZbRXpr/Ggd8kUxdE6q+oEOucL7ShGUv6FqN3FZPuUeKgvYnzOCF74uE01w0q
 lTrKHmfYxvFLj9dnPkU5FVRRGo6tvx/zhk997oSTGMYcLAQNRi+q/t0y+gEj5aXMdJKmEJzEcYH
 uI4BY9Mo5NvwkfLoizRZtQNBR9s4fl+BnXLlZd/XRi/rhQjECixrTN9wFjpI9OvbfhtsZAja5NR
 wOmAOSY9l5EEI5Uu0wthtlILZ7WA7tn12H2IamWasvJDss6dXInUVf29Bl7l6HOJrD76z5Gih5P
 gxWN9DDsWKO2x1edsVf0fgTNud6x8FwiA0knF83lN4BEYDmBMgY49HEiTmGGwjvv2JKBH6ID8+8
 pN/uVBS1NipRI6w==
X-Received: by 2002:a05:600d:82d0:b0:4bc:1347:f92d with SMTP id
 5b1f17b1804b1-4bc34d1a350mr53708995e9.8.1797098458995; 
 Sat, 12 Dec 2026 10:00:58 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.00.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:00:58 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 10/20] lib/intel_compute: Convert doc comments to
 gtk-doc format
Date: Sat, 12 Dec 2026 17:59:41 +0000
Message-ID: <20261212175952.61212-11-lmamrikishvili01@gmail.com>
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

Some doc comments in intel_compute.c and intel_compute.h use kernel-doc
syntax ("name - short description", "struct name - ...", "enum name -
..."), which gtk-doc can't parse, and building docs reports "Symbol
name not found at the start of the comment block" for them. Convert
them to the gtk-doc layout: symbol line, parameters, description, then
Returns.

The fields of struct user_execenv were documented with inline
kernel-doc comments, which gtk-doc doesn't support. Move their
description into the struct's comment block, without changing the
text.

While at it:
- run_intel_compute_kernel_preempt() documented @thread_preemption
  instead of @threadgroup_preemption
- document the alloc_prefs parameter that was missing in several
  functions, and the eci parameter of xe2lpg_compute_exec(), with the
  wording already used in this file
- the values of enum xe_compute_preempt_type() were listed without "@",
  so gtk-doc didn't read them as value descriptions
- use "Returns:" so gtk-doc picks up the return value descriptions

No functional changes. This removes all "Symbol name not found" warnings
for intel_compute.c and intel_compute.h from the igt-gpu-tools-doc
build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/intel_compute.c | 70 ++++++++++++++++++++++++++++-----------------
 lib/intel_compute.h | 52 +++++++++++++++++----------------
 2 files changed, 70 insertions(+), 52 deletions(-)

diff --git a/lib/intel_compute.c b/lib/intel_compute.c
index 12362742c..25f22b37a 100644
--- a/lib/intel_compute.c
+++ b/lib/intel_compute.c
@@ -921,13 +921,15 @@ static void dg1_compute_exec_compute(uint32_t *addr_bo_buffer_batch,
 }
 
 /**
- * compute_exec - run a pipeline compatible with Tiger Lake and DG1
- *
+ * compute_exec:
  * @fd: file descriptor of the opened DRM device
  * @kernel: GPU Kernel binary to be executed
  * @size: size of @kernel.
  * @eci: Xe engine class instance if device is Xe
  * @user: user-provided execution environment
+ * @alloc_prefs: memory allocation preference
+ *
+ * Runs a pipeline compatible with Tiger Lake and DG1.
  */
 static void compute_exec(int fd, const unsigned char *kernel,
 			 unsigned int size,
@@ -1206,13 +1208,15 @@ static void xehp_compute_exec_compute(int fd,
 }
 
 /**
- * xehp_compute_exec - run a pipeline compatible with XEHP
- *
+ * xehp_compute_exec:
  * @fd: file descriptor of the opened DRM device
  * @kernel: GPU Kernel binary to be executed
  * @size: size of @kernel.
  * @eci: Xe engine class instance if device is Xe
  * @user: user-provided execution environment
+ * @alloc_prefs: memory allocation preference
+ *
+ * Runs a pipeline compatible with XEHP.
  */
 static void xehp_compute_exec(int fd, const unsigned char *kernel,
 			      unsigned int size,
@@ -1430,13 +1434,15 @@ static void xehpc_compute_exec_compute(int fd,
 }
 
 /**
- * xehpc_compute_exec - run a pipeline compatible with XEHP
- *
+ * xehpc_compute_exec:
  * @fd: file descriptor of the opened DRM device
  * @kernel: GPU Kernel binary to be executed
  * @size: size of @kernel.
  * @eci: Xe engine class instance if device is Xe
  * @user: user-provided execution environment
+ * @alloc_prefs: memory allocation preference
+ *
+ * Runs a pipeline compatible with XEHP.
  */
 static void xehpc_compute_exec(int fd, const unsigned char *kernel,
 			       unsigned int size,
@@ -1818,13 +1824,15 @@ static void xe2_create_indirect_data_inc_kernel(uint32_t *addr_bo_buffer_batch,
 }
 
 /**
- * xelpg_compute_exec - run a pipeline compatible with MTL
- *
+ * xelpg_compute_exec:
  * @fd: file descriptor of the opened DRM device
  * @kernel: GPU Kernel binary to be executed
  * @size: size of @kernel.
  * @eci: xelpg engine class instance if device is MTL
  * @user: user-provided execution environment
+ * @alloc_prefs: memory allocation preference
+ *
+ * Runs a pipeline compatible with MTL.
  */
 static void xelpg_compute_exec(int fd, const unsigned char *kernel,
 			       unsigned int size,
@@ -1912,12 +1920,15 @@ static void xelpg_compute_exec(int fd, const unsigned char *kernel,
 }
 
 /**
- * xe2lpg_compute_exec - run a pipeline compatible with XE2
- *
+ * xe2lpg_compute_exec:
  * @fd: file descriptor of the opened DRM device
  * @kernel: GPU Kernel binary to be executed
  * @size: size of @kernel.
+ * @eci: Xe engine class instance if device is Xe
  * @user: user-provided execution environment
+ * @alloc_prefs: memory allocation preference
+ *
+ * Runs a pipeline compatible with XE2
  */
 static void xe2lpg_compute_exec(int fd, const unsigned char *kernel,
 				unsigned int size,
@@ -2167,14 +2178,15 @@ static void xe3p_create_indirect_data(uint32_t *addr_bo_buffer_batch,
 }
 
 /**
- * xe3p_compute_exec - run a pipeline compatible with XE3P
- *
+ * xe3p_compute_exec:
  * @fd: file descriptor of the opened DRM device
  * @kernel: GPU Kernel binary to be executed
  * @size: size of @kernel
  * @eci: engine instance class
  * @user: user defined exec environment
  * @alloc_prefs: memory allocation preference
+ *
+ * Runs a pipeline compatible with XE3P.
  */
 static void xe3p_compute_exec(int fd, const unsigned char *kernel,
 			      unsigned int size,
@@ -2464,14 +2476,15 @@ bool run_intel_compute_kernel(int fd, struct user_execenv *user,
 }
 
 /**
- * xe_run_intel_compute_kernel_on_engine - runs compute kernel on specified
- * engine on Xe device.
- *
+ * xe_run_intel_compute_kernel_on_engine:
  * @fd: file descriptor of the opened DRM Xe device
  * @eci: Xe engine class instance
  * @user: user-provided execution environment
+ * @alloc_prefs: memory allocation preference
+ *
+ * Runs compute kernel on specified engine on Xe device.
  *
- * Returns true on success, false otherwise.
+ * Returns: true on success, false otherwise.
  */
 bool xe_run_intel_compute_kernel_on_engine(int fd,
 					   struct drm_xe_engine_class_instance *eci,
@@ -2499,9 +2512,7 @@ bool xe_run_intel_compute_kernel_on_engine(int fd,
 }
 
 /**
- * xe2lpg_compute_preempt_exec - run a pipeline compatible with XE2 and
- * submit long and short kernels for preemption occurrence.
- *
+ * xe2lpg_compute_preempt_exec:
  * @fd: file descriptor of the opened DRM device
  * @long_kernel: GPU long kernel binary to be executed
  * @long_kernel_size: size of @long_kernel
@@ -2511,6 +2522,9 @@ bool xe_run_intel_compute_kernel_on_engine(int fd,
  * @sip_kernel_size: size of @sip_kernel
  * @loop_kernel: loop kernel binary stoppable by cpu write
  * @loop_kernel_size: size of @loop_kernel
+ *
+ * Run a pipeline compatible with XE2 and submit long and short kernels
+ * for preemption occurrence.
  */
 static void xe2lpg_compute_preempt_exec(int fd, const unsigned char *long_kernel,
 					unsigned int long_kernel_size,
@@ -2963,12 +2977,13 @@ static bool __run_intel_compute_kernel_preempt(int fd,
 }
 
 /**
- * xe_kernel_preempt_check - Checks IP version to confirm if provided
- *			     preempt type is supported.
+ * xe_kernel_preempt_check:
  * @fd: file descriptor of the opened DRM Xe device
  * @required_preempt: Preemption type (WMTP/TGP)
  *
- * Returns true on success, false otherwise.
+ * Checks IP version to confirm if provided preempt type is supported.
+ *
+ * Returns: true on success, false otherwise.
  */
 bool xe_kernel_preempt_check(int fd, enum xe_compute_preempt_type required_preempt)
 {
@@ -2989,14 +3004,15 @@ bool xe_kernel_preempt_check(int fd, enum xe_compute_preempt_type required_preem
 }
 
 /**
- * run_intel_compute_kernel_preempt - runs compute kernels to
- * exercise preemption scenario.
- *
+ * run_intel_compute_kernel_preempt:
  * @fd: file descriptor of the opened DRM Xe device
  * @eci: engine class instance
- * @thread_preemption: enable/disable threadgroup preemption test
+ * @threadgroup_preemption: enable/disable threadgroup preemption test
+ * @alloc_prefs: memory allocation preference
+ *
+ * Runs compute kernels to exercise preemption scenario.
  *
- * Returns true on success, false otherwise.
+ * Returns: true on success, false otherwise.
  */
 bool run_intel_compute_kernel_preempt(int fd,
 		struct drm_xe_engine_class_instance *eci,
diff --git a/lib/intel_compute.h b/lib/intel_compute.h
index 0775c8e86..eb1e2c084 100644
--- a/lib/intel_compute.h
+++ b/lib/intel_compute.h
@@ -36,40 +36,40 @@ struct intel_compute_kernels {
 };
 
 /**
- * struct user_execenv - Container of the user-provided execution environment
+ * user_execenv:
+ * @vm: use this VM if provided, otherwise create one
+ * @kernel: use this custom kernel if provided, otherwise use a default square kernel
+ * @kernel_size: size of the custom kernel, if provided
+ * @skip_results_check: do not verify correctness of the results if true
+ * @array_size: size of input and output arrays
+ * @input_bo: override default bo input handle if provided
+ * @output_bo: override default bo output handle if provided
+ * @input_addr: override default address of the input array if provided
+ * @output_addr: override default address of the output array if provided
+ * @loop_count: override default loop count if provided
+ * @loop_kernel_duration: duration till kernel should execute in gpu
+ *
+ * Container of the user-provided execution environment.
+ *
+ * Custom kernel execution in lib/intel_compute has strong limitations, it does not
+ * allow running any custom kernel. "count" is the size of the input and output arrays
+ * and the provided kernel must have the following prototype:
+ *
+ *    __kernel void square(__global float* input,
+ *                         __global float* output,
+ *                         const unsigned int count)
  */
 struct user_execenv {
-	/** @vm: use this VM if provided, otherwise create one */
 	uint32_t vm;
-	/**
-	 * @kernel: use this custom kernel if provided, otherwise use a default square kernel
-	 *
-	 * Custom kernel execution in lib/intel_compute has strong limitations, it does not
-	 * allow running any custom kernel. "count" is the size of the input and output arrays
-	 * and the provided kernel must have the following prototype:
-	 *
-	 *    __kernel void square(__global float* input,
-	 *                         __global float* output,
-	 *                         const unsigned int count)
-	 */
 	const unsigned char *kernel;
-	/** @kernel_size: size of the custom kernel, if provided */
 	unsigned int kernel_size;
-	/** @skip_results_check: do not verify correctness of the results if true */
 	bool skip_results_check;
-	/** @array_size: size of input and output arrays */
 	uint32_t array_size;
-	/** @input_bo: override default bo input handle if provided */
 	uint32_t input_bo;
-	/** @output_bo: override default bo output handle if provided */
 	uint32_t output_bo;
-	/** @input_addr: override default address of the input array if provided */
 	uint64_t input_addr;
-	/** @output_addr: override default address of the output array if provided */
 	uint64_t output_addr;
-	/** @loop_count: override default loop count if provided */
 	unsigned int loop_count;
-	/** @loop_kernel_duration: duration till kernel should execute in gpu **/
 	uint64_t loop_kernel_duration;
 };
 
@@ -80,9 +80,11 @@ enum execenv_alloc_prefs {
 };
 
 /**
- * enum xe_compute_preempt_type - Types of compute preemption supported.
- * PREEMPT_TGP: ThreadGroup Preemption
- * PREEMPT_WMTP: Walker Mid Thread Preemption
+ * xe_compute_preempt_type:
+ * @PREEMPT_TGP: ThreadGroup Preemption
+ * @PREEMPT_WMTP: Walker Mid Thread Preemption
+ *
+ * Types of compute preemption supported.
  */
 enum xe_compute_preempt_type {
 	PREEMPT_TGP  = 1 << 0,
-- 
2.53.0

