Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8BC606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 13:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gs9ofnQ+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 027A010F5DC;
	Mon, 21 Dec 2026 13:01:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5649C10F5DC
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 12:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797857734; x=1829393734;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xTnjOxbO51tLZd5njSbyO9kt79TfwAq5jrbpDoaYLSI=;
 b=gs9ofnQ+kLPk8iDjhCYoV6upiCN2WDv3PXpwlvx79q8K9fM67hmi2BeG
 928WUDNPLb0gsLrt5fXo3cC7s0e6HRFNBLOoUFisO7sDhW2lk7W/USpQY
 GRL4tc9OMYo/KwtKQtmJBpSficwzcs43Sn3IjnkJDaggXwUj7dL3CTSSO
 JUorjCC1n+rg5iLMasCPQGI2OJqjv8JdrX2N//r+lGv+9O7CJvPmKDuVg
 XEaMxX+hiw27PaYVtaqZVOtBR1QvT9MmzYDpDPoXFhWgXVOtpGqiqKDpN
 REcD/rwFgQLL+u5sjQlhRltMdjPWHwK3q1pDUaQO0jKcAaL7qRtAck9HU g==;
X-CSE-ConnectionGUID: I1JsTPbsQlWiL0DZAhN9MA==
X-CSE-MsgGUID: hrdJWj+/Tmi7WUUa+PhhAw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947246"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6947246"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:31 -0800
X-CSE-ConnectionGUID: ruYJdV9dRUWouA6HJZPXYA==
X-CSE-MsgGUID: sQtuywjcQySDS9kHXAReSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18510246"
Received: from art-dev-395.igk.intel.com ([10.211.135.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:30 -0800
From: Jan Maslak <jan.maslak@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: zbigniew.kempczynski@intel.com,
	Jan Maslak <jan.maslak@intel.com>
Subject: [PATCH i-g-t 3/7] lib/intel/genxml: Prevent pack overrun past
 declared command length
Date: Mon, 21 Dec 2026 13:55:09 +0100
Message-ID: <20261221125514.3986729-4-jan.maslak@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221125514.3986729-1-jan.maslak@intel.com>
References: <20261221125514.3986729-1-jan.maslak@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A 64-bit field starting on the last dword of a fixed-length command
(such as MI_STORE_DATA_IMM) caused generated pack/repack functions to
access one dword past the command length. Guard the upper dword access
and assert its high 32 bits are zero.

Also check at build time that XML DWord Length defaults match
length - bias, and drop duplicate 'inline' specifiers in
igt_genxml_defs.h.

Signed-off-by: Jan Maslak <jan.maslak@intel.com>
---
 lib/intel/genxml/gen_pack_header.py | 23 ++++++++++++++++++++---
 lib/intel/genxml/igt_genxml_defs.h  | 14 +++++++-------
 2 files changed, 27 insertions(+), 10 deletions(-)

diff --git a/lib/intel/genxml/gen_pack_header.py b/lib/intel/genxml/gen_pack_header.py
index b49ed448e5..b8fa16cb43 100644
--- a/lib/intel/genxml/gen_pack_header.py
+++ b/lib/intel/genxml/gen_pack_header.py
@@ -329,7 +329,7 @@ class Group(object):
 
             if repack:
                 non_address_fields.append("origin[%d]" % index)
-                if dw.size > 32:
+                if dw.size > 32 and index + 1 < length:
                     non_address_fields.append("((uint64_t)origin[%d] << 32)" % (index + 1))
 
             for field in dw.fields:
@@ -396,13 +396,19 @@ class Group(object):
                        dw.address.start - dword_start, dw.address.end - dword_start))
                 if len(dw.fields) > address_count:
                     print("   dw[%d] = %s;" % (index, v_address))
-                    print("   dw[%d] = (%s >> 32) | (%s >> 32);" % (index + 1, v_address, v))
+                    if index + 1 < length:
+                        print("   dw[%d] = (%s >> 32) | (%s >> 32);" % (index + 1, v_address, v))
+                    else:
+                        print("   assert(((%s >> 32) | (%s >> 32)) == 0);" % (v_address, v))
                     print("   }")
                     continue
                 else:
                     v = v_address
             print("   dw[%d] = %s;" % (index, v))
