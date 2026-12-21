Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A949C606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 13:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hKNFZ0EJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EE1C10F5E7;
	Mon, 21 Dec 2026 13:00:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FD4510E92F
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 12:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797857737; x=1829393737;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=r4eGmb/Mg6n+YVnfHVZFgeEIhFOHUleKhnYNmXf8aDs=;
 b=hKNFZ0EJVZkvMr1E9KOTZIV6/sGuQmEWyf3b9TGsgUBFTwy4BqzGn5Y8
 VcyUgy3VTKA1COg/40e0uF+KKhEutE+thap1TdHW35MoxCv4G2aTW8Lta
 kJw+1/4j3dtylvThJeV7Yqkd51LOLczZ0INpZA6sf+AFZt2J08FZ7GItj
 RqOSLHvJS51o3Del12lTKtvvJSZdPgP9qbasEfmeVeZFrUAAVcZTP8ylU
 WfTgFYcp7z6NxY5NDgpQW64BfADCiz9rgweEf29mhVEV9V4UZ3IxwG5kQ
 SvlveiUavk9Cn766fHiJ4rnD67cLwLv75zXn1+Zncy/92s61A/Q+B7GNX g==;
X-CSE-ConnectionGUID: D9WPVbFbQ1WvxhaXuCbDjA==
X-CSE-MsgGUID: 20RQp7PZQZK+d13qxJaMzA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947254"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6947254"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:34 -0800
X-CSE-ConnectionGUID: jsQtfcytTf+1qYHWNBJNKQ==
X-CSE-MsgGUID: nlvKuZGgTLu4GpFWFPUY+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18510266"
Received: from art-dev-395.igk.intel.com ([10.211.135.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:33 -0800
From: Jan Maslak <jan.maslak@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: zbigniew.kempczynski@intel.com,
	Jan Maslak <jan.maslak@intel.com>
Subject: [PATCH i-g-t 5/7] lib/intel/genxml: Add runtime instruction length
 verifier
Date: Mon, 21 Dec 2026 13:55:11 +0100
Message-ID: <20261221125514.3986729-6-jan.maslak@intel.com>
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

IGT can accidentally emit a command from the wrong generation (for
example, a 10-dword Gen12.5 3DSTATE_DEPTH_BUFFER on Xe2, which expects
8 dwords), causing silent GPU hangs or simulator crashes.

Generate a per-generation instruction length table from the XML files
and add a runtime helper to check that an emitted command exists on the
target device and matches its expected length. Mismatches fail on
modelled generations (Gen9..Xe3) and warn once on provisional ones
(Xe3p).

Signed-off-by: Jan Maslak <jan.maslak@intel.com>
---
 lib/intel/genxml/gen_pack_header.py  |  25 +++-
 lib/intel/genxml/gen_verify_table.py | 193 +++++++++++++++++++++++++++
 lib/intel/genxml/igt_genxml_verify.c | 167 +++++++++++++++++++++++
 lib/intel/genxml/igt_genxml_verify.h |  69 ++++++++++
 lib/intel/genxml/util.py             |   3 +
 lib/meson.build                      |  38 +++++-
 6 files changed, 489 insertions(+), 6 deletions(-)
 create mode 100644 lib/intel/genxml/gen_verify_table.py
 create mode 100644 lib/intel/genxml/igt_genxml_verify.c
 create mode 100644 lib/intel/genxml/igt_genxml_verify.h

diff --git a/lib/intel/genxml/gen_pack_header.py b/lib/intel/genxml/gen_pack_header.py
index b8fa16cb43..02def2187f 100644
--- a/lib/intel/genxml/gen_pack_header.py
+++ b/lib/intel/genxml/gen_pack_header.py
@@ -45,6 +45,7 @@ pack_header = """%(license)s
 #define %(guard)s
 
 #include <stdio.h>
+#include "igt_genxml_cmd_ids.h"
 #include "intel/genxml/igt_genxml_defs.h"
 
 """
@@ -610,20 +611,34 @@ class Parser(object):
     def emit_instruction(self):
         name = self.instruction
 
-        if self.length is not None:
-            for field in self.group.fields:
-                if not isinstance(field, Field):
-                    continue
-                if field.start < 32 and field.name in ('DWordLength', 'Length') and field.default is not None:
+        length_mask = 0
+        for field in self.group.fields:
+            if not isinstance(field, Field):
+                continue
+            if field.start < 32 and field.name in ('DWordLength', 'Length'):
+                if field.start != 0:
+                    raise ValueError(
+                        'gen%s %s: DW0 length field starts at bit %d (expected 0)' %
+                        (self.gen, name, field.start))
+                length_mask = (1 << (field.end - field.start + 1)) - 1
+                if self.length is not None and field.default is not None:
                     expected_default = self.length - self.length_bias
                     if field.default != expected_default:
                         raise ValueError(
                             'gen%s %s: DWord Length default %d != length (%d) - bias (%d)' %
                             (self.gen, name, field.default, self.length, self.length_bias))
 
+        (_, pack_length) = self.group.collect_dwords_and_length()
+
+        print('#define %-33s %s' %
+              (self.gen_prefix(name + "_cmd_id"), cmd_id_name(name)))
         if not self.length is None:
             print('#define %-33s %6d' %
                   (self.gen_prefix(name + "_length"), self.length))
+        print('#define %-33s %6d' %
+              (self.gen_prefix(name + "_header_length"), pack_length))
+        print('#define %-33s 0x%04xu' %
+              (self.gen_prefix(name + "_length_mask"), length_mask))
         print('#define %-33s %6d' %
               (self.gen_prefix(name + "_length_bias"), self.length_bias))
 
diff --git a/lib/intel/genxml/gen_verify_table.py b/lib/intel/genxml/gen_verify_table.py
new file mode 100644
index 0000000000..eef7d1ddf5
--- /dev/null
+++ b/lib/intel/genxml/gen_verify_table.py
@@ -0,0 +1,193 @@
+#encoding=utf-8
+# SPDX-License-Identifier: MIT
+#
+# Copyright (C) 2026 Intel Corporation
+
+"""Generate compact per-generation instruction length metadata from genxml.
+
+Two output modes:
+  --mode=ids     Emit igt_genxml_cmd_ids.h with enum igt_genxml_gen and
+                 enum igt_genxml_cmd_id across all supplied XML files.
+  --mode=tables  Emit igt_genxml_verify_tables.c with the [gen][cmd_id]
+                 instruction length table (compiled once into libigt).
+"""
+
+import argparse
+import intel_genxml
+from util import cmd_id_name, get_length_field
+
+
+LICENSE = """/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright (C) 2026 Intel Corporation
+ *
+ * This file has been generated from genxml definitions; do not hand edit.
+ */
+"""
+
+GEN_DISPLAY_NAMES = {
+    '9': 'Gen9',
+    '11': 'Gen11',
+    '12': 'Gen12',
+    '125': 'Gen12.5',
+    '20': 'Xe2',
+    '30': 'Xe3',
+    '35': 'Xe3p',
+}
+
+# Generations whose XML definitions are provisional (e.g. xe3p.xml currently
+# only imports xe3.xml). Mismatches warn instead of asserting.
+PROVISIONAL_GENS = frozenset({'35'})
+
+
+def check_bounds(val, limit, label):
+    if val < 0 or val > limit:
+        raise ValueError('%s=%d exceeds %d' % (label, val, limit))
+
+
+def load_gens(xml_paths, engines):
+    gens = []
+    all_cmd_ids = {}
+
+    for xml_path in xml_paths:
+        gx = intel_genxml.GenXml(xml_path)
+        gx.merge_imported()
+        gx.filter_engines(engines)
+
+        root = gx.et.getroot()
+        gen_num = root.attrib['gen'].replace('.', '')
+        rules = {}
+
+        for item in root:
+            if item.tag != 'instruction':
+                continue
+
+            raw_name = item.attrib['name']
+            cid = cmd_id_name(raw_name)
+            if cid in all_cmd_ids and all_cmd_ids[cid] != raw_name:
+                raise ValueError('cmd_id collision: %s vs %s -> %s' %
+                                 (all_cmd_ids[cid], raw_name, cid))
+            all_cmd_ids[cid] = raw_name
+
+            lfield = get_length_field(item)
+            lshift, lmask = lfield if lfield is not None else (0, 0)
+            lbias = int(item.attrib.get('bias', '2')) if lmask else 0
+            xml_len = int(item.attrib['length']) if 'length' in item.attrib else None
+            vgroups = [
+                (int(gr.attrib.get('dword', '0')),
+                 max(1, int(gr.attrib.get('size', '32')) // 32))
+                for gr in item.findall('group')
+                if int(gr.attrib.get('count', '1')) == 0
+            ]
+
+            if xml_len is None or vgroups:
+                flags = 'IGT_GENXML_RULE_PRESENT | IGT_GENXML_RULE_VARIABLE'
+                fixed_len = 0
+                group_start, group_stride = vgroups[0] if vgroups else (max(1, lbias), 1)
+                if xml_len is not None:
+                    min_len = xml_len
+                else:
+                    min_len = group_start
+                    while min_len < lbias:
+                        min_len += group_stride
+            else:
+                flags = 'IGT_GENXML_RULE_PRESENT'
+                fixed_len = xml_len
+                min_len = xml_len
+                group_start = 0
+                group_stride = 0
+
+            check_bounds(lmask, 0xffff, '%s.length_mask' % raw_name)
+            for fname, val in (('length_shift', lshift), ('length_bias', lbias),
+                               ('fixed_len', fixed_len), ('min_len', min_len),
+                               ('group_start', group_start), ('group_stride', group_stride)):
+                check_bounds(val, 0xff, '%s.%s' % (raw_name, fname))
+
+            rules[cid] = (lmask, lshift, lbias, fixed_len, min_len,
+                          group_start, group_stride, flags)
+
+        gens.append({
+            'gen_enum': 'IGT_GENXML_GEN_%s' % gen_num,
+            'display': GEN_DISPLAY_NAMES.get(gen_num, 'Gen%s' % root.attrib['gen']),
+            'provisional': gen_num in PROVISIONAL_GENS,
+            'rules': rules,
+        })
+
+    return gens, sorted(all_cmd_ids.items())
+
+
+def emit_ids_header(gens, all_cmds):
+    print(LICENSE)
+    print('#ifndef IGT_GENXML_CMD_IDS_H')
+    print('#define IGT_GENXML_CMD_IDS_H')
+    print('')
+    print('enum igt_genxml_gen {')
+    print('\tIGT_GENXML_GEN_UNKNOWN = 0,')
+    for g in gens:
+        print('\t%s,' % g['gen_enum'])
+    print('\tIGT_GENXML_GEN_COUNT,')
+    print('};')
+    print('')
+    print('enum igt_genxml_cmd_id {')
+    print('\tIGT_GENXML_CMD_NONE = 0,')
+    for cid, _ in all_cmds:
+        print('\t%s,' % cid)
+    print('\tIGT_GENXML_CMD_COUNT,')
+    print('};')
+    print('')
+    print('#endif /* IGT_GENXML_CMD_IDS_H */')
+
+
+def emit_tables_source(gens, all_cmds):
+    print(LICENSE)
+    print('#include <stdbool.h>')
+    print('#include <stdint.h>')
+    print('#include "intel/genxml/igt_genxml_verify.h"')
+    print('')
+    print('const char * const igt_genxml_gen_names[IGT_GENXML_GEN_COUNT] = {')
+    print('\t[IGT_GENXML_GEN_UNKNOWN] = "Unknown",')
+    for g in gens:
+        print('\t[%s] = "%s",' % (g['gen_enum'], g['display']))
+    print('};')
+    print('')
+    print('const bool igt_genxml_gen_provisional[IGT_GENXML_GEN_COUNT] = {')
+    for g in gens:
+        if g['provisional']:
+            print('\t[%s] = true,' % g['gen_enum'])
+    print('};')
+    print('')
+    print('const char * const igt_genxml_cmd_names[IGT_GENXML_CMD_COUNT] = {')
+    print('\t[IGT_GENXML_CMD_NONE] = "NONE",')
+    for cid, raw_name in all_cmds:
+        print('\t[%s] = "%s",' % (cid, raw_name))
+    print('};')
+    print('')
+    print('const struct igt_genxml_len_rule')
+    print('igt_genxml_len_rules[IGT_GENXML_GEN_COUNT][IGT_GENXML_CMD_COUNT] = {')
+    for g in gens:
+        print('\t[%s] = {' % g['gen_enum'])
+        for cid, _ in all_cmds:
+            r = g['rules'].get(cid)
+            if r is not None:
+                print('\t\t[%s] = { 0x%04xu, %u, %u, %u, %u, %u, %u, %s },' %
+                      ((cid,) + r))
+        print('\t},')
+    print('};')
+
+
+def main():
+    p = argparse.ArgumentParser(description=__doc__)
+    p.add_argument('--mode', choices=('ids', 'tables'), required=True)
+    p.add_argument('--engines', type=str, default='render,blitter,compute')
+    p.add_argument('xml_sources', nargs='+', metavar='XML_SOURCE')
+    pargs = p.parse_args()
+
+    gens, all_cmds = load_gens(pargs.xml_sources, set(pargs.engines.split(',')))
+    if pargs.mode == 'ids':
+        emit_ids_header(gens, all_cmds)
+    else:
+        emit_tables_source(gens, all_cmds)
+
+
+if __name__ == '__main__':
+    main()
diff --git a/lib/intel/genxml/igt_genxml_verify.c b/lib/intel/genxml/igt_genxml_verify.c
new file mode 100644
index 0000000000..636d9e94d8
--- /dev/null
+++ b/lib/intel/genxml/igt_genxml_verify.c
@@ -0,0 +1,167 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ *
+ * Emit-time genxml instruction-length verification.
+ */
+
+#include <stdio.h>
+
+#include "igt_core.h"
+#include "intel_chipset.h"
+#include "intel/genxml/igt_genxml_verify.h"
+
+enum igt_genxml_gen
+igt_genxml_gen_from_devid(uint16_t devid)
+{
+	unsigned int ver = intel_graphics_ver(devid);
+	unsigned int major = ver >> 8;
+	unsigned int minor = ver & 0xff;
+
+	switch (major) {
+	case 9:
+		return IGT_GENXML_GEN_9;
+	case 11:
+		return IGT_GENXML_GEN_11;
+	case 12:
+		return minor >= 50 ? IGT_GENXML_GEN_125 : IGT_GENXML_GEN_12;
+	case 20:
+		return IGT_GENXML_GEN_20;
+	case 30:
+		return IGT_GENXML_GEN_30;
+	case 35:
+		return IGT_GENXML_GEN_35;
+	default:
+		return IGT_GENXML_GEN_UNKNOWN;
+	}
+}
+
+enum igt_genxml_verify_status
+igt_genxml_verify_cmd(uint16_t devid,
+		      enum igt_genxml_cmd_id cmd_id,
+		      uint32_t emitted_dwords,
+		      uint32_t dw0,
+		      char *msg, size_t msg_size)
+{
+	enum igt_genxml_gen gen = igt_genxml_gen_from_devid(devid);
+	const struct igt_genxml_len_rule *rule;
+	const char *gname;
+	const char *cname;
+	uint32_t encoded_dwords;
+
+	if (msg && msg_size)
+		msg[0] = '\0';
+
+	if (gen == IGT_GENXML_GEN_UNKNOWN)
+		return IGT_GENXML_VERIFY_SKIPPED;
+
+	if (cmd_id <= IGT_GENXML_CMD_NONE || cmd_id >= IGT_GENXML_CMD_COUNT) {
+		if (msg && msg_size)
+			snprintf(msg, msg_size,
+				 "%s: invalid command id %u (emitted %u DW)",
+				 igt_genxml_gen_names[gen], cmd_id,
+				 emitted_dwords);
+		return IGT_GENXML_VERIFY_CMD_ABSENT;
+	}
+
+	gname = igt_genxml_gen_names[gen];
+	cname = igt_genxml_cmd_names[cmd_id];
+	rule = &igt_genxml_len_rules[gen][cmd_id];
+
+	if (!(rule->flags & IGT_GENXML_RULE_PRESENT)) {
+		if (msg && msg_size)
+			snprintf(msg, msg_size,
+				 "%s: %s is not valid on this generation (emitted %u DW)",
+				 gname, cname, emitted_dwords);
+		return IGT_GENXML_VERIFY_CMD_ABSENT;
+	}
+
+	if (rule->length_mask)
+		encoded_dwords = ((dw0 >> rule->length_shift) & rule->length_mask) +
+				 rule->length_bias;
+	else
+		encoded_dwords = rule->fixed_len ? rule->fixed_len : 1;
+
+	if (encoded_dwords != emitted_dwords) {
+		if (msg && msg_size)
+			snprintf(msg, msg_size,
+				 "%s: %s emitted %u DW, but DW0 0x%08x encodes %u DW",
+				 gname, cname, emitted_dwords, dw0, encoded_dwords);
+		return IGT_GENXML_VERIFY_DW0_MISMATCH;
+	}
+
+	if (rule->flags & IGT_GENXML_RULE_VARIABLE) {
+		bool ok = emitted_dwords >= rule->min_len &&
+			  (rule->group_stride <= 1 ||
+			   ((emitted_dwords - rule->group_start) % rule->group_stride) == 0);
+		if (!ok) {
+			if (msg && msg_size)
+				snprintf(msg, msg_size,
+					 "%s: %s emitted %u DW, expected >= %u DW (%u + %u*n)",
+					 gname, cname, emitted_dwords, rule->min_len,
+					 rule->group_start, rule->group_stride);
+			return IGT_GENXML_VERIFY_LEN_MISMATCH;
+		}
+		return IGT_GENXML_VERIFY_OK;
+	}
+
+	if (emitted_dwords != rule->fixed_len) {
+		if (msg && msg_size)
+			snprintf(msg, msg_size,
+				 "%s: %s emitted %u DW, expected %u DW",
+				 gname, cname, emitted_dwords, rule->fixed_len);
+		return IGT_GENXML_VERIFY_LEN_MISMATCH;
+	}
+
+	return IGT_GENXML_VERIFY_OK;
+}
+
+void
+igt_genxml_check_emit(uint16_t devid,
+		      enum igt_genxml_cmd_id cmd_id,
+		      const char *emitter_name,
+		      uint32_t emitter_length_mask,
+		      uint32_t emitter_length_bias,
+		      uint32_t emitted_dwords,
+		      uint32_t dw0,
+		      const char *file,
+		      int line)
+{
+	static uint8_t provisional_warned[IGT_GENXML_GEN_COUNT][IGT_GENXML_CMD_COUNT];
+	enum igt_genxml_verify_status status;
+	enum igt_genxml_gen gen;
+	char msg[160];
+
+	/*
+	 * Check emitter-local DW0 length self-consistency unconditionally
+	 * using the selected packer's own length field metadata, regardless
+	 * of whether the target generation is provisional or unmodelled.
+	 */
+	if (emitter_length_mask) {
+		uint32_t encoded = (dw0 & emitter_length_mask) +
+				   emitter_length_bias;
+
+		igt_assert_f(encoded == emitted_dwords,
+			     "genxml (%s:%d): %s emitted %u DW, but DW0 0x%08x encodes %u DW\n",
+			     file, line, emitter_name, emitted_dwords,
+			     dw0, encoded);
+	}
+
+	status = igt_genxml_verify_cmd(devid, cmd_id, emitted_dwords, dw0,
+				       msg, sizeof(msg));
+	if (status == IGT_GENXML_VERIFY_OK || status == IGT_GENXML_VERIFY_SKIPPED)
+		return;
+
+	gen = igt_genxml_gen_from_devid(devid);
+	if (igt_genxml_gen_provisional[gen] &&
+	    cmd_id > IGT_GENXML_CMD_NONE && cmd_id < IGT_GENXML_CMD_COUNT) {
+		if (!__atomic_exchange_n(&provisional_warned[gen][cmd_id], 1,
+					 __ATOMIC_RELAXED))
+			igt_warn("genxml (%s:%d) [provisional XML]: %s (%s)\n",
+				 file, line, msg, emitter_name);
+		return;
+	}
+
+	igt_assert_f(false, "genxml (%s:%d): %s (%s)\n",
+		     file, line, msg, emitter_name);
+}
diff --git a/lib/intel/genxml/igt_genxml_verify.h b/lib/intel/genxml/igt_genxml_verify.h
new file mode 100644
index 0000000000..d1091a4bcf
--- /dev/null
+++ b/lib/intel/genxml/igt_genxml_verify.h
@@ -0,0 +1,69 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ *
+ * Emit-time genxml instruction-length verification.
+ *
+ * Scope: verifies emitter DW0 length self-consistency, XML-defined fixed
+ * instruction lengths, command presence, and variable-length group alignment.
+ * Does not validate instruction semantics, opcode identity, or optional
+ * hardware-specific payload variants.
+ */
+
+#ifndef IGT_GENXML_VERIFY_H
+#define IGT_GENXML_VERIFY_H
+
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdint.h>
+
+#include "igt_genxml_cmd_ids.h"
+
+#define IGT_GENXML_RULE_PRESENT		(1u << 0)
+#define IGT_GENXML_RULE_VARIABLE	(1u << 1)
+
+struct igt_genxml_len_rule {
+	uint16_t length_mask;
+	uint8_t  length_shift;
+	uint8_t  length_bias;
+	uint8_t  fixed_len;
+	uint8_t  min_len;
+	uint8_t  group_start;
+	uint8_t  group_stride;
+	uint8_t  flags;
+};
+
+enum igt_genxml_verify_status {
+	IGT_GENXML_VERIFY_OK = 0,
+	IGT_GENXML_VERIFY_SKIPPED,
+	IGT_GENXML_VERIFY_CMD_ABSENT,
+	IGT_GENXML_VERIFY_DW0_MISMATCH,
+	IGT_GENXML_VERIFY_LEN_MISMATCH,
+};
+
+extern const char * const igt_genxml_gen_names[IGT_GENXML_GEN_COUNT];
+extern const bool igt_genxml_gen_provisional[IGT_GENXML_GEN_COUNT];
+extern const char * const igt_genxml_cmd_names[IGT_GENXML_CMD_COUNT];
+extern const struct igt_genxml_len_rule
+igt_genxml_len_rules[IGT_GENXML_GEN_COUNT][IGT_GENXML_CMD_COUNT];
+
+enum igt_genxml_gen igt_genxml_gen_from_devid(uint16_t devid);
+
+enum igt_genxml_verify_status
+igt_genxml_verify_cmd(uint16_t devid,
+		      enum igt_genxml_cmd_id cmd_id,
+		      uint32_t emitted_dwords,
+		      uint32_t dw0,
+		      char *msg, size_t msg_size);
+
+void igt_genxml_check_emit(uint16_t devid,
+			   enum igt_genxml_cmd_id cmd_id,
+			   const char *emitter_name,
+			   uint32_t emitter_length_mask,
+			   uint32_t emitter_length_bias,
+			   uint32_t emitted_dwords,
+			   uint32_t dw0,
+			   const char *file,
+			   int line);
+
+#endif /* IGT_GENXML_VERIFY_H */
diff --git a/lib/intel/genxml/util.py b/lib/intel/genxml/util.py
index d7d84a6749..e17c8191a8 100644
--- a/lib/intel/genxml/util.py
+++ b/lib/intel/genxml/util.py
@@ -18,6 +18,9 @@ def safe_name(name):
         name = '_' + name
     return name
 
+def cmd_id_name(name):
+    return 'IGT_GENXML_CMD_' + to_alphanum(name).lstrip('_').upper()
+
 def is_length_field(field):
     return (field.tag == 'field' and
             int(field.attrib.get('dword', '-1')) == 0 and
diff --git a/lib/meson.build b/lib/meson.build
index c34917bf2e..dffd1d56b8 100644
--- a/lib/meson.build
+++ b/lib/meson.build
@@ -314,6 +314,7 @@ endforeach
 genxml_gen_deps = files(
     'intel/genxml/gen_pack_header.py',
     'intel/genxml/gen_decode_header.py',
+    'intel/genxml/gen_verify_table.py',
     'intel/genxml/intel_genxml.py',
     'intel/genxml/util.py',
     'intel/genxml/gen40.xml',
@@ -338,6 +339,31 @@ genxml_gen_deps = files(
 # tables.
 genxml_gens = ['gen90', 'gen110', 'gen120', 'gen125', 'xe2', 'xe3', 'xe3p']
 
+genxml_xml_files = []
+genxml_xml_paths = []
+foreach gen : genxml_gens
+    genxml_xml_files += 'intel/genxml/' + gen + '.xml'
+    genxml_xml_paths += meson.current_source_dir() / 'intel' / 'genxml' / (gen + '.xml')
+endforeach
+
+genxml_cmd_ids_h = custom_target('igt_genxml_cmd_ids.h',
+    input : ['intel/genxml/gen_verify_table.py'] + genxml_xml_files,
+    output : 'igt_genxml_cmd_ids.h',
+    command : [python3, '@INPUT0@', '--mode=ids', '--engines=render,blitter,compute'] +
+              genxml_xml_paths,
+    capture : true,
+    depend_files : genxml_gen_deps,
+)
+
+genxml_verify_tables_c = custom_target('igt_genxml_verify_tables.c',
+    input : ['intel/genxml/gen_verify_table.py'] + genxml_xml_files,
+    output : 'igt_genxml_verify_tables.c',
+    command : [python3, '@INPUT0@', '--mode=tables', '--engines=render,blitter,compute'] +
+              genxml_xml_paths,
+    capture : true,
+    depend_files : genxml_gen_deps,
+)
+
 genxml_pack_headers = []
 genxml_decode_headers = []
 genxml_prev_gens = []
@@ -366,7 +392,7 @@ foreach gen : genxml_gens
 endforeach
 
 genxml_dep = declare_dependency(
-    sources : genxml_pack_headers + genxml_decode_headers,
+    sources : [genxml_cmd_ids_h] + genxml_pack_headers + genxml_decode_headers,
     include_directories : include_directories('.'),
 )
 
@@ -386,6 +412,16 @@ foreach f: lib_sources
     lib_intermediates += lib
 endforeach
 
+lib_intermediates += static_library('igt-genxml-verify',
+    [ 'intel/genxml/igt_genxml_verify.c', genxml_verify_tables_c, genxml_cmd_ids_h, lib_version ],
+    include_directories: inc,
+    dependencies : lib_deps + [genxml_dep],
+    c_args : [
+        '-DIGT_DATADIR="@0@"'.format(join_paths(prefix, datadir)),
+        '-DIGT_SRCDIR="@0@"'.format(srcdir),
+        '-DIGT_LOG_DOMAIN="igt_genxml_verify"',
+    ])
+
 lib_intermediates += static_library('iga64_gpu_codes', iga64_codes_targets)
 
 run_target('rebuild_iga64',
-- 
2.43.0

