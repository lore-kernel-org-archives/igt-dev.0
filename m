Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257E9606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OBAm2dqB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDDAB10E1A0;
	Fri, 11 Dec 2026 19:13:37 +0000 (UTC)
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E64910EEC7
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:08:45 +0000 (UTC)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55ea074cb4fso8794801cf.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016124; x=1797620924;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=olRk/M7+OcaOeZ3FtMPMnhee+DpG8EE0JZ4q+d0W5g0=;
 b=OBAm2dqBE5NGTZB16xUFNCXNg2C2cRAEi8wqfAQkXR3hL2AzfNT4KckXxj+LzwjDwv
 5Q5X0fXG0Pf0P/CgZIrBkLjP26VV+Uvoa/6Gzjij2J/g/qiSNjEFRBZYXb+G11J+TYYi
 yO9pQZn0xcrY3qog5hzZotBj3YFM0vnVdgKQiisZR7bgxsWxSdVM6d8jpCgf7CIyTdKF
 NdHopj06Xcrnc9/EVbXffJ6BvW3cbyCRCC1CWofaJyWXTWM1EL1uo3icGNIBxmjwwB1s
 HY6znOz85ah3pN5gaL35kfVi/6meY3n3+4uy4LnQWIgd3zMmADmi/TiT2tIyIN57Dh37
 WH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016124; x=1797620924;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=olRk/M7+OcaOeZ3FtMPMnhee+DpG8EE0JZ4q+d0W5g0=;
 b=JvOBdIDh5ztYHPTUxBu/U4y5KEKw/rutmMEmtyjUvklHCHs6Fk3RrzMTmc5q+TsiSj
 is9GKer/1zcswBIN6tDf5ad1JA82t+Pldo5cNBz9OJ3fFXhjqMigFLnvG7k50E4oQ42g
 AQqCXVtYHVp4MagZfbgzOWb5mS4l9Csb2A3qDgUxweX6NAStFWwJ/VenckKaDtYDTAUj
 +cDv5ca+HyigLmpA64ShM2zQ+abICJG+BJWRin9NqWFZ4LUqpK3EDTW+TEMLkrvdTtMr
 BuqvRttBBy0pXIx1o6TF5YLBUkgXnZb6h9tRF152t4EwyWPps3/nBFRm/sujh0ds9XB2
 kTEA==
X-Gm-Message-State: APuU4Z+32U+sqGeec6faRyDD2TA9DXrLIr8xmufHRLCYDvQN+WjKJE28
 F3AAlQ5O0q/s08Z9unNkuSTIk+9gCR5yY3yE9+lHDRi2a+aez4OiY+yrC1ZGp9EIE+a4VT03G3A
 FgpIt2kHXdo7FpA3hjyBZY8PadVgD123Or5yuj0OANsiHdnr1jG0AOPOxdx2GBgCipxp/8C69mv
 dKqn8Ae8KyJcAm6ZnYzObGOk6AXa7pE4g4KC6fHalYP8nE8Z2qoLMpexmVUwYR45J9ZXo=
X-Received: from qvbdn20.prod.google.com ([2002:a05:6214:954:b0:923:ce4f:3249])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:574b:0:b0:533:32f3:1db9 with SMTP id
 d75a77b69052e-55e98f8fd31mr64386561cf.11.1797016124322; 
 Fri, 11 Dec 2026 11:08:44 -0800 (PST)
Date: Fri, 11 Dec 2026 14:08:41 -0500
In-Reply-To: <20261210154922.1710566-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210154922.1710566-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211190843.2451540-1-markyacoub@google.com>
Subject: [PATCH i-g-t v2 0/2] tests/kms_rotation_crc: Unblock non-Intel
 drivers and drop unused format loop
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, 
 juhapekka.heikkila@gmail.com, swati2.sharma@intel.com, 
 kamil.konieczny@linux.intel.com, Mark Yacoub <markyacoub@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two issues in kms_rotation_crc:

1. Scope Intel-only requirements properly: stop forcing
   I915_FORMAT_MOD_Y_TILED for 90/270 rotation on non-Intel drivers,
   move igt_require_intel() out of the top-level igt_fixture() in the
   reflect-x loop so it stops skipping rotation-with-cursor-movement on
   non-Intel drivers (and hoist its cursor size capability skip above
   CRTC/FB setup), and guard bad-pixel-format and bad-tiling with
   igt_require_intel().
2. Remove the dead for_each_plane_format() loop in
   test_plane_rotation(), where prepare_fbs() ignores its format
   parameter and repeats the same XRGB8888/ARGB8888 test on every
   iteration, along with the now-dead crc_rect[] and last_on_screen
   cache machinery.

v2:
- Patch 1: Note skip-to-fail behavior on non-Intel drivers restricting
  90/270 to specific modifiers/formats, and hoist the cursor size
  capability check in test_rotation_with_cursor_movement() above
  prepare_crtc() and FB creation (Gil Dekel).
- Patch 2: Drop the now-dead crc_rect[] and last_on_screen cache
  machinery, store reference CRCs directly in data->ref_crc and
  data->flip_crc, and clean up data->fb_flip in remove_fbs() (Gil Dekel).
- Carry Reviewed-by: Gil Dekel and Cc Ville Syrjala, Juha-Pekka
  Heikkila, Swati Sharma, and Kamil Konieczny.

Mark Yacoub (2):
  tests/kms_rotation_crc: Scope Intel-only requirements to Intel
    subtests
  tests/kms_rotation_crc: Remove unused format loop in
    test_plane_rotation

 tests/kms_rotation_crc.c | 214 ++++++++++-----------------------------
 1 file changed, 56 insertions(+), 158 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

