Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A743606A31D
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X07lQfSA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEF6E10E04A;
	Sat, 12 Dec 2026 18:07:56 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0492A10E04A
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:00:55 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a358881793so1172098f8f.0
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098453; x=1797703253; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e69QNylde76bjLeAaPU3x5EWlvdC0RWK+wkEQXTP3Ik=;
 b=X07lQfSACznlo9RUeM1GRxG1yC+agBVJJt3jbMYJNnfdzoTQrsS5c2P66tGkhBfrCl
 Hc/WjrPFKhxCIP7VkNvnZU1f2VUbK8N7FCqdThkLpCOFgnd5KPqW+d4fx2xDsqR1X/Ss
 ScmbVW3jWcSNo5Y26m+Il3TYliluOfl0ToZt5ymrJqMR7T3bdaIcNNw/vhpGnIxfTFdl
 XY7iJhpYjRI8W5HJcaeiKc4yrbMTdFw60a39K6t/17A4HpydLWM7isLE9UAyXwdx8VsG
 euQjhCsM58QvpNQqz6dYJhNKEk2bixNCltUiIlkNChGNPrnvbEzxl5Giu8cR0JUaKqjs
 fPTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098453; x=1797703253;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e69QNylde76bjLeAaPU3x5EWlvdC0RWK+wkEQXTP3Ik=;
 b=MK+sPla86l1wUrJ/CQF+M9UgL/GjxUMaRRyaAOVyuBOUgpiEFxRohM+996+NPEHR5g
 IcqU9U/EqGrDPa4jAImbyKFpjw2E6ARWAheKcm/NF9rnJk/YtWRrjv8yOGdw1TdbW1hs
 fZRB4URApCZlMnwbUfdSOTOpW1RYpN+NQkYr11Yrz/FQgQQ8J1l7jGw5jXp7ip4ZtaGf
 EFKyYYpcR6vJjTnBaWb0qFNhoZRmKymsB2yuZWiTXfdLZDJNBQGnRReQIG3G8x5Sf2Gh
 SP3uFXqoa9QrT5yaLJ9fO+dpvvAwRXtDLNzYA8z14I1lsQkw944EOEFuINKwCYpb4JAw
 zRrg==
X-Gm-Message-State: APuU4Z+GpJr5jKAfCALcHSCZ/PuP3sVsWz3t5kKPn5D18U5JbK8R3FEI
 WO9DGcHUDtwWUVFyEpMBnqniSD39V45MPtBNMEsWtExciky5RBHVJ0ZBCM3xMH2H2ZA=
X-Gm-Gg: AZFdTZd/tX97sbSbeNB9l84LBw/wEbsUe1YdQKmIZ2VMEF4Z7ovarawfmo6jTN75qjm
 QRy3UzQy72dd/Vn4dStK6OjWRzu9sLCKWQKtRVPiup5Xj7U8dIhLFAr78NoCy28Fby2vTorK8e+
 IhdMkvTL7rYnyjhU0CboYz6eZcZn9k9zHCDBcHsUwo+uPPI9RHFvYAIwwqvy0RUi8AAOjy37nwp
 hdtPQlb/1khZUnc8XVE04v0WMQAi9LPF7Un9spQ1mRakJW/TJ14YWf493l0JBlLA0kpNpGKW5L2
 aPu3O2jPod8DVQ2+0H1BSo4j5NtLc1WJ/SUePYYDZibFVUmV0z1vbz4eyXrBW3QqJokxkf0xNBo
 S0MBm8Zpdl/x4/2ED3wRwempb4QKMkzwdM8rmoOLHAEidkKIXzxrqwZSvbQqJFqhBYgi82Vnxnl
 QlO2AZkOY7cEGE7VaAGsPQvdnP7lWAaVBpxTz9CnIs2Axz9h03ld3/bPT6rPxK77ip+ddkw63un
 0KQwnHF4FDy9bbih8SPKo1pe83mUMfMu18Dl0TMYYKw3trCgH36eMWFWuRp83xKJf4/+S22tS7y
 MhltbkPeRqlgDLPMjyHnCp4mHZGEiIb9TMlueai3Thlpn+0gEeTEA1RC3pRpqcZkzX38bpXVPNa
 BJvDubS/tymcy
X-Received: by 2002:a05:600c:4e15:b0:4bb:6814:738c with SMTP id
 5b1f17b1804b1-4bc34d7c2a7mr34530865e9.22.1797098453247; 
 Sat, 12 Dec 2026 10:00:53 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.00.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:00:52 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 06/20] lib/xe/xe_oa: Fix gtk-doc comment blocks
Date: Sat, 12 Dec 2026 17:59:37 +0000
Message-ID: <20261212175952.61212-7-lmamrikishvili01@gmail.com>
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

Some fields of struct intel_xe_perf_devinfo in xe_oa.h have a "/**"
comment directly above them. gtk-doc reads every "/**" block as the
documentation of a top-level symbol, so building docs reports "Symbol
name not found at the start of the comment block" for each of them.
gtk-doc has no inline field comments, so turn them into plain "/*"
comments, like the other fields of the struct already use. The text
is unchanged.

While at it, fix the "Maximu" typo in the max_slices and
max_subslices_per_slice comments.

No functional changes. This removes all "Symbol name not found"
warnings for xe_oa.h from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/xe/xe_oa.h | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/lib/xe/xe_oa.h b/lib/xe/xe_oa.h
index 020f6d058..9b0d494b4 100644
--- a/lib/xe/xe_oa.h
+++ b/lib/xe/xe_oa.h
@@ -74,13 +74,13 @@ struct intel_xe_perf_devinfo {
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
@@ -123,49 +123,49 @@ struct intel_xe_perf_devinfo {
 	/* Number of color pipes */
 	uint32_t n_color_pipes;
 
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
 	uint8_t slice_masks[_DIV_ROUND_UP(INTEL_XE_DEVICE_MAX_SLICES, 8)];
 
-	/**
+	/*
 	 * An array of bit mask of the subslices available, use subslice_slice_stride
 	 * to access this array.
 	 */
 	uint8_t subslice_masks[INTEL_XE_DEVICE_MAX_SLICES *
 			       _DIV_ROUND_UP(INTEL_XE_DEVICE_MAX_SUBSLICES, 8)];
 
-	/**
+	/*
 	 * An array of bit mask of EUs available, use eu_slice_stride &
 	 * eu_subslice_stride to access this array.
 	 */
-- 
2.53.0

