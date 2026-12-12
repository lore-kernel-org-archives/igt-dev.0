Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16915606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVpnLkkL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C306710F035;
	Sat, 12 Dec 2026 18:16:50 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F5D610E196
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:01:09 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc3442ac14so3654995e9.0
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098468; x=1797703268; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cYh9Zv+lVCQzLDqFj7Vaqx2jtuH3UbYIXbXpUtQh5Z8=;
 b=xVpnLkkLNNrBvQuFCiwwOxZFxAzM9b7/57S+u3O+AffDL4VMfMUD8ysmARJeiz/Pnm
 qJnHj/Sd0yomlS8vNfsw/nya8SE+MpSGKeegIqP/cmGMroccnABs5skbL1N39GVUAvKx
 GRD4peVU80/Sq1pAliWDejOTD5VJ7oU/CIBFmjD5ZyoMOGh3HKrK4QabLF9DkfQSnqyF
 iQ81YnfxqvE157Aj+u3l4+E2EyqK1oHOV6e7fxHEloY/ZSggO0Q9Mj8hvC+uHQW1VjeK
 evgsk9jyqEZmZaIZYZCjBN3DkiePjKsqiPr9pczKSYjgDldczW2WgGlyOXTzKQC4FCWu
 VZuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098468; x=1797703268;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cYh9Zv+lVCQzLDqFj7Vaqx2jtuH3UbYIXbXpUtQh5Z8=;
 b=e0VpXxRhgKy7mfUEH4RXMSJLe1++iyo4A+MBDGsVtQ8tmFKJ2wYIa5Z90O9rm5IOST
 WaVtIBYvslwdKgtCDSHK94zK2OxgrEM2y9KDU/MIjiECmigGBw1MPKjV+LDtnyEd82OC
 qWwltycbO3tLr9N/ApBKmzXGj+DKGiwdsoNCWaCZzdii+Aq2nKXSj6WYGmyiX0NQvsm4
 lZ4dcoSxrV7IAZpVdfgUgCZ6YFz7mrcHswWdaH3HHpBe4ktbPicwkrpw16zB1SXNEerG
 Yq79XLxyYvZOnNFHge/Jro6ny0i9qunrQYoeGMxbJwSRcZsHodKf+gIHu/FX5/kUykkL
 84/Q==
X-Gm-Message-State: APuU4Z9NpoiqrjiQsdXTrDB5GX3N7zCV7ZSc/bpLCr9vnW02Em+gWXek
 s6L+x3EqkgbEhauYclbZU78TeAgY4oYFfO3v5ND2Wtn7E1FT5Z4karp/CPx7X6Phi9c=
X-Gm-Gg: AZFdTZdmPJrxJ87+o+hDSRja2Nq2sqckZCw0wr7z/6lnwQJuiIstVv/on9GzBE9IDSG
 nBYcgB/2V38kBWMUpASKs15yHPQkrQHxWOW3dxIP/deHfXOjwzixYng71zB9lMjP4nsd/swQ9Ob
 6B9uEVxR4abcN9F9HiisRTONCZvglsIT+cQ9xt6KezFbdi/aO8ByrPWv1ZtHHWY3QD8Ru1KMg/w
 UAjibNWhAMtx5hv2WMI9MS5TjbB6ZrIKfMAdJSgOJz41gSDo1/2uCFCTTu2DSlxCYfhj16Rdm0W
 YiLuKk4bGGk4GE0xemc/rUZXnDp321wTS+0tAd+K4DBzFxd+GkCPgoJZNmaYsUYJZ8d/odxyyCP
 Yu/Je2A0OPKP5zIqrtprluOYiCUdVTQpf8/SOCIOfLpx4ff5VWGGAf6B0qjdb/8YhHVotKnK2b8
 h1YA9kQH90cf0/j1JOp/SUfZpR9tLSRNzXWw+oDAH9ajglCPPCrJoMEwF2RdPfCcqp3HumH237R
 QbclD92AnNdxAxY6DK7G6UC5reQXaiGNFgrKkINvJKN25+tmyU+8gtpdnBY1yqxIqwroujFDIH6
 Dbqp8onHqAj8liO2jdqPFjKHCcW5Y4HURav6j9+tVQ8+tbSc149EW2EYYXt3PmSxFFIed9MRsj6
 6LyAJf/v7G7T0
