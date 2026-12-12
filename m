Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8C1606A32C
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mts5/IcI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3644C10E29F;
	Sat, 12 Dec 2026 18:15:50 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 525BD10E07B
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:01:08 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bc1c1fd5bfso16988875e9.1
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098467; x=1797703267; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r5FEfsOCglEXPlTewIRwz6IWtoVF62slg5eaRMMOre8=;
 b=Mts5/IcIeVaF/zFhAU684FxnkpxyXxcU6VjZm8D1MCtWvXf1Saa4WNm+YLYb1Xh6cl
 mR8xUzeD58WrlS4wRN2KcslK/lGENQUVpvPMBGDCwqNFQ6HIAiFPvOaXCnpO+NaqBkrr
 9G9bNDRqvlyvK/r20OZ1BvzhtnIdLY9fLerQrrf+Ot2Bi2sQyUI6k6lY7yTjXSE+233i
 tXDImg04qeoFLcE/i9O8XGSfXxYiLatXfFXFN50WvomhKR1TBlnKBMqNFboFv2lQhjCm
 efAT7oWnypDT/ba5e8umdKqcUV8oD2qiphBBIXpgAW922TqRj3uSI9Q1z7mot2oZHhEk
 LcrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098467; x=1797703267;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r5FEfsOCglEXPlTewIRwz6IWtoVF62slg5eaRMMOre8=;
 b=tJficsuaQk7eeY4/OFbQdY8nybK96hY9oDnhyUEE5Racnh7pD0ngsOWFCWiX0wez+t
 Ia85zkG7bsvODROKC1BnQUUmwAOGtBarGyMpoIpYwZV/80ILWg6dhV/0szaFrh2K0ZL1
 PHNDjuP4ZUQijt7jE5g69WAc6RAGNb4kIXKGEVVM7nA6qXm7NJAm9jdY/SO3DhJjoxD5
 MNv6ogBRErLGhNZ5RcFrvFZp8Ev+/B41K8nqg3WLwvtGgTqmF/Jll4dlH9h6sfSlEA+D
 75Gxyy/XrwDCILaw+ZPv1wcW4AXY1uHgPxm+4fCIWj6tcBt5kobUj4oyNiLuZIfZ5kVH
 f9Ig==
X-Gm-Message-State: APuU4Z+Sg/+DsL+EQIgeOlCGGRddUDiE+aWdT4zhLMVeCpEoSQux8Req
 e5tr+S23knVPOcoDH6S5A0br06rokTtRXNOKh2HwRFlIpKM49TS9O1PlGeKGpM22wUE=
X-Gm-Gg: AZFdTZeNtYc77IOKh73kvZs2TBjcodGbuAzNOi9GC5560EQR6/d4dkvu2VGRzNzu3xk
 rYT/Mqd00R136/7VSRztOpSjNRuN2PGjlRofZnyE+s73EVIw/D6WvkEsLi9OwkXbHs/SkhEmOKR
 Q5ZOz69pj0S8G7cvL7ApT/0KN+Lw6ocrB1SHTYdkoZHNVcbOLS0AhXXnfMHdNalUGAP+Jfi+T4M
 ZGWEeKQvrIAxzM2NuTbj7JVpgOa53ZlYlt8NiXyvOzHmcpMk4kIbTWQ6b77pWWa9IaXWPEYPBgF
 A4jXvKguu6PeJNTL6ogPHafjW0YjqVC+qiCFDR/A+6qZlurl6xx8qOQyzt7PKgIRoynvmq8+53c
 Zbi1kQjrEjhWyNfEAAdUCgSKx+SXfU6TEkmT/TSHtoePhPnkmO223m1oYVyhrOoBPgfQ7QwEHAX
 AveSyBH7xaMLqxqFG+BS/bljyvZ/01le/Qgk4ABchOgpDjXA3gTaNPjEOygalRf2nB5dzQv6HQW
 VVrJ10CGjOOxgMYrjcPcP0+fFgTjirUZ9W3aPEqMEFRxlZCkzm/Jon29+V5UNdNBW0RT/PowYzd
 g8rN2Ax0/x2NdAbD4cn4kgSEO6VnF52K/6PE2RvlgizkCHvlDmnmNmQ+O4gzMGbDNgVrXOwI25u
 LZezIIJfa35Uz
X-Received: by 2002:a05:600c:3f0c:b0:4bb:a602:6c8b with SMTP id
 5b1f17b1804b1-4bc3689db8fmr32281405e9.14.1797098466566; 
 Sat, 12 Dec 2026 10:01:06 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.01.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:01:05 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 15/20] lib/imagination: Convert doc comments to gtk-doc
 format
