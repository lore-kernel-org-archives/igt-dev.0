Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00427606A31D
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMoyFnHs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD36F10E1F8;
	Sat, 12 Dec 2026 18:14:50 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2768010E04A
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:01:06 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so16960135e9.2
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098464; x=1797703264; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r/BzKqu2OnEheyoMY73cI/NcvsY2+ik6csP/AznQEpE=;
 b=iMoyFnHsEYLhuZuCw2wsZ88KI4HpKxuUkYoaxBrccceI9cR8/XDJeKtZjaoTwzO6hc
 Sigt1WsbAXwkqKrj+1MFDtwNoDLxYMJXabBbF0+vhMffvpUGfyH6lwho4hynQWCyz22R
 vS+EDQadkmJlObUPcACaEcTG6cDzgvyP3O3XD6Puwp8k7AySkH56Fa/doPvU3iCx2XGU
 2wbLN+3W50vQyKeH6dAAVpV2d+7t3Di1NeXhqnWHmNgncv613Y5Pz0irL4LK5QQVkS5E
 5mjdEIuudmOooqFBotPBuHfWjbaT6ltZDwJEadgBcSS2Vh1JvPhR1UjVlxiUO3cL60Gm
 3SUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098464; x=1797703264;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r/BzKqu2OnEheyoMY73cI/NcvsY2+ik6csP/AznQEpE=;
 b=MKdNfoAsrFm4MZZg2Lb5A+3HiwouNd35LTt1KwkOA0J8lfuPXJLNP0nb754uboTD5a
 X10Ggb4Lw9G83z/JJkU/V7cdHOz5bml4Xjqmjd6F1e+stZAcMRn47swnrtjxXyWFo0UZ
 oLDy7oCecGZtDdg6icf4NvKG8CnwbHlJY6MrrMClS9zDp07LD/AeDOTKlU9gGxJd1HyD
 ckFsX08UxHXBv7h5GMIUksJvNqsPI7XqETyO+NMd784331vOHeowbOX13d8KGfOs6ew5
 KQWbH4kfwpl4QTT0ayfkQBxg13MS+dFGZsESQoD6t26sgS+NPBdNddpWdKEFIdXVjnp5
 xXgA==
X-Gm-Message-State: APuU4Z/9K1jkf+IqM2qGFlr+AH80KUnIYx9CI5XG0CzXGGFT2KTZT/90
 BwDBqi8y3BDhwVmcL6nCrUlzPVzsRNN09W4IPC6TMBUysgIFXpTP1Mapi2heBx1L4IQ=
X-Gm-Gg: AZFdTZfJpYW0v1uBa2A6rvr48L7JkgKpca0vo9afp3N756ji/qkiPYSgNJA9NEWcDug
 SIwm+LHlB52sXfzQZFlb3jLOUBMS22pK4l1pIycpaQVIeCY+q67m9AmoqhQZJyToBkcal0W+GHJ
 ZpuMqjGSpezZitMERoEUKzbtHTE7f00dVIQsLLZLOdWWAuxNDuD64zGH+3HLnwW9IpQQmk2svVw
 XSNPq36pHmiPYXBAHrQTTFqqXFNhkJPAEf3oyZYLXCNaA873ygXzTAtDRaitUwzL03e7k5FfhAF
 x3Lg4hr2VRW6CcDHQMheG3cdvJXng3B7I1h8twUQkZxZnEl3lEHf1Qnk9ZPC0dm+5w5JcKeC52W
 aqIuOVZdGL1Er2OFjxSIp7XglkCowW4vU2OsLSQa2O8ZPij5Gd4NuzPtTlH6TvhKrCpy57GSINB
 sTiOcggq/cyAZpgvONsVQJZH6lF2o7GlZovReMmStWgESjy/srmm3gosE8CxF+0WLOvwXC1VAb/
 EZZNxcLx0iQFkQxU3Nuiq36wTvwQfU7HBapt/6iLYo2c8UmFgxVTEYlAM2FEAHOPg4Wj7ZrpkvC
 8dt4PoGz993RSwO4rL8Pn3afOhZYiL3feFCwmGLBjLL839jkm6FhxB5pG4OOYCCcP/fDtqnxCM6
 bvsKre/uXOd/VhASPi+NIBni7gp6eHu+yZw==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id
 5b1f17b1804b1-4bc3686d25emr29557945e9.11.1797098464398; 
 Sat, 12 Dec 2026 10:01:04 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.01.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:01:03 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 14/20] lib/i915: Convert doc comments to gtk-doc format
Date: Sat, 12 Dec 2026 17:59:45 +0000
Message-ID: <20261212175952.61212-15-lmamrikishvili01@gmail.com>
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

Some doc comments in lib/i915 don't follow the gtk-doc format, and
building docs reports "Symbol name not found at the start of the
comment block" for them:
- gem_mmap_offset__fixed() had its short description on the symbol
  line; drop it, the description below already says the same
