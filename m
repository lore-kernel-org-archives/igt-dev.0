Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C10A606A688
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 13:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fwghgj5t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C5C010F5F6;
	Mon, 21 Dec 2026 13:04:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1820810F5DC
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 12:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797857741; x=1829393741;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DZVr1R4EbldF2gXE+z/HBesx46rmxcWdjNZKtnC+quE=;
 b=Fwghgj5t3/+vhG1ncGNjRIVhnGu2byhvse78LCPZxNSyRYrCGKeh9mrE
 VuE/c/H8xotoAAWfJUocyAIVLDCzuimZ4WuAweEgJ2RyyfSllkapPXA+g
 SBRLrXMcrW0JaFBATfk0Mor/YGgRukJO5B2pFs8cnlaLzrdvXUEQqsFkh
 f7kRNqIvFnAL/0YMfWKgVWtAjoV74aW27z3BjGv+7QUo4dujnoJbyW2kz
 C8L6r11dueXx1OPBN3u/rBy10wXFbELugZPuTgE+F07ILG7ZEsOnbHgO8
 fliJFCYKutZiL8VMNvRkh44E7cpI1LIN2XmAlLMND0oaiyI+oEav58/gH A==;
X-CSE-ConnectionGUID: 6D9ZHutzTkS/7FeBoDbtPQ==
X-CSE-MsgGUID: MUh+nadXSvC9breMooPXOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947256"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6947256"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:36 -0800
X-CSE-ConnectionGUID: kyCd4saFS7KHKAKUrWlQkg==
X-CSE-MsgGUID: RUlSisgdTQW/w78vrqYObQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18510310"
Received: from art-dev-395.igk.intel.com ([10.211.135.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:35 -0800
From: Jan Maslak <jan.maslak@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: zbigniew.kempczynski@intel.com,
	Jan Maslak <jan.maslak@intel.com>
Subject: [PATCH i-g-t 7/7] lib/tests: Add unit tests for genxml length
 verification
Date: Mon, 21 Dec 2026 13:55:13 +0100
Message-ID: <20261221125514.3986729-8-jan.maslak@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221125514.3986729-1-jan.maslak@intel.com>
References: <20261221125514.3986729-1-jan.maslak@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CPU-only tests in lib/tests/igt_genxml.c covering generation mapping,
fixed and variable instruction length checks, pack overrun protection,
decoder fixes, and strict vs provisional emit behavior.

Signed-off-by: Jan Maslak <jan.maslak@intel.com>
---
 lib/tests/igt_genxml.c | 419 +++++++++++++++++++++++++++++++++++++++++
 lib/tests/meson.build  |   7 +-
 2 files changed, 425 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/igt_genxml.c

diff --git a/lib/tests/igt_genxml.c b/lib/tests/igt_genxml.c
new file mode 100644
index 0000000000..c82e1800e7
--- /dev/null
+++ b/lib/tests/igt_genxml.c
@@ -0,0 +1,419 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ *
+ * Host CPU-only unit tests for genxml packing, decoding, and emit-time
+ * instruction-length verification.
+ */
+
+#include <fcntl.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/prctl.h>
+#include <unistd.h>
+
+#include "igt_core.h"
+#include "intel_batchbuffer.h"
+#include "intel_chipset.h"
+
+#include "gen90_pack.h"
+#include "gen120_pack.h"
+#include "gen125_pack.h"
+#include "xe2_pack.h"
+#include "intel/genxml/igt_genxml.h"
+#include "intel/genxml/igt_genxml_decode.h"
+#include "intel/genxml/igt_genxml_verify.h"
+
+static uint16_t devid_for(const char *platform)
+{
+	uint16_t devid = intel_guess_device_id(platform);
+
+	igt_assert_f(devid != 0, "failed to resolve device id for '%s'\n",
+		     platform);
+	return devid;
+}
+
+static void init_fake_bb(struct intel_bb *ibb, uint32_t *buf,
+			 uint32_t dwords, uint16_t devid)
+{
+	memset(ibb, 0, sizeof(*ibb));
+	memset(buf, 0, dwords * sizeof(uint32_t));
+	ibb->devid = devid;
+	ibb->gen = intel_gen(devid);
+	ibb->batch = buf;
+	ibb->ptr = buf;
+	ibb->size = dwords * sizeof(uint32_t);
+	ibb->usable_size = ibb->size;
+}
+
+static void silence_stdio(void)
+{
+	int fd = open("/dev/null", O_WRONLY);
+
+	prctl(PR_SET_DUMPABLE, 0);
+	if (fd >= 0) {
+		dup2(fd, STDOUT_FILENO);
+		dup2(fd, STDERR_FILENO);
+		close(fd);
+	}
+}
+
+static char *decode_cmd(uint16_t devid, const uint32_t *dw,
+			unsigned int remaining, unsigned int expected_len)
+{
+	char *out = NULL;
+	size_t out_len = 0;
+	FILE *fp;
+	unsigned int got;
+
+	fp = open_memstream(&out, &out_len);
+	igt_assert(fp != NULL);
+	got = igt_genxml_decode_command(fp, devid, 0, dw, remaining);
+	fclose(fp);
+
+	igt_assert_f(got == expected_len,
+		     "decode devid=0x%04x dw0=0x%08x rem=%u: got %u, expected %u\n",
+		     devid, dw[0], remaining, got, expected_len);
+	return out;
+}
+
+static bool count_provisional_warnings(const char *line, void *data)
+{
+	int *count = data;
+
+	if (line && strstr(line, "[provisional XML]"))
+		(*count)++;
+	return false;
+}
+
+static void test_gen_mapping(void)
+{
+	static const struct {
+		const char *platform;
+		enum igt_genxml_gen expected;
+	} cases[] = {
+		{ "broadwell",    IGT_GENXML_GEN_UNKNOWN },
+		{ "skylake",      IGT_GENXML_GEN_9 },
+		{ "cannonlake",   IGT_GENXML_GEN_UNKNOWN },
+		{ "icelake",      IGT_GENXML_GEN_11 },
+		{ "tigerlake",    IGT_GENXML_GEN_12 },
+		{ "dg2",          IGT_GENXML_GEN_125 },
+		{ "pontevecchio", IGT_GENXML_GEN_125 },
+		{ "battlemage",   IGT_GENXML_GEN_20 },
+		{ "pantherlake",  IGT_GENXML_GEN_30 },
+		{ "novalake_p",   IGT_GENXML_GEN_35 },
+	};
+
+	for (size_t i = 0; i < ARRAY_SIZE(cases); i++) {
+		enum igt_genxml_gen got =
+			igt_genxml_gen_from_devid(devid_for(cases[i].platform));
+
+		igt_assert_f(got == cases[i].expected,
+			     "%s: got gen %u, expected %u\n",
+			     cases[i].platform, got, cases[i].expected);
+	}
+
+	igt_assert(!igt_genxml_gen_provisional[IGT_GENXML_GEN_20]);
+	igt_assert(!igt_genxml_gen_provisional[IGT_GENXML_GEN_30]);
+	igt_assert(igt_genxml_gen_provisional[IGT_GENXML_GEN_35]);
+}
+
+static void test_fixed_lengths(void)
+{
+	static const struct {
+		const char *platform;
+		enum igt_genxml_cmd_id cmd;
+		uint32_t emitted_dw;
+		uint32_t dw0_len_field;
+		enum igt_genxml_verify_status expected;
+	} cases[] = {
+		/* 3DSTATE_DEPTH_BUFFER: 8 DW on Gen9..12 & Xe2+, 10 DW on Gen12.5 */
+		{ "battlemage",   IGT_GENXML_CMD_3DSTATE_DEPTH_BUFFER, 10, 8, IGT_GENXML_VERIFY_LEN_MISMATCH },
+		{ "pantherlake",  IGT_GENXML_CMD_3DSTATE_DEPTH_BUFFER, 10, 8, IGT_GENXML_VERIFY_LEN_MISMATCH },
+		{ "novalake_p",   IGT_GENXML_CMD_3DSTATE_DEPTH_BUFFER, 10, 8, IGT_GENXML_VERIFY_LEN_MISMATCH },
+		{ "dg2",          IGT_GENXML_CMD_3DSTATE_DEPTH_BUFFER, 10, 8, IGT_GENXML_VERIFY_OK },
+		{ "pontevecchio", IGT_GENXML_CMD_3DSTATE_DEPTH_BUFFER, 10, 8, IGT_GENXML_VERIFY_OK },
+		{ "battlemage",   IGT_GENXML_CMD_3DSTATE_DEPTH_BUFFER,  8, 6, IGT_GENXML_VERIFY_OK },
+		{ "dg2",          IGT_GENXML_CMD_3DSTATE_DEPTH_BUFFER,  8, 6, IGT_GENXML_VERIFY_LEN_MISMATCH },
+		{ "skylake",      IGT_GENXML_CMD_3DSTATE_DEPTH_BUFFER,  8, 6, IGT_GENXML_VERIFY_OK },
+		{ "cannonlake",   IGT_GENXML_CMD_3DSTATE_DEPTH_BUFFER, 10, 8, IGT_GENXML_VERIFY_SKIPPED },
+
+		/* 3DSTATE_STENCIL_BUFFER (5 -> 8 DW on Gen12+) and 3DSTATE_WM_HZ_OP (5 -> 6 DW on Gen12.5+) */
+		{ "skylake",      IGT_GENXML_CMD_3DSTATE_STENCIL_BUFFER, 5, 3, IGT_GENXML_VERIFY_OK },
+		{ "tigerlake",    IGT_GENXML_CMD_3DSTATE_STENCIL_BUFFER, 5, 3, IGT_GENXML_VERIFY_LEN_MISMATCH },
+		{ "tigerlake",    IGT_GENXML_CMD_3DSTATE_STENCIL_BUFFER, 8, 6, IGT_GENXML_VERIFY_OK },
+		{ "battlemage",   IGT_GENXML_CMD_3DSTATE_STENCIL_BUFFER, 8, 6, IGT_GENXML_VERIFY_OK },
+		{ "icelake",      IGT_GENXML_CMD_3DSTATE_STENCIL_BUFFER, 8, 6, IGT_GENXML_VERIFY_LEN_MISMATCH },
+		{ "tigerlake",    IGT_GENXML_CMD_3DSTATE_WM_HZ_OP,       5, 3, IGT_GENXML_VERIFY_OK },
+		{ "dg2",          IGT_GENXML_CMD_3DSTATE_WM_HZ_OP,       5, 3, IGT_GENXML_VERIFY_LEN_MISMATCH },
+		{ "dg2",          IGT_GENXML_CMD_3DSTATE_WM_HZ_OP,       6, 4, IGT_GENXML_VERIFY_OK },
+
+		/* Absent / newly added commands and DW0 length mismatch */
+		{ "dg2",          IGT_GENXML_CMD_3DSTATE_CLEAR_PARAMS,           3, 1, IGT_GENXML_VERIFY_OK },
+		{ "battlemage",   IGT_GENXML_CMD_3DSTATE_CLEAR_PARAMS,           3, 1, IGT_GENXML_VERIFY_CMD_ABSENT },
+		{ "battlemage",   IGT_GENXML_CMD_3DSTATE_DRAWING_RECTANGLE_FAST, 4, 2, IGT_GENXML_VERIFY_OK },
+		{ "dg2",          IGT_GENXML_CMD_3DSTATE_DRAWING_RECTANGLE_FAST, 4, 2, IGT_GENXML_VERIFY_CMD_ABSENT },
+		{ "battlemage",   IGT_GENXML_CMD_3DSTATE_DEPTH_BUFFER,           8, 7, IGT_GENXML_VERIFY_DW0_MISMATCH },
+	};
+	struct GFX125_3DSTATE_DEPTH_BUFFER db = { GFX125_3DSTATE_DEPTH_BUFFER_header };
+	struct GFX12_3DSTATE_DEPTH_BOUNDS dbnd = { GFX12_3DSTATE_DEPTH_BOUNDS_header };
+	uint32_t dw[10] = {};
+	uint16_t bmg = devid_for("battlemage");
+	char msg[160];
+
+	for (size_t i = 0; i < ARRAY_SIZE(cases); i++) {
+		enum igt_genxml_verify_status got;
+
+		got = igt_genxml_verify_cmd(devid_for(cases[i].platform),
+					    cases[i].cmd, cases[i].emitted_dw,
+					    cases[i].dw0_len_field,
+					    msg, sizeof(msg));
+		igt_assert_f(got == cases[i].expected,
+			     "%s %s (emitted=%u dw0=0x%x): got %u, expected %u (%s)\n",
+			     cases[i].platform, igt_genxml_cmd_names[cases[i].cmd],
+			     cases[i].emitted_dw, cases[i].dw0_len_field,
+			     got, cases[i].expected, msg);
+	}
+
+	/* Packed-command integration: real DW0 from generated packers */
+	db.MOCS = 2;
+	GFX125_3DSTATE_DEPTH_BUFFER_pack(NULL, dw, &db);
+	igt_assert_eq(igt_genxml_verify_cmd(devid_for("dg2"),
+					    GFX125_3DSTATE_DEPTH_BUFFER_cmd_id, 10, dw[0], NULL, 0),
+		      IGT_GENXML_VERIFY_OK);
+	igt_assert_eq(igt_genxml_verify_cmd(bmg,
+					    GFX125_3DSTATE_DEPTH_BUFFER_cmd_id, 10, dw[0], NULL, 0),
+		      IGT_GENXML_VERIFY_LEN_MISMATCH);
+
+	/* 3DSTATE_DEPTH_BOUNDS uses "Length" instead of "DWordLength" */
+	GFX12_3DSTATE_DEPTH_BOUNDS_pack(NULL, dw, &dbnd);
+	igt_assert_eq(igt_genxml_verify_cmd(bmg, GFX12_3DSTATE_DEPTH_BOUNDS_cmd_id,
+					    4, dw[0], NULL, 0),
+		      IGT_GENXML_VERIFY_OK);
+	igt_assert_eq(igt_genxml_verify_cmd(bmg, GFX12_3DSTATE_DEPTH_BOUNDS_cmd_id,
+					    4, (dw[0] & ~0xffu) | 3u, NULL, 0),
+		      IGT_GENXML_VERIFY_DW0_MISMATCH);
+
+	/* Invalid command IDs return ABSENT and overwrite msg cleanly */
+	for (size_t i = 0; i < 2; i++) {
+		enum igt_genxml_cmd_id bad = i ? IGT_GENXML_CMD_COUNT : IGT_GENXML_CMD_NONE;
+
+		strcpy(msg, "stale");
+		igt_assert_eq(igt_genxml_verify_cmd(bmg, bad, 1, 0, msg, sizeof(msg)),
+			      IGT_GENXML_VERIFY_CMD_ABSENT);
+		igt_assert(strstr(msg, "invalid command id") != NULL);
+	}
+}
+
+static void test_variable_lengths(void)
+{
+	struct intel_bb ibb;
+	uint32_t buf[64];
+	uint16_t bmg = devid_for("battlemage");
+
+	init_fake_bb(&ibb, buf, ARRAY_SIZE(buf), bmg);
+
+	/* 3DSTATE_VERTEX_ELEMENTS: 1 header DW + 3 * 2 DW = 7 DW */
+	igt_genxml_emit_var(&ibb, GFX9_3DSTATE_VERTEX_ELEMENTS, ve) {
+		ve.DWordLength = 3 * GFX9_VERTEX_ELEMENT_STATE_length - 1;
+		for (int i = 0; i < 3; i++)
+			igt_genxml_emit_state(&ibb, GFX9_VERTEX_ELEMENT_STATE, elem) {
+				elem.Valid = true;
+			}
+	}
+	igt_assert_eq_u32(intel_bb_offset(&ibb), 7u * sizeof(uint32_t));
+
+	/* 3DSTATE_VERTEX_BUFFERS: 1 header DW + 1 * 4 DW = 5 DW */
+	igt_genxml_emit_var(&ibb, GFX9_3DSTATE_VERTEX_BUFFERS, vb) {
+		igt_genxml_emit_state(&ibb, GFX9_VERTEX_BUFFER_STATE, state) {
+			state.MOCS = 2;
+		}
+	}
+	igt_assert_eq_u32(intel_bb_offset(&ibb), (7u + 5u) * sizeof(uint32_t));
+
+	/* Declared 7 DW vs emitted 5 DW -> DW0 mismatch; 6 DW -> bad stride */
+	igt_assert_eq(igt_genxml_verify_cmd(bmg, GFX9_3DSTATE_VERTEX_ELEMENTS_cmd_id,
+					    5, buf[0], NULL, 0),
+		      IGT_GENXML_VERIFY_DW0_MISMATCH);
+	igt_assert_eq(igt_genxml_verify_cmd(bmg, GFX9_3DSTATE_VERTEX_ELEMENTS_cmd_id,
+					    6, (buf[0] & ~0xffu) | 4u, NULL, 0),
+		      IGT_GENXML_VERIFY_LEN_MISMATCH);
+}
+
+static void test_pack_bounds(void)
+{
+	struct GFX12_MI_STORE_DATA_IMM sdi = { GFX12_MI_STORE_DATA_IMM_header };
+	uint32_t buf[5] = { 0, 0, 0, 0, 0xdeadbeefu };
+
+	/* MI_STORE_DATA_IMM (length=4) must not write past dw[3] */
+	sdi.ImmediateData = 0x55667788ULL;
+	GFX12_MI_STORE_DATA_IMM_pack(NULL, buf, &sdi);
+	igt_assert_eq_u32(buf[3], 0x55667788u);
+	igt_assert_eq_u32(buf[4], 0xdeadbeefu);
+
+	/* Non-zero upper 32 bits beyond length=4 must abort via assert() */
+	igt_fork(child, 1) {
+		silence_stdio();
+		sdi.ImmediateData = 0x1122334455667788ULL;
+		GFX12_MI_STORE_DATA_IMM_pack(NULL, buf, &sdi);
+	}
+	igt_assert_eq(__igt_waitchildren(), 128 + SIGABRT);
+}
+
+static void test_decode(void)
+{
+	struct GFX125_3DSTATE_DEPTH_BUFFER db125 = { GFX125_3DSTATE_DEPTH_BUFFER_header };
+	struct GFX9_3DSTATE_DEPTH_BUFFER db9 = { GFX9_3DSTATE_DEPTH_BUFFER_header };
+	struct GFX9_3DSTATE_SO_DECL_LIST sodl = { GFX9_3DSTATE_SO_DECL_LIST_header };
+	struct GFX9_MEDIA_OBJECT mo = { GFX9_MEDIA_OBJECT_header };
+	uint32_t dw[260] = {};
+	char *out;
+
+	/* 10-DW GFX125 depth buffer must not fall back to older gens on Xe2 */
+	db125.MOCS = 2;
+	GFX125_3DSTATE_DEPTH_BUFFER_pack(NULL, dw, &db125);
+	free(decode_cmd(devid_for("battlemage"), dw, 10, 0));
+
+	/* Truncated 3-DW GFX125 depth buffer must not read DW3 past remaining */
+	dw[2] = 0x00001000u;
+	dw[3] = 0x12345678u;
+	out = decode_cmd(devid_for("dg2"), dw, 3, 3);
+	igt_assert(strstr(out, "12345678") == NULL);
+	free(out);
+
+	/* Gen10 (CNL) retains best-effort Gen9 decoding */
+	db9.MOCS = 2;
+	GFX9_3DSTATE_DEPTH_BUFFER_pack(NULL, dw, &db9);
+	free(decode_cmd(devid_for("cannonlake"), dw, 8, 8));
+
+	/* 259-DW 3DSTATE_SO_DECL_LIST uses 9-bit length field (bits 8:0) */
+	memset(dw, 0, sizeof(dw));
+	sodl.DWordLength = 259 - GFX9_3DSTATE_SO_DECL_LIST_length_bias;
+	GFX9_3DSTATE_SO_DECL_LIST_pack(NULL, dw, &sodl);
+	free(decode_cmd(devid_for("battlemage"), dw, 259, 259));
+
+	/* Gen9 MEDIA_OBJECT IndirectDataStartAddress (DW3) is 32-bit, not 64-bit */
+	memset(dw, 0, sizeof(dw));
+	mo.DWordLength = 4;
+	mo.IndirectDataStartAddress = (struct igt_address){ .offset = 0x1040 };
+	GFX9_MEDIA_OBJECT_pack(NULL, dw, &mo);
+	dw[4] = 0x12345678u;
+	out = decode_cmd(devid_for("skylake"), dw, 6, 6);
+	igt_assert(strstr(out, ".IndirectDataStartAddress = 0x1040") != NULL);
+	igt_assert(strstr(out, "1234567800001040") == NULL);
+	free(out);
+}
+
+static void test_emit_policy(void)
+{
+	static const char * const var_platforms[] = {
+		"battlemage", "novalake_p", "cannonlake",
+	};
+	struct intel_bb ibb;
+	uint32_t buf[32];
+	uint16_t bmg = devid_for("battlemage");
+	uint16_t nvlp = devid_for("novalake_p");
+
+	/* Positive control: valid fixed-length strict emit succeeds */
+	init_fake_bb(&ibb, buf, ARRAY_SIZE(buf), bmg);
+	igt_genxml_emit(&ibb, GFX20_3DSTATE_DEPTH_BUFFER, db) {
+		db.SurfaceType = GFX20_SURFTYPE_NULL;
+		db.SurfaceFormat = GFX20_D32_FLOAT;
+		db.MOCS = 2;
+	}
+	igt_assert_eq_u32(intel_bb_offset(&ibb),
+			  GFX20_3DSTATE_DEPTH_BUFFER_length * sizeof(uint32_t));
+
+	/* igt_genxml_emit_unchecked bypasses target-gen check */
+	init_fake_bb(&ibb, buf, ARRAY_SIZE(buf), bmg);
+	igt_genxml_emit_unchecked(&ibb, GFX125_3DSTATE_DEPTH_BUFFER, db) {
+		db.MOCS = 2;
+	}
+	igt_assert_eq_u32(intel_bb_offset(&ibb),
+			  GFX125_3DSTATE_DEPTH_BUFFER_length * sizeof(uint32_t));
+
+	/* Wrong fixed-length command fails on modelled gen */
+	igt_fork(child, 1) {
+		silence_stdio();
+		init_fake_bb(&ibb, buf, ARRAY_SIZE(buf), bmg);
+		igt_genxml_emit(&ibb, GFX125_3DSTATE_DEPTH_BUFFER, db) {
+			db.MOCS = 2;
+		}
+	}
+	igt_assert_eq(__igt_waitchildren(), IGT_EXIT_FAILURE);
+
+	/* Emitter DW0 self-consistency fails on modelled, provisional, and unmodelled gens */
+	for (size_t i = 0; i < ARRAY_SIZE(var_platforms); i++) {
+		uint16_t devid = devid_for(var_platforms[i]);
+
+		igt_fork(child, 1) {
+			silence_stdio();
+			init_fake_bb(&ibb, buf, ARRAY_SIZE(buf), devid);
+			igt_genxml_emit_var(&ibb, GFX9_3DSTATE_VERTEX_ELEMENTS, ve) {
+				ve.DWordLength = 3 * GFX9_VERTEX_ELEMENT_STATE_length - 1;
+				/* Emit only 2 of the 3 declared elements */
+				for (int j = 0; j < 2; j++)
+					igt_genxml_emit_state(&ibb, GFX9_VERTEX_ELEMENT_STATE, e) {
+						e.Valid = true;
+					}
+			}
+		}
+		igt_assert_f(__igt_waitchildren() == IGT_EXIT_FAILURE,
+			     "%s: missing variable element did not fail\n",
+			     var_platforms[i]);
+	}
+
+	/* Variable-length stride violation (4 DW >= min 3 DW, but (4-1) % 2 != 0) */
+	igt_fork(child, 1) {
+		silence_stdio();
+		init_fake_bb(&ibb, buf, ARRAY_SIZE(buf), bmg);
+		igt_genxml_emit_var(&ibb, GFX9_3DSTATE_VERTEX_ELEMENTS, ve) {
+			ve.DWordLength = 2; /* 4 DW total */
+			intel_bb_out(&ibb, 0);
+			intel_bb_out(&ibb, 0);
+			intel_bb_out(&ibb, 0);
+		}
+	}
+	igt_assert_eq(__igt_waitchildren(), IGT_EXIT_FAILURE);
+
+	/* Provisional Xe3p warns once across repeated mismatches and succeeds */
+	igt_fork(child, 1) {
+		int warns = 0;
+
+		silence_stdio();
+		init_fake_bb(&ibb, buf, ARRAY_SIZE(buf), nvlp);
+		igt_genxml_emit(&ibb, GFX125_3DSTATE_DEPTH_BUFFER, db) {
+			db.MOCS = 2;
+		}
+		igt_genxml_emit(&ibb, GFX125_3DSTATE_DEPTH_BUFFER, db) {
+			db.MOCS = 2;
+		}
+		igt_log_buffer_inspect(count_provisional_warnings, &warns);
+		igt_assert_eq(warns, 1);
+	}
+	igt_assert_eq(__igt_waitchildren(), 0);
+}
+
+int igt_main()
+{
+	igt_subtest("gen-mapping")
+		test_gen_mapping();
+
+	igt_subtest("fixed-lengths")
+		test_fixed_lengths();
+
+	igt_subtest("variable-lengths")
+		test_variable_lengths();
+
+	igt_subtest("pack-bounds")
+		test_pack_bounds();
+
+	igt_subtest("decode")
+		test_decode();
+
+	igt_subtest("emit-policy")
+		test_emit_policy();
+}
diff --git a/lib/tests/meson.build b/lib/tests/meson.build
index 95a0297346..314dc9a6e6 100644
--- a/lib/tests/meson.build
+++ b/lib/tests/meson.build
@@ -12,6 +12,7 @@ lib_tests = [
 	'igt_facts',
 	'igt_fork',
 	'igt_fork_helper',
+	'igt_genxml',
 	'igt_hook',
 	'igt_hook_integration',
 	'igt_kms_array_diff',
@@ -48,8 +49,12 @@ if chamelium.found()
 endif
 
 foreach lib_test : lib_tests
+	deps = igt_deps
+	if lib_test == 'igt_genxml'
+		deps += [genxml_dep]
+	endif
 	exec = executable(lib_test, lib_test + '.c', install : false,
-			dependencies : igt_deps)
+			dependencies : deps)
 	test('lib ' + lib_test, exec)
 endforeach
 
-- 
2.43.0