Date: Sat, 12 Dec 2026 17:59:46 +0000
Message-ID: <20261212175952.61212-16-lmamrikishvili01@gmail.com>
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

The doc comments in pvr_device_info.c and pvr_device_info.h use
Doxygen commands (\param, \return, \sa, \verbatim) and have no symbol
line, which gtk-doc can't parse, and building docs reports "Symbol
name not found at the start of the comment block" for them. Convert
them to the gtk-doc layout: symbol line, parameters, description,
then Returns. The \verbatim block becomes a |[ ]| block, and the \sa
lines become plain "See also:" lines in the description, since
gtk-doc has no see-also tag for functions and macros. The text
is unchanged.

No functional changes. This removes all "Symbol name not found"
warnings for lib/imagination from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/imagination/pvr_device_info.c |  16 ++--
 lib/imagination/pvr_device_info.h | 122 ++++++++++++++++--------------
 2 files changed, 77 insertions(+), 61 deletions(-)

diff --git a/lib/imagination/pvr_device_info.c b/lib/imagination/pvr_device_info.c
index 3575d2527..0025460a7 100644
--- a/lib/imagination/pvr_device_info.c
+++ b/lib/imagination/pvr_device_info.c
@@ -43,11 +43,13 @@ static const struct pvr_device_info *device_infos[] = {
 };
 
 /**
+ * pvr_device_info_init:
+ * @info: Device info structure to initialize.
+ * @bvnc: Packed BVNC.
+ *
  * Initialize PowerVR device information.
  *
- * \param info Device info structure to initialize.
- * \param bvnc Packed BVNC.
- * \return
+ * Returns:
  *  * 0 on success, or
  *  * -%ENODEV if the device is not supported.
  */
@@ -83,11 +85,13 @@ int pvr_device_info_init(struct pvr_device_info *info, uint64_t bvnc)
 }
 
 /**
+ * pvr_device_info_init_public_name:
+ * @info: Device info structure to initialize.
+ * @public_name: Device public name.
+ *
  * Initialize PowerVR device information from a public name.
  *
- * \param info Device info structure to initialize.
- * \param public_name Device public name.
- * \return True if successful.
+ * Returns: True if successful.
  */
 bool pvr_device_info_init_public_name(struct pvr_device_info *info,
 				      const char *public_name)