-            print("   dw[%d] = %s >> 32;" % (index + 1, v))
+            if index + 1 < length:
+                print("   dw[%d] = %s >> 32;" % (index + 1, v))
+            else:
+                print("   assert((%s >> 32) == 0);" % v)
             print("   }")
 
 class Value(object):
@@ -604,6 +610,17 @@ class Parser(object):
     def emit_instruction(self):
         name = self.instruction
 
+        if self.length is not None:
+            for field in self.group.fields:
+                if not isinstance(field, Field):
+                    continue
+                if field.start < 32 and field.name in ('DWordLength', 'Length') and field.default is not None:
+                    expected_default = self.length - self.length_bias
+                    if field.default != expected_default:
+                        raise ValueError(
+                            'gen%s %s: DWord Length default %d != length (%d) - bias (%d)' %
+                            (self.gen, name, field.default, self.length, self.length_bias))
+
         if not self.length is None:
             print('#define %-33s %6d' %
                   (self.gen_prefix(name + "_length"), self.length))
diff --git a/lib/intel/genxml/igt_genxml_defs.h b/lib/intel/genxml/igt_genxml_defs.h
index 217e7991fc..77a407e016 100644
--- a/lib/intel/genxml/igt_genxml_defs.h
+++ b/lib/intel/genxml/igt_genxml_defs.h
@@ -45,19 +45,19 @@
 
 /* -- int-range helpers (Mesa u_math.h equivalents) ------------------ */
 
-static inline ALWAYS_INLINE int64_t
+static ALWAYS_INLINE int64_t
 u_intN_min(unsigned bits)
 {
 	return -(INT64_C(1) << (bits - 1));
 }
 
-static inline ALWAYS_INLINE int64_t
+static ALWAYS_INLINE int64_t
 u_intN_max(unsigned bits)
 {
 	return (INT64_C(1) << (bits - 1)) - 1;
 }
 
-static inline ALWAYS_INLINE uint64_t
+static ALWAYS_INLINE uint64_t
 u_uintN_max(unsigned bits)
 {
 	return (bits == 64) ? UINT64_MAX : (UINT64_C(1) << bits) - 1;
@@ -250,7 +250,7 @@ uint64_t intel_bb_offset_reloc_with_delta(struct intel_bb *ibb,
  * @addr:     address descriptor (offset + optional reloc metadata)
  * @delta:    flag bits that genxml packed below the address field
  */
-static inline ALWAYS_INLINE uint64_t
+static ALWAYS_INLINE uint64_t
 __gen_combine_address(struct intel_bb *ibb,
 		      void *location,
 		      struct igt_address addr, uint32_t delta)
@@ -280,7 +280,7 @@ __gen_combine_address(struct intel_bb *ibb,
 
 /* -- offset helper -------------------------------------------------- */
 
-static inline ALWAYS_INLINE uint64_t
+static ALWAYS_INLINE uint64_t
 __gen_offset(uint64_t v, uint32_t start, uint32_t end)
 {
 	uint64_t mask = (~0ull >> (64 - (end - start + 1))) << start;
@@ -289,7 +289,7 @@ __gen_offset(uint64_t v, uint32_t start, uint32_t end)
 	return v;
 }
 
-static inline ALWAYS_INLINE uint64_t
+static ALWAYS_INLINE uint64_t
 __gen_offset_nonzero(uint64_t v, uint32_t start, uint32_t end)
 {
 	assert(v != 0ull);
@@ -298,7 +298,7 @@ __gen_offset_nonzero(uint64_t v, uint32_t start, uint32_t end)
 
 /* -- address helper ------------------------------------------------- */
 
-static inline ALWAYS_INLINE uint64_t
+static ALWAYS_INLINE uint64_t
 __gen_address(__gen_user_data *data, void *location,
 	      __gen_address_type address, uint32_t delta,
 	      __attribute__((unused)) uint32_t start, uint32_t end)
-- 
2.43.0