X-Received: by 2002:a05:600c:c173:b0:4bb:e7e2:ad1b with SMTP id
 5b1f17b1804b1-4bc34d3e59cmr40539835e9.6.1797098467739; 
 Sat, 12 Dec 2026 10:01:07 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.01.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:01:07 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 16/20] lib/igt_kms: Convert doc comments to gtk-doc
 format
Date: Sat, 12 Dec 2026 17:59:47 +0000
Message-ID: <20261212175952.61212-17-lmamrikishvili01@gmail.com>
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

Some doc comments in igt_kms.c and igt_kms.h use the "name - text" or
"name() - text" kernel-doc layout or have no symbol line at all, which
gtk-doc can't parse, and building docs reports "Symbol name not found
at the start of the comment block" for them. Convert them to the
gtk-doc layout: symbol line, parameters, description, then Returns.
The TODO comment inside igt_bigjoiner_possible() is not a doc comment,
so turn it into a plain "/*" comment.

While at it:
- igt_kms_get_custom_edid(), igt_get_connected_connectors(): remove the
  empty line between the symbol line and the parameters
- hardware_pipe, igt_custom_edid_type: move the value lines up, right
  under the symbol line, and the description below them
- igt_modeset_disable_all_outputs(), kmstest_force_connector_joiner(),
  igt_plane_check_prop_is_mutable(), igt_colorop_replace_prop_blob(),
  igt_colorop_set_prop_enum(), igt_assert_output_bpc_equal(),
  igt_check_output_bpc_equal(), igt_max_bpc_constraint(),
  bigjoiner_mode_found(), intel_boundary_non_joiner_mode_found(): rename
  the parameters to match the function, and drop the ones it doesn't
  take
- igt_wait_for_vblank(), igt_wait_for_vblank_count(): drop @drm_fd, the
  functions don't take it
- reset_connectors_at_exit(), kmstest_force_connector_joiner(),
  igt_colorop_get_prop(), igt_ultrajoiner_possible(): add the missing
  parameter lines
- igt_kms.h: rename the prototype parameters of
  igt_connector_event_detected() (timeout_msecs -> timeout_secs) and
  igt_ultrajoiner_possible() (drmfd -> drm_fd) to match igt_kms.c

No functional changes. This removes all "Symbol name not found" warnings
for igt_kms.c and igt_kms.h from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/igt_kms.c | 77 ++++++++++++++++++++++++++++-----------------------
 lib/igt_kms.h | 21 +++++++-------
 2 files changed, 54 insertions(+), 44 deletions(-)

diff --git a/lib/igt_kms.c b/lib/igt_kms.c
index d554d42e9..2903607e4 100644
--- a/lib/igt_kms.c
+++ b/lib/igt_kms.c
@@ -102,7 +102,9 @@
 #define DISPLAY_TILE_BLOCK 0x12
 #define MAX_NUM_COLOROPS 256
 /**
- * IGT_KMS_CONNECTOR_NAME_SIZE - Size used when a connector name is needed
+ * IGT_KMS_CONNECTOR_NAME_SIZE:
+ *
+ * Size used when a connector name is needed
  */
 #define IGT_KMS_CONNECTOR_NAME_SIZE 50
 
@@ -663,9 +665,7 @@ const struct edid *igt_kms_get_aspect_ratio_edid(void)
 
 /**
  * igt_kms_get_custom_edid:
- *
  * @edid: enum to specify which edid block is required
- * returns pointer to requested edid block
  *
  * Returns: Required edid
  */
@@ -1573,6 +1573,7 @@ void kmstest_set_vt_text_mode(void)
 
 /**
  * reset_connectors_at_exit:
+ * @sig: Signal
  *
  * Exit handler used to remove any forced state from the connectors.
  */
