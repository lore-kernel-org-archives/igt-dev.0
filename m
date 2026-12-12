Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CA8606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+hNFbib
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9066510E04A;
	Sat, 12 Dec 2026 18:10:54 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D31E10E1F8
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:00:59 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so16959515e9.2
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098458; x=1797703258; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RMpTAvZQuM606hc5brHTXO5+EbRZiRpMqH+qcj0jD2U=;
 b=u+hNFbib5P6tXzj6BKJabsV6mVO8TdZaGrZYjtlKGxCOm9mrXkvjfPmsJLRJBCsNLX
 voBo6Dnvf2pbsKfQvQ236hJQXOK4IAsAB7TubvO92SrA4NRcIJ/uXK2oVRCeDrQvRzNl
 5r53060goTc6hBAV7+AvPmP9Gyj7L8HPh2Qg7ATtYtexkVk9k52n8Qe2jNG0VTJHb2oT
 eDK3Q6t8aq4/7xDu8ohe4Y+fgZBm4mO9zh9OhugBCirBLJa0ABliGs+ctP4J/4PtcPk/
 Di6eui9D+zoaNDPyNkpco50T72/S0sstuqR3SeZGD0qgzq+1E3e9gLq8JvzXG1+m+Sxp
 stvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098458; x=1797703258;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RMpTAvZQuM606hc5brHTXO5+EbRZiRpMqH+qcj0jD2U=;
 b=J1bHc9ZCDvNbMpQsW1smTcLsYNyRPcOpHpLfN8nwwIjZW3J7nZkVR4OdrFu+IGEgTK
 JDtdvmLbkaBW4L5BEXIn5rWmJqa89/7/Vb8YISh0JUM6h4UnuNWYbEHIjKGO2O/UE0wI
 JW5/KXDbcQYT9z6mxih0mXM6jUqtA2ZWPIGl6pvzVegub17LY9hfubAUUEWpK9Vyml99
 Ajbn5jXDCn+mK70JdlhZYdUfrwrjPXU1msA/nuSyvGItU4HBuMsdMFtRrSmI1XFdrY0K
 bVf7rDCdJAyc8YB5WpfaIi4xiilPy9e1fDulEFByCKt54n8+9RCTOWTSl2Ow/RjdUA5g
 trkw==
X-Gm-Message-State: APuU4Z/QDK8Ey+WozZZWl5n5VwJQyRqSnsZWsknjalJFLqcHQWtLRbTK
 B2q+WxFoe6QHVHl1QubqLKSvFsczKjYzOJMNMm1hCTXyGBOdkqJNI1DNDJS5yUy1aHQ=
X-Gm-Gg: AZFdTZddLVkLX8Rl5IDV3qmFtOmcsANwPfGshHwG1Rc/Wqj6dB3AXn0MKUuGlGXeKqW
 B5QcyAswVINHq1OFtQyALnYzAldDUWKJBV0u9dCBdUSlv46j3gjRAgDuaBjzOAz//Zegi47mx6V
 +GfB5xcJYcvgbfQcPokX21ocE8cGVETDTWf/2d4pOcUfNtHMuLYhl5b4cJoxGgb/qx4K9sgGUdF
 9hk32P7q7sYnx5Pr5lMpTZlxMmHl5Du5aPAGP4JANuF0W/hJMy357IbKtu0y4+VM1F8gbjmaaQd
 bAMtCJSUx2vEizsUMuOBAFa1YPU8lR6oCmrlRSqiDGlpphonO6znF0FUmLWX8ZXEHxqBiuRHxhy
 hjx0erlbLEUqbIIbTxU8pxSTNEcm2soqEYS+aInOHDnpfqffw0nwrpxZL7um7qWLAJY1JtChmdH
 M1b/OCtC9dhYz9dnUNNe5lwrPbY1yu6d51ay4Ga0ZuLOHXyTq2+i43akgMW9EnE4xtTIXzCTww4
 2H6CbUpACh0yj2Jv4lekpqeosDrHIncL3wI1hhK5iGPmBMldk2BTw9lJaRzsh6FdXl7FUPdjIOI
 7ULmdCv04nRU1IlAWdiEUXiNWqQUK0kO/88/+VMxxR5dPSq+VGhKU2npYi4Kfryd+UwVWECxYO1
 F7cTpL3uXQ4cH