- the blocks of struct i915_dp_link_config and enum i915_dp_tc_mode
  in i915_dp.h start with "struct "/"enum "; remove prefix
- intel_decode() used Doxygen "\param" lines and had no symbol line;
  add the symbol line
- in perf.h and intel_decode.c, fields of struct intel_perf_devinfo
  and struct intel_decode have a "/**" comment above them, which
  gtk-doc reads as a separate doc block; turn them into plain "/*"
  comments, as struct intel_xe_perf_devinfo in xe_oa.h already does

While at it:
- gem_has_mmap_offset_type() documented @*t instead of @t
- the "\param" lines of intel_decode() named data, count and
  hw_offset, which the function doesn't take; replace them with
  @ctx
- the parameters of i915_dp_has_force_link_training_failure_debugfs()
  came after the description, so gtk-doc didn't read them as
  parameters; move them up
- document the missing fd parameter of gem_mappable_aperture_size()
- fix the "Maximu" typo in two perf.h comments

No functional changes. This removes all "Symbol name not found" warnings
for lib/i915 from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/i915/gem_mman.c     |  5 +++--
 lib/i915/i915_dp.c      |  5 +++--
 lib/i915/i915_dp.h      |  4 ++--
 lib/i915/intel_decode.c | 31 +++++++++++++++----------------
 lib/i915/perf.h         | 24 ++++++++++++------------
 5 files changed, 35 insertions(+), 34 deletions(-)

diff --git a/lib/i915/gem_mman.c b/lib/i915/gem_mman.c
index cd0c65e21..e4e4d0fd6 100644
--- a/lib/i915/gem_mman.c
+++ b/lib/i915/gem_mman.c
@@ -76,7 +76,7 @@ bool gem_has_legacy_mmap(int fd)
 /**
  * gem_has_mmap_offset_type:
  * @fd: open i915 drm file descriptor
- * @*t: pointer to mmap_offset
+ * @t: pointer to mmap_offset
  *
  * This functions checks the mmap offset type is supported or not.
  * For discrete memory only FIXED mmap_offset type is supported
@@ -579,7 +579,7 @@ void *__gem_mmap_offset__fixed(int fd, uint32_t handle, uint64_t offset,
 }
 
 /**
- * gem_mmap_offset__fixed: Used to mmap objects on discrete platforms
+ * gem_mmap_offset__fixed:
  * @fd: open i915 drm file descriptor
  * @handle: gem buffer object handle
  * @offset: offset in the gem buffer of the mmap arena
@@ -727,6 +727,7 @@ uint64_t gem_aperture_size(int fd)
 
 /**
  * gem_mappable_aperture_size:
+ * @fd: open i915 drm file descriptor
  *
  * Feature test macro to query the kernel for the mappable gpu aperture size.
  * This is the area available for GTT memory mappings.
diff --git a/lib/i915/i915_dp.c b/lib/i915/i915_dp.c
index 6294aeef0..4d01c5fe3 100644
--- a/lib/i915/i915_dp.c
+++ b/lib/i915/i915_dp.c
@@ -234,11 +234,12 @@ bool i915_dp_get_link_retrain_disabled(int drm_fd, igt_output_t *output)
 
 /**
  * i915_dp_has_force_link_training_failure_debugfs:
+ * @drmfd: file descriptor of the DRM device.
+ * @output: output to check.
+ *
  * Checks if the force link training failure debugfs
  * is available for a specific output.
  *
- * @drmfd: file descriptor of the DRM device.
- * @output: output to check.
  * Returns:
  *  true if the debugfs is available, false otherwise.
  */
