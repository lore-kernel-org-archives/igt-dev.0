Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2880606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gXNqvyEy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56B3410E6F0;
	Fri, 11 Dec 2026 19:23:33 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DC4210EE93
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:12:29 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-92179251e32so17736386d6.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016348; x=1797621148;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=x2uIRKF34rdi1w5J6lIGqMNjlArdk5wAUSMT9J0sRvQ=;
 b=gXNqvyEyoJldW7N0AOyifDfxde2sMn5Hi0oJeoxC5XGcYuf8NGjej2taptNItnouAn
 dB9H2CkNCTvpQNZ/NqdB1YyyyIbGbehT9u0bb+37dN5INyEHyRgBhud98o8p/TsW5WTw
 ntMk8zF+n5KMRUaNTZCeISRkn4+qGPdgXeUlh5FtwE6BeAs3AbBgYpOB1bE913VEt+VI
 PY/pDj8WWzcsxGicvQnqmnMRUlQkgTW1jhuLocMy+2i3lfbktWCZZurfcVFPuvLwGhdK
 B3PcN5rqAjY2CreMFRMTS+FggFLSGiNm0oMLwYPxgDLINLV2SAPigucIVlu0ih6YASiq
 cpag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016348; x=1797621148;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=x2uIRKF34rdi1w5J6lIGqMNjlArdk5wAUSMT9J0sRvQ=;
 b=H07CMkaEBKgKs2ljD5IwsAceC0UrvwGgym9tx8eo/XgHWsoCV21yognKdrOTAyK49e
 7AUgu543K0Hay0UgDVCl+c86xn+8rgA97VvoArl5ALE/7NKj7x4GhHTDphHFDJXlvUPd
 JK1QFe0pUmvKvt7j8eLqxzrofungDpM7r17+fSs/LiweDqi26oiJiGqmEG7Tc7Y++nfq
 K3htqQicZAY8rbmxgE99LnyT+Zzck8rmCSh0mmmTYuot0/EmYDW7x7PcCcG7wr4pA7hb
 4Psz+NppWWE6BLklMbDPv3Q8dwh/r4FAzpX4nCQR3vAYJG5XfOwzlB6oZZCLbsELZeqO
 /4/g==
X-Gm-Message-State: APuU4Z/tHoHWUJ/rJHNOxDnsDQPu/wPpslfmZDr1ouUmWH9FkEO1C39H
 ZuPcd/8LzOnlqXGwtHi0EI4Q5rZrxCzMMN0Ued6JkFYfpHRk6kMRUv/zPal3fB5tqgAkBGMtXEp
 SDAWdXbNy4S4kdbk/N38Xa6BmiEhAnzqRPpXOkwGjxAoXizORwrxDogmkzm859qDxiGcFCG0M8n
 iUZ0iN4vXwgpC45uKASdVs7XmTzr8wIzcc9X6es2tSrQAzVJ/x7uKHzhoJjSzKzPmYJIg=
X-Received: from qkbde31.prod.google.com
 ([2002:a05:620a:371f:b0:93f:22ca:10eb])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:3952:b0:949:bcc0:d05c with SMTP id
 af79cd13be357-94ae6d9adedmr584586885a.51.1797016347859; 
 Fri, 11 Dec 2026 11:12:27 -0800 (PST)
Date: Fri, 11 Dec 2026 14:12:23 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191227.2494278-1-markyacoub@google.com>
Subject: [PATCH i-g-t v3 0/4] tests/kms_multipipe_modeset: Cleanup, valid CRTC
 routing, partial-pipe subtest, and BW fallback
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, karthik.b.s@intel.com, ville.syrjala@linux.intel.com, 
 jani.nikula@intel.com, juhapekka.heikkila@gmail.com, 
 Mark Yacoub <markyacoub@google.com>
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

kms_multipipe_modeset currently leaks pipe CRC handles and plane/output
state on teardown, assigns CRTCs sequentially without checking connector
routing compatibility, skips when connected outputs differ from
count_crtcs, and does not fall back to lower modes when simultaneous
preferred modes exceed bandwidth.

This series addresses each issue cleanly:

1. Clean up pipe CRC handles, primary plane FBs, outputs, and the DRM
   fd on teardown and in the exit fixture (Reviewed-by: Gil Dekel).
2. Add a shared 1:1 CRTC-to-output assignment helper
   igt_assign_crtcs_for_outputs() in lib/igt_kms.
3. Use igt_assign_crtcs_for_outputs() in kms_multipipe_modeset, keep
   basic-max-pipe-crc-check strict max-pipe (supporting >= count_crtcs
   connected outputs), and add a separate dynamic subtest
   connected-outputs-crc-check (%dx-outputs) for 2+ connected displays.
4. Fit simultaneous modes within bandwidth via igt_fit_modes_in_bw()
   with primary planes attached before collecting reference CRCs, and
   assert on failure.

v3:
- Resend as a standalone thread so Patchwork creates a clean 4-patch
  series instead of mixing v2 4/4 onto the 3-patch v1 series.

v2:
- Add Reviewed-by from Gil Dekel on patch 1.
- Extract 1:1 CRTC assignment into lib/igt_kms
  (igt_assign_crtcs_for_outputs()).
- Keep basic-max-pipe-crc-check strict max-pipe and move partial-pipe
  coverage to connected-outputs-crc-check (%dx-outputs); drop redundant
  drmModeGetResources() and Intel-only Driver requirement tag.
- Size data->fb across all connector modes, attach primary planes
  before igt_fit_modes_in_bw(), use igt_assert_f(), and check
  intel_pipe_output_combo_valid() on the fitted modes.

Mark Yacoub (4):
  tests/kms_multipipe_modeset: Clean up CRCs, planes, outputs, and DRM
    fd
  lib/igt_kms: Add igt_assign_crtcs_for_outputs() helper
  tests/kms_multipipe_modeset: Use valid CRTC routing and add
    partial-pipe subtest
  tests/kms_multipipe_modeset: Fit simultaneous modes within bandwidth

 lib/igt_kms.c                 |  90 ++++++++++++++++
 lib/igt_kms.h                 |   3 +
 tests/kms_multipipe_modeset.c | 196 ++++++++++++++++++++++++----------
 3 files changed, 231 insertions(+), 58 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