X-Received: by 2002:a05:600c:350f:b0:4bb:56bb:1196 with SMTP id
 5b1f17b1804b1-4bc36891fabmr30180305e9.23.1797098457882; 
 Sat, 12 Dec 2026 10:00:57 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.00.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:00:57 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 09/20] lib/igt_edid: Convert doc comments to gtk-doc
 format
Date: Sat, 12 Dec 2026 17:59:40 +0000
Message-ID: <20261212175952.61212-10-lmamrikishvili01@gmail.com>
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

The doc comments in igt_edid.c, igt_edid.h and lib/tests/igt_edid.c use
kernel-doc syntax ("name: short description") or have no symbol line at
all, which gtk-doc can't parse, and building docs reports "Symbol name
not found at the start of the comment block" for them. Convert them to
the gtk-doc layout: symbol line, description, then Returns.

While at it:
- edid_get_bit_depth_from_vid() was documented as edid_get_bit_depth
- edid_ext_set_displayid() was documented as edid_ext_set_tile and
  described as setting up a tiled display topology block, while it
  only sets the DisplayID extension tag; describe it as a DisplayID
  extension block

No functional changes. This removes all "Symbol name not found"
warnings for igt_edid.c, igt_edid.h and lib/tests/igt_edid.c from
the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/igt_edid.c       | 97 +++++++++++++++++++++++++++++---------------
 lib/igt_edid.h       |  8 +++-
 lib/tests/igt_edid.c |  4 ++
 3 files changed, 74 insertions(+), 35 deletions(-)

diff --git a/lib/igt_edid.c b/lib/igt_edid.c
index c68ccf671..a42be1513 100644
--- a/lib/igt_edid.c
+++ b/lib/igt_edid.c
@@ -62,8 +62,10 @@ static const char monitor_range_padding[] = {
 const uint8_t hdmi_ieee_oui[3] = {0x03, 0x0C, 0x00};
 
 /**
- * std_timing_set: Sets the EDID standard timing for a given @hsize, @vfreq
- * in Hz and @aspect ratio
+ * std_timing_set:
+ *
+ * Sets the EDID standard timing for a given @hsize, @vfreq
+ * in Hz and @aspect ratio.
  */
  void std_timing_set(struct std_timing *st, int hsize, int vfreq,
 			   enum std_timing_aspect aspect)
@@ -79,7 +81,9 @@ static void std_timing_unset(struct std_timing *st)
 }
 
 /**
- * detailed_timing_set_mode: fill a detailed timing based on a mode
+ * detailed_timing_set_mode:
+ *
+ * Fills a detailed timing based on a mode.
  */
 void detailed_timing_set_mode(struct detailed_timing *dt, drmModeModeInfo *mode,
 			      int width_mm, int height_mm)
@@ -140,8 +144,9 @@ void detailed_timing_set_mode(struct detailed_timing *dt, drmModeModeInfo *mode,
 }
 
 /**
- * detailed_timing_set_monitor_range_mode: set a detailed timing to be a
- * monitor range based on a mode
+ * detailed_timing_set_monitor_range_mode:
+ *
+ * Sets a detailed timing to be a monitor range based on a mode.
  */
 void detailed_timing_set_monitor_range_mode(struct detailed_timing *dt,
 					    drmModeModeInfo *mode)
