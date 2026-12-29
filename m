Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A39C606FC96
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 16:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DLl//MgU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 032B910EBC3;
	Tue, 29 Dec 2026 16:22:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48DFD10F7DB
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 16:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798561176; x=1830097176;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DB/E3q9LJj0LpnA8W7V6BY5hiVV1tBwwT0ldqGYDcyk=;
 b=DLl//MgUpxpZOMYgVRazSuW9fFIQk+YnXPD5bEai5jj5RBY9xVCo6L2y
 5/5JBmZmfI+SJx8Po337y3Q6W3MwQw4Wqr5dkC1ej8PYOaYCWEgYgPbBy
 6HlzxA0t2cyMFzncr5DhqkeaVZ0aZolMJCiNnvb1IuqGL16HqxSbdZftf
 mGegL0PYizln3hRnzC5FbTf7GvFFx1Rhe7Ug/AgOwVmVpMd8mQYWMr0HX
 bLg5Th9j01QHbfo6T9c/QLpSvCDDOXaynLx0Jge8JXu+ormnoD1LAdz7z
 jRoArMAQ3QR/ExsjLf2IUbhjpug9EoPcFSwm3c1CCTHbe7wwifWnMYTm7 Q==;
X-CSE-ConnectionGUID: E8XpUuQhRfiyjGyzF3yVPw==
X-CSE-MsgGUID: zohL2awRRVG0Dsnd0QFVdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7407909"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7407909"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:36 -0800
X-CSE-ConnectionGUID: /H6T/FHETV6ECTidU4bNOA==
X-CSE-MsgGUID: kpEYHwVkRluKhhd2Ss6QWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="22226774"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:35 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t v2 2/9] lib/xe/xe_sriov_vgpu_blob: Add VGPU profiles
 blob builder
Date: Tue, 29 Dec 2026 17:19:12 +0100
Message-ID: <20261229161920.209569-3-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
References: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Xe PF driver can import VGPU profile definitions from a binary
blob encoded as nested GuC-style KLVs. To test that interface we need
a way to produce such blobs, both valid ones and intentionally
malformed ones.

Add a builder that can encode the blob version and the profile
definitions described by struct xe_vgpu_profile_def. To support
negative testing, the definition can list any KLVs to omit, including
the optional ones, so tests can check what the driver really requires.
The encoder can also duplicate selected KLVs, set reserved bits in
device IDs, add an unknown KLV, or encode a name or a description
without the terminating NUL, so it takes exactly as many dwords as it
has characters. The raw KLV and dword helpers allow tests to craft
other malformed layouts.

The KLV keys mirror the driver ABI described in the kernel
xe_sriov_pf_profiles.c and abi/xe_driver_klvs_abi.h.

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
v2:
  - Replace the XE_VGPU_FLAW_OMIT_* flaws with a generic omit mask in the
    profile definition, so any KLV can be dropped (Piotr)
  - Add flaws to encode a name or description without the terminating NUL
  - Make xe_vgpu_blob_add_dwords() safe for zero length (Piotr)
---
 lib/meson.build             |   1 +
 lib/xe/xe_sriov_vgpu_blob.c | 240 ++++++++++++++++++++++++++++++++++++
 lib/xe/xe_sriov_vgpu_blob.h | 187 ++++++++++++++++++++++++++++
 3 files changed, 428 insertions(+)
 create mode 100644 lib/xe/xe_sriov_vgpu_blob.c
 create mode 100644 lib/xe/xe_sriov_vgpu_blob.h