@@ -1752,7 +1753,9 @@ static bool connector_attr_set_sysfs(int drm_fd,
 }
 
 /**
- * dump_connector_attrs: Display on debug log all the connector attributes
+ * dump_connector_attrs:
+ *
+ * Display on debug log all the connector attributes
  */
 void dump_connector_attrs(void)
 {
@@ -1849,8 +1852,9 @@ static bool force_connector_joiner(int drm_fd,
 
 /**
  * kmstest_force_connector_joiner:
- * @fd: drm file descriptor
+ * @drm_fd: drm file descriptor
  * @connector: connector
+ * @joined_pipes: joiner state
  *
  * Enable force joiner state on the specified connector
  * and install exit handler for resetting
@@ -3461,7 +3465,7 @@ drmModeModeInfo *igt_std_1024_mode_get(int vrefresh)
 
 /**
  * igt_modeset_disable_all_outputs:
- * @diplay: igt display structure
+ * @display: igt display structure
  *
  * Modeset to disable all output
  *
@@ -4382,6 +4386,7 @@ uint64_t igt_plane_get_prop(igt_plane_t *plane, enum igt_atomic_plane_properties
 
 /**
  * igt_colorop_get_prop:
+ * @display: a pointer to an #igt_display_t structure.
  * @colorop: Target colorop.
  * @prop: Property to check.
  *
@@ -4462,7 +4467,7 @@ void igt_plane_set_prop_enum(igt_plane_t *plane,
 /**
  * igt_plane_check_prop_is_mutable:
  * @plane: Target plane.
- * @prop: Property to check.
+ * @igt_prop: Property to check.
  *
  * Check if a plane supports a given property and if this property is mutable.
  *
@@ -4565,7 +4570,7 @@ igt_plane_replace_prop_blob(igt_plane_t *plane, enum igt_atomic_plane_properties
 
 /**
  * igt_colorop_replace_prop_blob:
- * @plane: colorop to set property on.
+ * @colorop: colorop to set property on.
  * @prop: property for which the blob will be replaced.
  * @ptr: Pointer to contents for the property.
  * @length: Length of contents.
@@ -4649,7 +4654,7 @@ bool igt_colorop_try_prop_enum(igt_colorop_t *colorop,
 
 /**
  * igt_colorop_set_prop_enum:
- * @plane: Target plane.
+ * @colorop: Target colorop.
  * @prop: Property to check.
  * @val: Value to set.
  *
@@ -6002,7 +6007,6 @@ static int __igt_vblank_wait(int drm_fd, int crtc_index, int count,
 
 /**
  * igt_wait_for_vblank_count:
- * @drm_fd: A drm file descriptor
  * @crtc: the CRTC
  * @count: Number of vblanks to wait on
  *
@@ -6031,7 +6035,6 @@ void igt_wait_for_vblank_ts_seq(igt_crtc_t *crtc, uint64_t *ts_ns, unsigned int
 
 /**
  * igt_wait_for_vblank:
- * @drm_fd: A drm file descriptor
  * @crtc: the CRTC
  *
  * See #igt_wait_for_vblank_count for more details
@@ -7127,9 +7130,8 @@ static unsigned int get_current_bpc(igt_crtc_t *crtc, igt_output_t *output,
 
 /**
  * igt_assert_output_bpc_equal:
- * @drmfd: A drm file descriptor
- * @pipe: Display pipe
- * @output_name: Name of the libdrm connector we're going to use
+ * @crtc: the CRTC
+ * @output: target output
  * @bpc: BPC to compare with max & current bpc
  *
  * Assert if crtc's current bpc is not matched with the requested one.
@@ -7145,9 +7147,8 @@ void igt_assert_output_bpc_equal(igt_crtc_t *crtc, igt_output_t *output,
 
 /**
  * igt_check_output_bpc_equal:
- * @drmfd: A drm file descriptor
- * @pipe: Display pipe
- * @output_name: Name of the libdrm connector we're going to use
+ * @crtc: the CRTC
+ * @output: target output
  * @bpc: BPC to compare with max & current bpc
  *
  * This is similar to igt_assert_output_bpc_equal, instead of assert
@@ -7168,7 +7169,7 @@ bool igt_check_output_bpc_equal(igt_crtc_t *crtc, igt_output_t *output,
 /**
  * igt_max_bpc_constraint:
  * @display: a pointer to an #igt_display_t structure
- * @pipe: Display pipe
+ * @crtc: the CRTC
  * @output: Target output
  * @bpc: BPC to compare with max & current bpc
  *
@@ -7415,7 +7416,7 @@ static bool mode_needs_joiner_exception(int drm_fd, drmModeModeInfo *mode)
  */
 bool igt_bigjoiner_possible(int drm_fd, drmModeModeInfo *mode, int max_dotclock)
 {
-	/**
+	/*
 	 * TODO: remove mode_needs_joiner_exception() once IGT can estimate
 	 * DSC parameters accurately
 	 */
@@ -7428,7 +7429,7 @@ bool igt_bigjoiner_possible(int drm_fd, drmModeModeInfo *mode, int max_dotclock)
  * bigjoiner_mode_found:
  * @drm_fd: drm file descriptor
  * @connector: libdrm connector
- * @max_dot_clock: max dot clock frequency
+ * @max_dotclock: max dot clock frequency
  * @mode: libdrm mode to be filled
  *
  * Finds the first connector mode that requires bigjoiner support based on
@@ -7456,7 +7457,7 @@ bool bigjoiner_mode_found(int drm_fd, drmModeConnector *connector,
  * intel_boundary_non_joiner_mode_found:
  * @drm_fd: drm file descriptor
  * @connector: libdrm connector
- * @max_dot_clock: max dot clock frequency
+ * @max_dotclock: max dot clock frequency
  * @mode: libdrm mode to be filled
  *
  * Check if connector supports a mode at the platform's maximum single-pipe
@@ -7523,6 +7524,7 @@ bool igt_is_joiner_enabled_for_pipe(int drmfd, enum hardware_pipe pipe)
 
 /**
  * igt_ultrajoiner_possible:
+ * @drm_fd: drm file descriptor
  * @mode: libdrm mode
  * @max_dotclock: Max pixel clock frequency
  *
@@ -8103,10 +8105,12 @@ drmModePropertyBlobRes *igt_get_writeback_formats_blob(igt_output_t *output)
 }
 
 /**
- * igt_get_writeback_fb_id - Get writeback framebuffer ID
- * @display: display structure
+ * igt_get_writeback_fb_id:
+ * @output: output structure
  *
- * Returns the framebuffer ID for writeback capture, or 0 if none configured.
+ * Get writeback framebuffer ID.
+ *
+ * Returns: the framebuffer ID for writeback capture, or 0 if none configured.
  */
 uint64_t igt_get_writeback_fb_id(igt_output_t *output)
 {
@@ -8114,7 +8118,7 @@ uint64_t igt_get_writeback_fb_id(igt_output_t *output)
 }
 
 /**
- * igt_detach_crtc - Detach the crtc from the output
+ * igt_detach_crtc:
  * @display: display structure
  * @output: output structure
  *
@@ -8130,9 +8134,11 @@ void igt_detach_crtc(igt_display_t *display, igt_output_t *output)
 }
 
 /**
- * igt_get_and_wait_out_fence - Get and wait for the out fence
+ * igt_get_and_wait_out_fence:
  * @output: output structure
  *
+ * Get and wait for the out fence.
+ *
  * wait for fence from the writeback.
  */
 void igt_get_and_wait_out_fence(igt_output_t *output)
@@ -8367,7 +8373,6 @@ bool igt_wait_for_connector_status(int drm_fd, unsigned int connector_id, double
 
 /**
  * igt_get_connected_connectors:
- *
  * @drm_fd: DRM file descriptor
  * @connector_ids: Out pointer for the array of connector ids connected. The function
  * will allocate and store the pointer in this out pointer. The caller is
@@ -8530,13 +8535,14 @@ uint32_t igt_get_connector_id_from_mst_path(int drm_fd, const void *mst_path)
 }
 
 /**
- * array_contains() - Search an element in the array
- *
+ * array_contains:
  * @array: Pointer to the array to search into
  * @array_len: Length of the array
  * @value: Value to search in the array
  *
- * Returns true if @array contains @value
+ * Search an element in the array.
+ *
+ * Returns: true if @array contains @value
  */
 static bool array_contains(const uint32_t *array, int array_len, uint32_t value)
 {
@@ -8550,8 +8556,7 @@ static bool array_contains(const uint32_t *array, int array_len, uint32_t value)
 }
 
 /**
- * get_array_diff() - Compute and return the set difference between two arrays
- *
+ * get_array_diff:
  * @array_a: Pointer to the first array to compare
  * @array_a_len: Length of the first array
  * @array_b: Pointer to the second array to compare
@@ -8559,7 +8564,9 @@ static bool array_contains(const uint32_t *array, int array_len, uint32_t value)
  * @diff: Out pointer returning a array of items in @array_a but not
  *        in @array_b. Can be NULL to only count the elements.
  *
- * Returns the number of element which are in @array_a but not in @array_b.
+ * Compute and return the set difference between two arrays.
+ *
+ * Returns: the number of element which are in @array_a but not in @array_b.
  */
 int
 get_array_diff(const uint32_t *array_a, int array_a_len, const uint32_t *array_b, int array_b_len,
@@ -8630,13 +8637,15 @@ int kms_wait_for_new_connectors(uint32_t **newly_connected,
 }
 
 /**
- * igt_get_crtc_index_from_connector_id() - Get a pipe from the connector id
+ * igt_get_crtc_index_from_connector_id:
  * @drm_fd: drm file descriptor to which the connector belongs
  * @connector_id: connector to inspect
  *
+ * Get a pipe from the connector id.
  * Assert if:
  * - CRTC_ID property is not found
  * - CRTC_ID property don't have the DRM_MODE_PROP_OBJECT flag
+ *
  * Returns: 0 if the connector is not connected to any pipe
  */
 int igt_get_crtc_index_from_connector_id(int drm_fd, int connector_id)
diff --git a/lib/igt_kms.h b/lib/igt_kms.h
index 4e4005665..08dec76dd 100644
--- a/lib/igt_kms.h
+++ b/lib/igt_kms.h
@@ -45,6 +45,8 @@
 /* Low-level helpers with kmstest_ prefix */
 
 /**
+ * LOCAL_DRM_CLIENT_CAP_CURSOR_PLANE_HOTSPOT:
+ *
  * Clients which do set cursor hotspot and treat the cursor plane
  * like a mouse cursor should set this property.
  */
@@ -52,12 +54,6 @@
 
 /**
  * hardware_pipe:
- *
- * GPU vendor-specific hardware pipe, which may be different from the CRTC
- * index. Only code and tests that specifically need to know the pipe should use
- * this, and conditional to the device in question. Defaults to matching the
- * CRTC index, but do not rely on it.
- *
  * @PIPE_NONE: Invalid pipe, used for disconnecting a output from a pipe.
  * @PIPE_A: First crtc.
  * @PIPE_B: Second crtc.
@@ -76,6 +72,11 @@
  * @PIPE_O: Fifteenth crtc.
  * @PIPE_P: Sixteenth crtc.
  * @IGT_MAX_PIPES: Max number of pipes allowed.
+ *
+ * GPU vendor-specific hardware pipe, which may be different from the CRTC
+ * index. Only code and tests that specifically need to know the pipe should use
+ * this, and conditional to the device in question. Defaults to matching the
+ * CRTC index, but do not rely on it.
  */
 enum hardware_pipe {
         PIPE_NONE = -1,
@@ -111,14 +112,14 @@ enum port {
 
 /**
  * igt_custom_edid_type:
- *
- * Enum used for the helper function igt_custom_edid_type
  * @IGT_CUSTOM_EDID_BASE: Returns base edid
  * @IGT_CUSTOM_EDID_FULL: Returns edid with full list of standard timings.
  * @IGT_CUSTOM_EDID_ALT: Returns alternate edid
  * @IGT_CUSTOM_EDID_HDMI_AUDIO: Returns edid with HDMI audio block
  * @IGT_CUSTOM_EDID_DP_AUDIO: Returns edid with DP audio block
  * @IGT_CUSTOM_EDID_ASPECT_RATIO: Returns base edid with apect ratio data block
+ *
+ * Enum used for the helper function igt_custom_edid_type
  */
 enum igt_custom_edid_type {
 	IGT_CUSTOM_EDID_BASE,
@@ -1269,7 +1270,7 @@ bool igt_hotplug_detected(struct udev_monitor *mon,
 bool igt_lease_change_detected(struct udev_monitor *mon,
 			       int timeout_secs);
 bool igt_connector_event_detected(struct udev_monitor *mon, uint32_t conn_id,
-				  uint32_t prop_id, int timeout_msecs);
+				  uint32_t prop_id, int timeout_secs);
 void igt_flush_uevents(struct udev_monitor *mon);
 void igt_cleanup_uevents(struct udev_monitor *mon);
 bool igt_kms_poll_save(void);
@@ -1394,7 +1395,7 @@ bool bigjoiner_mode_found(int drm_fd, drmModeConnector *connector,
 bool intel_boundary_non_joiner_mode_found(int drm_fd, drmModeConnector *connector,
 					   int max_dotclock, drmModeModeInfo *mode);
 bool igt_is_joiner_enabled_for_pipe(int drmfd, enum hardware_pipe pipe);
-bool igt_ultrajoiner_possible(int drmfd, drmModeModeInfo *mode, int max_dotclock);
+bool igt_ultrajoiner_possible(int drm_fd, drmModeModeInfo *mode, int max_dotclock);
 bool ultrajoiner_mode_found(int drm_fd, drmModeConnector *connector,
 			  int max_dotclock, drmModeModeInfo *mode);
 bool igt_has_force_joiner_debugfs(int drmfd, char *conn_name);
-- 
2.53.0