@@ -165,7 +170,9 @@ void detailed_timing_set_monitor_range_mode(struct detailed_timing *dt,
 }
 
 /**
- * detailed_timing_set_string: set a detailed timing to be a string
+ * detailed_timing_set_string:
+ *
+ * Sets a detailed timing to be a string.
  */
 void detailed_timing_set_string(struct detailed_timing *dt,
 				enum detailed_non_pixel_type type,
@@ -199,7 +206,9 @@ void detailed_timing_set_string(struct detailed_timing *dt,
 }
 
 /**
- * edid_get_mfg: reads the 3-letter manufacturer identifier
+ * edid_get_mfg:
+ *
+ * Reads the 3-letter manufacturer identifier.
  *
  * The string is *not* NULL-terminated.
  */
@@ -261,7 +270,9 @@ static void edid_set_gamma(struct edid *edid, float gamma)
 }
 
 /**
- * edid_init: initialize an EDID
+ * edid_init:
+ *
+ * Initializes an EDID.
  *
  * The EDID will be pre-filled with established and standard timings:
  *
@@ -314,7 +325,9 @@ void edid_init(struct edid *edid)
 }
 
 /**
- * edid_init_with_mode: initialize an EDID and sets its preferred mode
+ * edid_init_with_mode:
+ *
+ * Initializes an EDID and sets its preferred mode.
  */
 void edid_init_with_mode(struct edid *edid, drmModeModeInfo *mode)
 {
@@ -343,8 +356,10 @@ static uint8_t compute_checksum(const uint8_t *buf, size_t size)
 }
 
 /**
- * edid_update_checksum: compute and update the checksums of the main EDID
- * block and all extension blocks
+ * edid_update_checksum:
+ *
+ * Computes and updates the checksums of the main EDID block and all
+ * extension blocks.
  */
 void edid_update_checksum(struct edid *edid)
 {
@@ -372,8 +387,9 @@ void edid_update_checksum(struct edid *edid)
 }
 
 /**
- * base_edid_update_checksum: compute and update the checksum of the main EDID
- * block
+ * base_edid_update_checksum:
+ *
+ * Computes and updates the checksum of the main EDID block.
  */
 void base_edid_update_checksum(struct edid *edid)
 {
@@ -382,7 +398,9 @@ void base_edid_update_checksum(struct edid *edid)
 }
 
 /**
- * edid_get_size: return the size of the EDID block in bytes including EDID
+ * edid_get_size:
+ *
+ * Returns the size of the EDID block in bytes including EDID
  * extensions, if any.
  */
 size_t edid_get_size(const struct edid *edid)