diff --git a/lib/meson.build b/lib/meson.build
index c34917bf2..f041908d8 100644
--- a/lib/meson.build
+++ b/lib/meson.build
@@ -140,6 +140,7 @@ lib_sources = [
 	'xe/xe_sriov_admin.c',
 	'xe/xe_sriov_debugfs.c',
 	'xe/xe_sriov_provisioning.c',
+	'xe/xe_sriov_vgpu_blob.c',
 	'xe/xe_util.c',
 	'xe/xe_wa.c',
 
diff --git a/lib/xe/xe_sriov_vgpu_blob.c b/lib/xe/xe_sriov_vgpu_blob.c
new file mode 100644
index 000000000..284fb6b75
--- /dev/null
+++ b/lib/xe/xe_sriov_vgpu_blob.c
@@ -0,0 +1,240 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <stdlib.h>
+#include <string.h>
+
+#include "igt_aux.h"
+#include "igt_core.h"
+#include "xe/xe_sriov_vgpu_blob.h"
+
+/**
+ * SECTION:xe_sriov_vgpu_blob
+ * @short_description: VGPU profiles blob builder
+ * @title: Xe SR-IOV VGPU profiles blob
+ * @include: xe/xe_sriov_vgpu_blob.h
+ *
+ * Helpers to encode VGPU profile definitions into the binary blob that can be
+ * imported by the Xe PF driver, including helpers to produce intentionally
+ * malformed blobs for negative testing.
+ */
+
+#define KLV_KEY_SHIFT	16
+
+static uint32_t klv_header(uint16_t key, uint16_t len)
+{
+	return ((uint32_t)key << KLV_KEY_SHIFT) | len;
+}
+
+/**
+ * xe_vgpu_blob_init - Initialize an empty blob
+ * @blob: the blob
+ */
+void xe_vgpu_blob_init(struct xe_vgpu_blob *blob)
+{
+	memset(blob, 0, sizeof(*blob));
+}
+
+/**
+ * xe_vgpu_blob_fini - Release the blob memory
+ * @blob: the blob
+ */
+void xe_vgpu_blob_fini(struct xe_vgpu_blob *blob)
+{
+	free(blob->dw);
+	memset(blob, 0, sizeof(*blob));
+}
+
+/**
+ * xe_vgpu_blob_size - Get the blob size in bytes
+ * @blob: the blob
+ *
+ * Return: number of bytes of the blob.
+ */
+size_t xe_vgpu_blob_size(const struct xe_vgpu_blob *blob)
+{
+	return blob->len * sizeof(uint32_t);
+}
+
+/**
+ * xe_vgpu_blob_add_dwords - Append raw dwords to the blob
+ * @blob: the blob
+ * @dw: dwords to append
+ * @len: number of dwords
+ */
+void xe_vgpu_blob_add_dwords(struct xe_vgpu_blob *blob, const uint32_t *dw, size_t len)
+{
+	if (!len)
+		return;
+
+	if (blob->len + len > blob->cap) {
+		size_t cap = blob->cap ? blob->cap : 64;
+
+		while (cap < blob->len + len)
+			cap *= 2;
+		blob->dw = realloc(blob->dw, cap * sizeof(*blob->dw));
+		igt_assert(blob->dw);
+		blob->cap = cap;
+	}
+
+	memcpy(blob->dw + blob->len, dw, len * sizeof(*dw));
+	blob->len += len;
+}
+
+/**
+ * xe_vgpu_blob_add_klv - Append a KLV to the blob
+ * @blob: the blob
+ * @key: KLV key
+ * @value: KLV value dwords
+ * @len: number of dwords in @value
+ */
+void xe_vgpu_blob_add_klv(struct xe_vgpu_blob *blob, uint16_t key,
+			  const uint32_t *value, uint16_t len)
+{
+	uint32_t hdr = klv_header(key, len);
+
+	xe_vgpu_blob_add_dwords(blob, &hdr, 1);
+	if (len)
+		xe_vgpu_blob_add_dwords(blob, value, len);
+}
+
+/**
+ * xe_vgpu_blob_add_version - Append the blob version KLV
+ * @blob: the blob
+ * @major: major version
+ * @minor: minor version
+ */
+void xe_vgpu_blob_add_version(struct xe_vgpu_blob *blob, uint16_t major, uint16_t minor)
+{
+	uint32_t v = ((uint32_t)major << 16) | minor;
+
+	xe_vgpu_blob_add_klv(blob, XE_VGPU_KLV_BLOB_VERSION, &v, 1);
+}
+
+static void add_u32(struct xe_vgpu_blob *blob, uint16_t key, uint32_t val)
+{
+	xe_vgpu_blob_add_klv(blob, key, &val, 1);
+}
+
+static void add_u64(struct xe_vgpu_blob *blob, uint16_t key, uint64_t val)
+{
+	uint32_t v[2] = { (uint32_t)val, (uint32_t)(val >> 32) };
+
+	xe_vgpu_blob_add_klv(blob, key, v, 2);
+}
+
+static void add_string(struct xe_vgpu_blob *blob, uint16_t key, const char *str, bool nul)
+{
+	size_t len = strlen(str) + (nul ? 1 : 0);
+	size_t dwords = DIV_ROUND_UP(len, sizeof(uint32_t));
+	uint32_t *buf = calloc(dwords, sizeof(*buf));
+
+	igt_assert(buf);
+	memcpy(buf, str, len);
+	igt_assert(dwords <= UINT16_MAX);
+	xe_vgpu_blob_add_klv(blob, key, buf, dwords);
+	free(buf);
+}
+
+static void add_group(struct xe_vgpu_blob *blob, uint16_t key, const struct xe_vgpu_blob *inner)
+{
+	igt_assert(inner->len <= UINT16_MAX);
+	xe_vgpu_blob_add_klv(blob, key, inner->dw, inner->len);
+}
+
+/**
+ * xe_vgpu_blob_add_profile_flawed - Append an intentionally defective VGPU profile
+ * @blob: the blob
+ * @def: the profile definition
+ * @flaws: bitmask of &enum xe_vgpu_profile_flaw to inject
+ *
+ * The profile is encoded as a XE_VGPU_KLV_PROFILE group KLV, with the defects
+ * described by @flaws injected during encoding. Intended for negative testing.
+ */
+void xe_vgpu_blob_add_profile_flawed(struct xe_vgpu_blob *blob,
+				     const struct xe_vgpu_profile_def *def,
+				     unsigned int flaws)
+{
+	const unsigned int f = flaws;
+	const unsigned int o = def->omit;
+	struct xe_vgpu_blob profile, pf, vf;
+	unsigned int n;
+
+	xe_vgpu_blob_init(&profile);
+	xe_vgpu_blob_init(&pf);
+	xe_vgpu_blob_init(&vf);
+
+	/* PF config */
+	if (!(o & XE_VGPU_OMIT_PF_EQ))
+		add_u32(&pf, XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM, def->pf.eq);
+	if (!(o & XE_VGPU_OMIT_PF_PT))
+		add_u32(&pf, XE_VGPU_KLV_VF_CFG_PREEMPT_TIMEOUT, def->pf.pt);
+	if (!(o & XE_VGPU_OMIT_PF_PRIO))
+		add_u32(&pf, XE_VGPU_KLV_VF_CFG_SCHED_PRIORITY, def->pf.priority);
+
+	/* VF config */
+	if (!(o & XE_VGPU_OMIT_VF_EQ))
+		add_u32(&vf, XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM, def->vf.eq);
+	if (!(o & XE_VGPU_OMIT_VF_PT))
+		add_u32(&vf, XE_VGPU_KLV_VF_CFG_PREEMPT_TIMEOUT, def->vf.pt);
+	if (!(o & XE_VGPU_OMIT_VF_PRIO))
+		add_u32(&vf, XE_VGPU_KLV_VF_CFG_SCHED_PRIORITY, def->vf.priority);
+	if (!(o & XE_VGPU_OMIT_VF_GGTT))
+		add_u64(&vf, XE_VGPU_KLV_VF_CFG_GGTT_SIZE, def->vf.ggtt_size);
+	if (!(o & XE_VGPU_OMIT_VF_VRAM))
+		add_u64(&vf, XE_VGPU_KLV_VF_CFG_LMEM_SIZE, def->vf.vram_size);
+	if (!(o & XE_VGPU_OMIT_VF_CTXS))
+		add_u32(&vf, XE_VGPU_KLV_VF_CFG_NUM_CONTEXTS, def->vf.num_ctxs);
+	if (!(o & XE_VGPU_OMIT_VF_DBS))
+		add_u32(&vf, XE_VGPU_KLV_VF_CFG_NUM_DOORBELLS, def->vf.num_dbs);
+	if (f & XE_VGPU_FLAW_DUP_VF_EQ)
+		add_u32(&vf, XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM, def->vf.eq);
+
+	/* profile */
+	if (!(o & XE_VGPU_OMIT_NAME))
+		add_string(&profile, XE_VGPU_KLV_NAME_ID, def->name,
+			   !(f & XE_VGPU_FLAW_NAME_NO_NUL));
+	if (f & XE_VGPU_FLAW_DUP_NAME)
+		add_string(&profile, XE_VGPU_KLV_NAME_ID, def->name, true);
+	if (!(o & XE_VGPU_OMIT_DEVIDS)) {
+		uint32_t ids[XE_VGPU_KLV_DEVIDS_MAX] = {};
+
+		igt_assert(def->num_devids && def->num_devids <= XE_VGPU_KLV_DEVIDS_MAX);
+		for (n = 0; n < def->num_devids; n++)
+			ids[n] = def->devids[n];
+		if (f & XE_VGPU_FLAW_DEVID_MBZ)
+			ids[0] |= 1u << 16;
+		xe_vgpu_blob_add_klv(&profile, XE_VGPU_KLV_DEVIDS, ids, def->num_devids);
+	}
+	if (!(o & XE_VGPU_OMIT_NUM_VFS))
+		add_u32(&profile, XE_VGPU_KLV_NUM_VFS, def->num_vfs);
+	if (def->desc)
+		add_string(&profile, XE_VGPU_KLV_DESCRIPTION, def->desc,
+			   !(f & XE_VGPU_FLAW_DESC_NO_NUL));
+	if (!(o & XE_VGPU_OMIT_PF_CONFIG))
+		add_group(&profile, XE_VGPU_KLV_PF_CONFIG, &pf);
+	if (!(o & XE_VGPU_OMIT_VF_CONFIG))
+		add_group(&profile, XE_VGPU_KLV_VF_CONFIG, &vf);
+	if (f & XE_VGPU_FLAW_UNKNOWN_KLV)
+		add_u32(&profile, 0xf0ff, 1);
+
+	add_group(blob, XE_VGPU_KLV_PROFILE, &profile);
+
+	xe_vgpu_blob_fini(&vf);
+	xe_vgpu_blob_fini(&pf);
+	xe_vgpu_blob_fini(&profile);
+}
+
+/**
+ * xe_vgpu_blob_add_profile - Append an encoded VGPU profile to the blob
+ * @blob: the blob
+ * @def: the profile definition
+ *
+ * The profile is encoded as a XE_VGPU_KLV_PROFILE group KLV.
+ */
+void xe_vgpu_blob_add_profile(struct xe_vgpu_blob *blob, const struct xe_vgpu_profile_def *def)
+{
+	xe_vgpu_blob_add_profile_flawed(blob, def, 0);
+}
diff --git a/lib/xe/xe_sriov_vgpu_blob.h b/lib/xe/xe_sriov_vgpu_blob.h
new file mode 100644
index 000000000..fbc5809c2
--- /dev/null
+++ b/lib/xe/xe_sriov_vgpu_blob.h
@@ -0,0 +1,187 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef __XE_SRIOV_VGPU_BLOB_H__
+#define __XE_SRIOV_VGPU_BLOB_H__
+
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdint.h>
+
+/*
+ * VGPU profiles blob format, as accepted by the Xe PF driver.
+ *
+ * The blob is a stream of little-endian 32-bit KLVs (key, length, value),
+ * where the 16 MSB of the first dword is the key and the 16 LSB is the number
+ * of value dwords that follow. The profile definitions are nested KLVs:
+ *
+ *   XE_VGPU_KLV_BLOB_VERSION
+ *   XE_VGPU_KLV_PROFILE
+ *     XE_VGPU_KLV_NAME_ID, _DEVIDS, _NUM_VFS, _DESCRIPTION
+ *     XE_VGPU_KLV_PF_CONFIG
+ *       GUC_KLV_VF_CFG_{EXEC_QUANTUM,PREEMPT_TIMEOUT,SCHED_PRIORITY}
+ *     XE_VGPU_KLV_VF_CONFIG
+ *       GUC_KLV_VF_CFG_{EXEC_QUANTUM,PREEMPT_TIMEOUT,SCHED_PRIORITY,
+ *                       GGTT_SIZE,LMEM_SIZE,NUM_CONTEXTS,NUM_DOORBELLS}
+ *
+ * See "VGPU Profile Blob Format" in drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+ * and "Xe Driver KLVs" in drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h.
+ */
+#define XE_VGPU_KLV_PROFILE		0xf0c0u
+#define XE_VGPU_KLV_NAME_ID		0xf0c1u
+#define XE_VGPU_KLV_NUM_VFS		0xf0c2u
+#define XE_VGPU_KLV_DESCRIPTION		0xf0c3u
+#define XE_VGPU_KLV_PF_CONFIG		0xf0c4u
+#define XE_VGPU_KLV_VF_CONFIG		0xf0c5u
+#define XE_VGPU_KLV_BLOB_VERSION	0xf0c6u
+#define XE_VGPU_KLV_DEVIDS		0xf0c7u
+
+#define XE_VGPU_KLV_NAME_MAX_CHARS	15
+#define XE_VGPU_KLV_DESC_MAX_CHARS	255
+#define XE_VGPU_KLV_DEVIDS_MAX		64
+
+#define XE_VGPU_BLOB_VERSION_MAJOR	1
+#define XE_VGPU_BLOB_VERSION_MINOR	0
+
+#define XE_VGPU_BLOB_MAX_SIZE		(64 * 1024)
+#define XE_VGPU_PROFILES_MAX		64
+
+#define XE_VGPU_KLV_VF_CFG_GGTT_SIZE		0x0002u
+#define XE_VGPU_KLV_VF_CFG_LMEM_SIZE		0x0003u
+#define XE_VGPU_KLV_VF_CFG_NUM_CONTEXTS		0x0004u
+#define XE_VGPU_KLV_VF_CFG_NUM_DOORBELLS	0x0006u
+#define XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM		0x8a01u
+#define XE_VGPU_KLV_VF_CFG_PREEMPT_TIMEOUT	0x8a02u
+#define XE_VGPU_KLV_VF_CFG_SCHED_PRIORITY	0x8a0cu
+
+/**
+ * struct xe_vgpu_blob - growable VGPU profiles blob under construction
+ * @dw: blob content as an array of dwords
+ * @len: number of dwords in use
+ * @cap: number of dwords allocated
+ */
+struct xe_vgpu_blob {
+	uint32_t *dw;
+	size_t len;
+	size_t cap;
+};
+
+/**
+ * enum xe_vgpu_omit - KLVs that are not emitted for a generated profile
+ * @XE_VGPU_OMIT_NAME: don't emit the name KLV
+ * @XE_VGPU_OMIT_DEVIDS: don't emit the device IDs KLV
+ * @XE_VGPU_OMIT_NUM_VFS: don't emit the number of VFs KLV
+ * @XE_VGPU_OMIT_PF_CONFIG: don't emit the whole PF configuration group
+ * @XE_VGPU_OMIT_VF_CONFIG: don't emit the whole VF configuration group
+ * @XE_VGPU_OMIT_PF_EQ: don't emit the PF execution quantum
+ * @XE_VGPU_OMIT_PF_PT: don't emit the PF preemption timeout
+ * @XE_VGPU_OMIT_PF_PRIO: don't emit the PF scheduling priority
+ * @XE_VGPU_OMIT_VF_EQ: don't emit the VF execution quantum
+ * @XE_VGPU_OMIT_VF_PT: don't emit the VF preemption timeout
+ * @XE_VGPU_OMIT_VF_PRIO: don't emit the VF scheduling priority
+ * @XE_VGPU_OMIT_VF_GGTT: don't emit the VF GGTT size
+ * @XE_VGPU_OMIT_VF_VRAM: don't emit the VF VRAM size
+ * @XE_VGPU_OMIT_VF_CTXS: don't emit the VF number of contexts
+ * @XE_VGPU_OMIT_VF_DBS: don't emit the VF number of doorbells
+ * @XE_VGPU_OMIT_OPTIONAL: all KLVs that the driver doesn't require on any
+ *                         device, the description is omitted by setting
+ *                         &xe_vgpu_profile_def.desc to NULL
+ *
+ * Whether omitting a KLV makes the profile invalid depends on the driver, see
+ * "DOC: VGPU Profile Blob Format" there.
+ */
+enum xe_vgpu_omit {
+	XE_VGPU_OMIT_NAME	= 1 << 0,
+	XE_VGPU_OMIT_DEVIDS	= 1 << 1,
+	XE_VGPU_OMIT_NUM_VFS	= 1 << 2,
+	XE_VGPU_OMIT_PF_CONFIG	= 1 << 3,
+	XE_VGPU_OMIT_VF_CONFIG	= 1 << 4,
+	XE_VGPU_OMIT_PF_EQ	= 1 << 5,
+	XE_VGPU_OMIT_PF_PT	= 1 << 6,
+	XE_VGPU_OMIT_PF_PRIO	= 1 << 7,
+	XE_VGPU_OMIT_VF_EQ	= 1 << 8,
+	XE_VGPU_OMIT_VF_PT	= 1 << 9,
+	XE_VGPU_OMIT_VF_PRIO	= 1 << 10,
+	XE_VGPU_OMIT_VF_GGTT	= 1 << 11,
+	XE_VGPU_OMIT_VF_VRAM	= 1 << 12,
+	XE_VGPU_OMIT_VF_CTXS	= 1 << 13,
+	XE_VGPU_OMIT_VF_DBS	= 1 << 14,
+	XE_VGPU_OMIT_OPTIONAL	= XE_VGPU_OMIT_PF_PRIO | XE_VGPU_OMIT_VF_PRIO |
+				  XE_VGPU_OMIT_VF_DBS,
+};
+
+/**
+ * enum xe_vgpu_profile_flaw - intentional defects of a generated profile
+ * @XE_VGPU_FLAW_DUP_NAME: emit the name KLV twice
+ * @XE_VGPU_FLAW_DUP_VF_EQ: emit the VF execution quantum twice
+ * @XE_VGPU_FLAW_UNKNOWN_KLV: add an unknown KLV at the end of the profile,
+ *                            which the driver is expected to ignore
+ * @XE_VGPU_FLAW_DEVID_MBZ: set reserved bits in the first device ID dword
+ * @XE_VGPU_FLAW_NAME_NO_NUL: don't add the terminating NUL after the name, so
+ *                            a name with 4 * N characters fits in N dwords
+ * @XE_VGPU_FLAW_DESC_NO_NUL: don't add the terminating NUL after the
+ *                            description, like for the name
+ */
+enum xe_vgpu_profile_flaw {
+	XE_VGPU_FLAW_DUP_NAME		= 1 << 0,
+	XE_VGPU_FLAW_DUP_VF_EQ		= 1 << 1,
+	XE_VGPU_FLAW_UNKNOWN_KLV	= 1 << 2,
+	XE_VGPU_FLAW_DEVID_MBZ		= 1 << 3,
+	XE_VGPU_FLAW_NAME_NO_NUL	= 1 << 4,
+	XE_VGPU_FLAW_DESC_NO_NUL	= 1 << 5,
+};
+
+/**
+ * struct xe_vgpu_profile_def - VGPU profile definition used to encode a blob
+ * @name: profile name
+ * @desc: optional profile description, NULL to omit
+ * @devids: PCI device IDs of the PF the profile is applicable to
+ * @num_devids: number of entries in @devids
+ * @num_vfs: number of VFs
+ * @pf: PF configuration (execution quantum, preemption timeout, priority)
+ * @vf: VF configuration
+ * @omit: bitmask of &enum xe_vgpu_omit with KLVs that are not emitted
+ *
+ * The execution quantum and the preemption timeout are in the units used by
+ * GuC KLVs (ms and us), zero means infinity. The @vf.ggtt_size is per tile,
+ * the @vf.vram_size is total, split evenly between tiles by the driver.
+ */
+struct xe_vgpu_profile_def {
+	const char *name;
+	const char *desc;
+	const uint16_t *devids;
+	unsigned int num_devids;
+	uint32_t num_vfs;
+	struct {
+		uint32_t eq;
+		uint32_t pt;
+		uint32_t priority;
+	} pf;
+	struct {
+		uint32_t eq;
+		uint32_t pt;
+		uint32_t priority;
+		uint64_t ggtt_size;
+		uint64_t vram_size;
+		uint32_t num_ctxs;
+		uint32_t num_dbs;
+	} vf;
+	unsigned int omit;
+};
+
+void xe_vgpu_blob_init(struct xe_vgpu_blob *blob);
+void xe_vgpu_blob_fini(struct xe_vgpu_blob *blob);
+size_t xe_vgpu_blob_size(const struct xe_vgpu_blob *blob);
+
+void xe_vgpu_blob_add_dwords(struct xe_vgpu_blob *blob, const uint32_t *dw, size_t len);
+void xe_vgpu_blob_add_klv(struct xe_vgpu_blob *blob, uint16_t key,
+			  const uint32_t *value, uint16_t len);
+void xe_vgpu_blob_add_version(struct xe_vgpu_blob *blob, uint16_t major, uint16_t minor);
+void xe_vgpu_blob_add_profile(struct xe_vgpu_blob *blob, const struct xe_vgpu_profile_def *def);
+void xe_vgpu_blob_add_profile_flawed(struct xe_vgpu_blob *blob,
+				     const struct xe_vgpu_profile_def *def,
+				     unsigned int flaws);
+
+#endif /* __XE_SRIOV_VGPU_BLOB_H__ */
-- 
2.53.0