diff --git a/lib/i915/i915_dp.h b/lib/i915/i915_dp.h
index 883ac346d..a9d6ef530 100644
--- a/lib/i915/i915_dp.h
+++ b/lib/i915/i915_dp.h
@@ -11,7 +11,7 @@
 #define I915_DP_UHBR10_LINK_RATE	1000000
 
 /**
- * struct i915_dp_link_config:
+ * i915_dp_link_config:
  * @lane_count: Number of lanes
  * @link_rate: Link rate in 10 kbit/s units
  *
@@ -24,7 +24,7 @@ struct i915_dp_link_config {
 };
 
 /**
- * enum i915_dp_tc_mode:
+ * i915_dp_tc_mode:
  * @I915_DP_TC_NONE: not a Type-C port, i.e. a combo or native PHY
  * @I915_DP_TC_DISCONNECTED: Type-C port with nothing connected
  * @I915_DP_TC_LEGACY: fixed DP connection on a Type-C port
diff --git a/lib/i915/intel_decode.c b/lib/i915/intel_decode.c
index 0b404ae53..c6cfec6fa 100644
--- a/lib/i915/intel_decode.c
+++ b/lib/i915/intel_decode.c
@@ -35,39 +35,39 @@
 
 /* Struct for tracking intel_decode state. */
 struct intel_decode {
-	/** stdio file where the output should land.  Defaults to stdout. */
+	/* stdio file where the output should land.  Defaults to stdout. */
 	FILE *out;
 
-	/** PCI device ID. */
+	/* PCI device ID. */
 	uint32_t devid;
 
-	/**
+	/*
 	 * Shorthand device identifier: 3 is 915, 4 is 965, 5 is
 	 * Ironlake, etc.
 	 */
 	int gen;
 
-	/** GPU address of the start of the current packet. */
+	/* GPU address of the start of the current packet. */
 	uint32_t hw_offset;
-	/** CPU virtual address of the start of the current packet. */
+	/* CPU virtual address of the start of the current packet. */
 	uint32_t *data;
-	/** DWORDs of remaining batchbuffer data starting from the packet. */
+	/* DWORDs of remaining batchbuffer data starting from the packet. */
 	uint32_t count;
 
-	/** GPU address of the start of the batchbuffer data. */
+	/* GPU address of the start of the batchbuffer data. */
 	uint32_t base_hw_offset;
-	/** CPU Virtual address of the start of the batchbuffer data. */
+	/* CPU Virtual address of the start of the batchbuffer data. */
 	uint32_t *base_data;
-	/** Number of DWORDs of batchbuffer data. */
+	/* Number of DWORDs of batchbuffer data. */
 	uint32_t base_count;
 
-	/** @{
+	/* @{
 	 * GPU head and tail pointers, which will be noted in the dump, or ~0.
 	 */
 	uint32_t head, tail;
-	/** @} */
+	/* @} */
 
-	/**
+	/*
 	 * Whether to dump the dwords after MI_BATCHBUFFER_END.
 	 *
 	 * This sometimes provides clues in corrupted batchbuffers,
@@ -3877,11 +3877,10 @@ intel_decode_set_output_file(struct intel_decode *ctx,
 }
 
 /**
- * Decodes an i830-i915 batch buffer, writing the output to stdout.
+ * intel_decode:
+ * @ctx: Struct for tracking intel_decode state
  *
- * \param data batch buffer contents
- * \param count number of DWORDs to decode in the batch buffer
- * \param hw_offset hardware address for the buffer
+ * Decodes an i830-i915 batch buffer, writing the output to stdout.
  */
 void
 intel_decode(struct intel_decode *ctx)
diff --git a/lib/i915/perf.h b/lib/i915/perf.h
index 8a71ac635..8d482d623 100644
--- a/lib/i915/perf.h
+++ b/lib/i915/perf.h
@@ -56,13 +56,13 @@ struct intel_perf_devinfo {
 	uint32_t devid;
 	uint32_t graphics_ver;
 	uint32_t revision;
-	/**
+	/*
 	 * Bit shifting required to put OA report timestamps into
 	 * timestamp_frequency (some HW generations can shift
 	 * timestamp values to the right by a number of bits).
 	 */
 	int32_t  oa_timestamp_shift;
-	/**
+	/*
 	 * On some platforms only part of the timestamp bits are valid
 	 * (on previous platforms we would get full 32bits, newer
 	 * platforms can have fewer). It's important to know when
@@ -92,49 +92,49 @@ struct intel_perf_devinfo {
 	/* Number of threads in one EU */
 	uint64_t eu_threads_count;
 
-	/**
-	 * Maximu number of slices present on this device (can be more than
+	/*
+	 * Maximum number of slices present on this device (can be more than
 	 * num_slices if some slices are fused).
 	 */
 	uint16_t max_slices;
 
-	/**
-	 * Maximu number of subslices per slice present on this device (can be more
+	/*
+	 * Maximum number of subslices per slice present on this device (can be more
 	 * than the maximum value in the num_subslices[] array if some subslices are
 	 * fused).
 	 */
 	uint16_t max_subslices_per_slice;
 
-	/**
+	/*
 	 * Stride to access subslice_masks[].
 	 */
 	uint16_t subslice_slice_stride;
 
-	/**
+	/*
 	 * Maximum number of EUs per subslice (can be more than
 	 * num_eu_per_subslice if some EUs are fused off).
 	 */
 	uint16_t max_eu_per_subslice;
 
-	/**
+	/*
 	 * Strides to access eu_masks[].
 	 */
 	uint16_t eu_slice_stride;
 	uint16_t eu_subslice_stride;
 
-	/**
+	/*
 	 * A bit mask of the slices available.
 	 */
 	uint8_t slice_masks[_DIV_ROUND_UP(INTEL_DEVICE_MAX_SLICES, 8)];
 
-	/**
+	/*
 	 * An array of bit mask of the subslices available, use subslice_slice_stride
 	 * to access this array.
 	 */
 	uint8_t subslice_masks[INTEL_DEVICE_MAX_SLICES *
 			       _DIV_ROUND_UP(INTEL_DEVICE_MAX_SUBSLICES, 8)];
 
-	/**
+	/*
 	 * An array of bit mask of EUs available, use eu_slice_stride &
 	 * eu_subslice_stride to access this array.
 	 */
-- 
2.53.0