@@ -397,8 +415,10 @@ static int ieee_oui(uint8_t oui[CEA_VSDB_HEADER_SIZE])
 }
 
 /**
- * edid_get_deep_color_from_vsdb: return the Deep Color info from Vendor
- * Specific Data Block (VSDB), if VSDB not found then return zero.
+ * edid_get_deep_color_from_vsdb:
+ *
+ * Returns the Deep Color info from Vendor Specific Data Block (VSDB), if
+ * VSDB not found then returns zero.
  */
 uint8_t edid_get_deep_color_from_vsdb(const struct edid *edid)
 {
@@ -442,8 +462,10 @@ uint8_t edid_get_deep_color_from_vsdb(const struct edid *edid)
 }
 
 /**
- * edid_get_bit_depth: Read from the Video Input Definition and return the
- * Color Bit Depth if Input is a Digital Video, else return zero.
+ * edid_get_bit_depth_from_vid:
+ *
+ * Reads from the Video Input Definition and returns the Color Bit Depth if
+ * Input is a Digital Video, else returns zero.
  */
 uint8_t edid_get_bit_depth_from_vid(const struct edid *edid)
 {
@@ -510,8 +532,9 @@ static void edid_cea_data_block_init(struct edid_cea_data_block *block,
 }
 
 /**
- * edid_cea_data_block_set_sad: initialize a CEA data block to contain Short
- * Audio Descriptors
+ * edid_cea_data_block_set_sad:
+ *
+ * Initializes a CEA data block to contain Short Audio Descriptors.
  */
 size_t edid_cea_data_block_set_sad(struct edid_cea_data_block *block,
 				   const struct cea_sad *sads, size_t sads_len)
@@ -527,8 +550,9 @@ size_t edid_cea_data_block_set_sad(struct edid_cea_data_block *block,
 }
 
 /**
- * edid_cea_data_block_set_svd: initialize a CEA data block to contain Short
- * Video Descriptors
+ * edid_cea_data_block_set_svd:
+ *
+ * Initializes a CEA data block to contain Short Video Descriptors.
  */
 size_t edid_cea_data_block_set_svd(struct edid_cea_data_block *block,
 				   const uint8_t *svds, size_t svds_len)
@@ -539,8 +563,9 @@ size_t edid_cea_data_block_set_svd(struct edid_cea_data_block *block,
 }
 
 /**
- * edid_cea_data_block_set_vsdb: initialize a CEA data block to contain a
- * Vendor Specific Data Block
+ * edid_cea_data_block_set_vsdb:
+ *
+ * Initializes a CEA data block to contain a Vendor Specific Data Block.
  */
 size_t edid_cea_data_block_set_vsdb(struct edid_cea_data_block *block,
 				    const struct cea_vsdb *vsdb, size_t vsdb_size)
@@ -554,8 +579,9 @@ size_t edid_cea_data_block_set_vsdb(struct edid_cea_data_block *block,
 }
 
 /**
- * edid_cea_data_block_set_hdmi_vsdb: initialize a CEA data block to contain an
- * HDMI VSDB
+ * edid_cea_data_block_set_hdmi_vsdb:
+ *
+ * Initializes a CEA data block to contain an HDMI VSDB.
  */
 size_t edid_cea_data_block_set_hdmi_vsdb(struct edid_cea_data_block *block,
 					 const struct hdmi_vsdb *hdmi,
@@ -574,8 +600,9 @@ size_t edid_cea_data_block_set_hdmi_vsdb(struct edid_cea_data_block *block,
 }
 
 /**
- * edid_cea_data_block_set_speaker_alloc: initialize a CEA data block to
- * contain a Speaker Allocation Data block
+ * edid_cea_data_block_set_speaker_alloc:
+ *
+ * Initializes a CEA data block to contain a Speaker Allocation Data block.
  */
 size_t edid_cea_data_block_set_speaker_alloc(struct edid_cea_data_block *block,
 					     const struct cea_speaker_alloc *speakers)
@@ -590,8 +617,10 @@ size_t edid_cea_data_block_set_speaker_alloc(struct edid_cea_data_block *block,
 }
 
 /**
- * edid_ext_set_tile initialize an EDID extension block to be identified
- * as a tiled display topology block
+ * edid_ext_set_displayid:
+ *
+ * Initializes an EDID extension block to be identified as a DisplayID
+ * extension block.
  */
 void edid_ext_set_displayid(struct edid_ext *ext)
 {
@@ -599,9 +628,11 @@ void edid_ext_set_displayid(struct edid_ext *ext)
 }
 
 /**
- * edid_ext_set_cea: initialize an EDID extension block to contain a CEA
- * extension. CEA extensions contain a Data Block Collection (with multiple
- * CEA data blocks) followed by multiple Detailed Timing Descriptors.
+ * edid_ext_set_cea:
+ *
+ * Initializes an EDID extension block to contain a CEA extension. CEA
+ * extensions contain a Data Block Collection (with multiple CEA data
+ * blocks) followed by multiple Detailed Timing Descriptors.
  */
 void edid_ext_set_cea(struct edid_ext *ext, size_t data_blocks_size,
 		      uint8_t num_native_dtds, uint8_t flags)
diff --git a/lib/igt_edid.h b/lib/igt_edid.h
index be0ccf529..a2e3a17e0 100644
--- a/lib/igt_edid.h
+++ b/lib/igt_edid.h
@@ -36,7 +36,9 @@
 #define EDID_BLOCK_SIZE 128
 
 /**
- * est_timings: set of established timings
+ * est_timings:
+ *
+ * Set of established timings.
  */
 struct est_timings {
 	uint8_t t1;
@@ -54,7 +56,9 @@ enum std_timing_aspect {
 };
 
 /**
- * std_timing: a standard timing
+ * std_timing:
+ *
+ * A standard timing.
  */
 struct std_timing {
 	uint8_t hsize;
diff --git a/lib/tests/igt_edid.c b/lib/tests/igt_edid.c
index c358f759a..97ce52812 100644
--- a/lib/tests/igt_edid.c
+++ b/lib/tests/igt_edid.c
@@ -36,6 +36,8 @@ static const unsigned char edid_header[] = {
 };
 
 /**
+ * edid_header_is_valid:
+ *
  * Sanity check the header of the base EDID block.
  */
 static bool edid_header_is_valid(const unsigned char *raw_edid)
@@ -50,6 +52,8 @@ static bool edid_header_is_valid(const unsigned char *raw_edid)
 }
 
 /**
+ * edid_block_checksum:
+ *
  * Sanity check the checksum of the EDID block.
  */
 static bool edid_block_checksum(const unsigned char *raw_edid)
-- 
2.53.0