diff --git a/lib/imagination/pvr_device_info.h b/lib/imagination/pvr_device_info.h
index e3c2e0170..8d1ab7ab0 100644
--- a/lib/imagination/pvr_device_info.h
+++ b/lib/imagination/pvr_device_info.h
@@ -28,29 +28,31 @@ enum pvr_device_arch {
 };
 
 /**
+ * PVR_BVNC_PACK:
+ * @b: Branch ID.
+ * @v: Version ID.
+ * @n: Number of scalable units.
+ * @c: Config ID.
+ *
  * Packs B, V, N and C values into a 64-bit unsigned integer.
  *
  * The packed layout is as follows:
  *
- * \verbatim
+ * |[
  *	 +--------+--------+--------+-------+
  *	 | 63..48 | 47..32 | 31..16 | 15..0 |
  *	 +========+========+========+=======+
  *	 |   B    |   V    |   N    |   C   |
  *	 +--------+--------+--------+-------+
- * \endverbatim
+ * ]|
  *
  * #pvr_get_packed_bvnc() should be used instead of this macro when a
  * #pvr_device_information is available in order to ensure proper type checking.
  *
- * \param b Branch ID.
- * \param v Version ID.
- * \param n Number of scalable units.
- * \param c Config ID.
- * \return Packed BVNC.
+ * Returns: Packed BVNC.
  *
- * \sa #pvr_get_packed_bvnc(), #PVR_BVNC_UNPACK_B(), #PVR_BVNC_UNPACK_V(),
- * #PVR_BVNC_UNPACK_N() and #PVR_BVNC_UNPACK_C()
+ * See also: #pvr_get_packed_bvnc(), #PVR_BVNC_UNPACK_B(), #PVR_BVNC_UNPACK_V(),
+ *            #PVR_BVNC_UNPACK_N() and #PVR_BVNC_UNPACK_C()
  */
 #define PVR_BVNC_PACK(b, v, n, c)						\
 	((((uint64_t)(b) << PVR_BVNC_PACK_SHIFT_B) & PVR_BVNC_PACK_MASK_B) |	\
@@ -59,72 +61,85 @@ enum pvr_device_arch {
 	 (((uint64_t)(c) << PVR_BVNC_PACK_SHIFT_C) & PVR_BVNC_PACK_MASK_C))
 
 /**
+ * PVR_BVNC_UNPACK_B:
+ * @bvnc: Packed BVNC.
+ *
  * Unpacks B value (branch ID) from packed BVNC.
  *
- * \param bvnc Packed BVNC.
- * \return Branch ID.
+ * Returns: Branch ID.
  *
- * \sa #PVR_BVNC_UNPACK_V(), #PVR_BVNC_UNPACK_N(), #PVR_BVNC_UNPACK_C(),
- * #pvr_get_packed_bvnc() and #PVR_BVNC_PACK()
+ * See also: #PVR_BVNC_UNPACK_V(), #PVR_BVNC_UNPACK_N(), #PVR_BVNC_UNPACK_C(),
+ *            #pvr_get_packed_bvnc() and #PVR_BVNC_PACK()
  */
 #define PVR_BVNC_UNPACK_B(bvnc) \
 	((uint16_t)(((bvnc) & PVR_BVNC_PACK_MASK_B) >> PVR_BVNC_PACK_SHIFT_B))
 
 /**
+ * PVR_BVNC_UNPACK_V:
+ * @bvnc: Packed BVNC.
+ *
  * Unpacks V value (version ID) from packed BVNC.
  *
- * \param bvnc Packed BVNC.
- * \return Version ID.
+ * Returns: Version ID.
  *
- * \sa #PVR_BVNC_UNPACK_B(), #PVR_BVNC_UNPACK_N(), #PVR_BVNC_UNPACK_C(),
- * #pvr_get_packed_bvnc() and #PVR_BVNC_PACK()
+ * See also: #PVR_BVNC_UNPACK_B(), #PVR_BVNC_UNPACK_N(), #PVR_BVNC_UNPACK_C(),
+ *            #pvr_get_packed_bvnc() and #PVR_BVNC_PACK()
  */
 #define PVR_BVNC_UNPACK_V(bvnc) \
 	((uint16_t)(((bvnc) & PVR_BVNC_PACK_MASK_V) >> PVR_BVNC_PACK_SHIFT_V))
 
 /**
+ * PVR_BVNC_UNPACK_N:
+ * @bvnc: Packed BVNC.
+ *
  * Unpacks N value (number of scalable units) from packed BVNC.
  *
- * \param bvnc Packed BVNC.
- * \return Number of scalable units.
+ * Returns: Number of scalable units.
  *
- * \sa #PVR_BVNC_UNPACK_B(), #PVR_BVNC_UNPACK_V(), #PVR_BVNC_UNPACK_C(),
- * #pvr_get_packed_bvnc() and #PVR_BVNC_PACK()
+ * See also: #PVR_BVNC_UNPACK_B(), #PVR_BVNC_UNPACK_V(), #PVR_BVNC_UNPACK_C(),
+ *            #pvr_get_packed_bvnc() and #PVR_BVNC_PACK()
  */
 #define PVR_BVNC_UNPACK_N(bvnc) \
 	((uint16_t)(((bvnc) & PVR_BVNC_PACK_MASK_N) >> PVR_BVNC_PACK_SHIFT_N))
 
 /**
+ * PVR_BVNC_UNPACK_C:
+ * @bvnc: Packed BVNC.
+ *
  * Unpacks C value (config ID) from packed BVNC.
  *
- * \param bvnc Packed BVNC.
- * \return Config ID.
+ * Returns: Config ID.
  *
- * \sa #PVR_BVNC_UNPACK_B(), #PVR_BVNC_UNPACK_V(), #PVR_BVNC_UNPACK_N(),
- * #pvr_get_packed_bvnc() and #PVR_BVNC_PACK()
+ * See also: #PVR_BVNC_UNPACK_B(), #PVR_BVNC_UNPACK_V(), #PVR_BVNC_UNPACK_N(),
+ *            #pvr_get_packed_bvnc() and #PVR_BVNC_PACK()
  */
 #define PVR_BVNC_UNPACK_C(bvnc) \
 	((uint16_t)(((bvnc) & PVR_BVNC_PACK_MASK_C) >> PVR_BVNC_PACK_SHIFT_C))
 
 /**
+ * PVR_HAS_FEATURE:
+ * @dev_info: #pvr_device_info object associated with the target physical device.
+ * @feature:  Device feature name.
+ *
  * Tests whether a physical device has a given feature.
  *
  * Feature names are derived from those found in #pvr_device_features by
  * dropping the 'has_' prefix, which is applied by this macro.
  *
- * \param dev_info #pvr_device_info object associated with the target physical device.
- *
- * \param feature  Device feature name.
- *
- * \return
+ * Returns:
  *  * true if the named feature is present in the hardware.
  *  * false if the named feature is not present in the hardware.
  *
- * \sa #PVR_FEATURE_VALUE() and #PVR_GET_FEATURE_VALUE()
+ * See also: #PVR_FEATURE_VALUE() and #PVR_GET_FEATURE_VALUE()
  */
 #define PVR_HAS_FEATURE(dev_info, feature) ((dev_info)->features.has_##feature)
 
 /**
+ * PVR_FEATURE_VALUE:
+ * @dev_info:  #pvr_device_info object associated with the target physical device.
+ * @feature:   Feature name.
+ * @value_out: Feature value.
+ *
  * Gets a physical device feature value if feature is supported.
  *
  * Feature names are derived from those found in #pvr_device_features by
@@ -133,16 +148,11 @@ enum pvr_device_arch {
  * This macro should be used in preference to #PVR_GET_FEATURE_VALUE() as it has
  * proper error handling.
  *
- * \param dev_info  #pvr_device_info object associated with the target physical device.
- *
- * \param feature   Feature name.
- * \param value_out Feature value.
- *
- * \return
+ * Returns:
  *  * 0 on success, or
  *  * -%EINVAL if the named feature is not present in the hardware.
  *
- * \sa #PVR_HAS_FEATURE() and #PVR_GET_FEATURE_VALUE()
+ * See also: #PVR_HAS_FEATURE() and #PVR_GET_FEATURE_VALUE()
  */
 #define PVR_FEATURE_VALUE(dev_info, feature, value_out)			\
 	({								\
@@ -156,6 +166,12 @@ enum pvr_device_arch {
 	})
 
 /**
+ * PVR_GET_FEATURE_VALUE:
+ * @dev_info: #pvr_device_info object associated with the target
+ *            physical device.
+ * @feature: Feature name.
+ * @default_value: Default feature value.
+ *
  * Gets a physical device feature value if supported, but otherwise returns a
  * default value.
  *
@@ -166,14 +182,9 @@ enum pvr_device_arch {
  * can be returned by the caller. This macro is intended for cases where errors
  * can't be returned.
  *
- * \param dev_info #pvr_device_info object associated with the target
- *                 physical device.
- * \param feature Feature name.
- * \param default_value Default feature value.
+ * Returns: Feature value.
  *
- * \return Feature value.
- *
- * \sa #PVR_HAS_FEATURE() and #PVR_FEATURE_VALUE()
+ * See also: #PVR_HAS_FEATURE() and #PVR_FEATURE_VALUE()
  */
 #define PVR_GET_FEATURE_VALUE(dev_info, feature, default_value)				\
 	({										\
@@ -188,16 +199,17 @@ enum pvr_device_arch {
 	})
 
 /**
+ * PVR_HAS_ENHANCEMENT:
+ * @dev_info: #pvr_device_info object associated with the target physical
+ *            device.
+ * @number: Enhancement number.
+ *
  * Tests whether a physical device has a given enhancement.
  *
  * Enhancement numbers are derived from those found in #pvr_device_enhancements
  * by dropping the 'has_ern' prefix, which is applied by this macro.
  *
- * \param dev_info #pvr_device_info object associated with the target physical
- *                 device.
- * \param number   Enhancement number.
- *
- * \return
+ * Returns:
  *  * true if the enhancement is present in the hardware.
  *  * false if the enhancement is not present in the hardware.
  */
@@ -205,16 +217,16 @@ enum pvr_device_arch {
 	((dev_info)->enhancements.has_ern##number)
 
 /**
+ * PVR_HAS_QUIRK:
+ * @dev_info: #pvr_device_info object associated with the target physical device.
+ * @number:   Quirk number.
+ *
  * Tests whether a physical device has a given quirk.
  *
  * Quirk numbers are derived from those found in #pvr_device_quirks by
  * dropping the 'has_brn' prefix, which is applied by this macro.
  *
- * \param dev_info #pvr_device_info object associated with the target physical device.
- *
- * \param number   Quirk number.
- *
- * \return
+ * Returns:
  *  * true if the quirk is present in the hardware.
  *  * false if the quirk is not present in the hardware.
  */
-- 
2.53.0

