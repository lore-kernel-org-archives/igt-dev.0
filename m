Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01840606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OnAiHWc1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC32F10EF94;
	Sat, 12 Dec 2026 00:20:48 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B66EA10EF43
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:19:24 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923c287b30eso28903116d6.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034764; x=1797639564;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KLecnb2NshSbjrcVS2++mnT9W71vRybYHBhfeqERhsM=;
 b=OnAiHWc10L/l5jomq8EvbY4Arf5/J6zTyym0rb/TZI0A4kAKmVSTMVVKT8608gSu3H
 MFx3wI7+a0PTaFUsk4aLVV8pMHAD/aBKQ0D2jqC2Wlk717IW8mYZCsv7UGYCKAKObTMP
 Qg/6JJ0MlRcGTg4+Ak0RH8gknE11yamUSPW5muRB8AcvtDiUBFV7fD7B8UoR3a3tmxWA
 fTNxeXW0oH7KnKYYZAStNButKX3H+Vx44Xv545ET1z27fROoGfiW5ICqA/2uc2djU/7Y
 TsXh9X4OHm90W+HL4ZV6ry1etHzVrabxD1x9Uk571TKox0KvglFXxLRIPeSNxrM8Mhj3
 uB+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034764; x=1797639564;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KLecnb2NshSbjrcVS2++mnT9W71vRybYHBhfeqERhsM=;
 b=Nv/QEykM/L+e8DDdDs3o+8w4WEnc5jshBHTFrp8D7cPAAGzDe0S6Et0M+esgT//rr1
 ZFgkS+ZukcSXH4r1StV4Ob1991aPsxMtAbVnkgykHW8G/ejWCj4C1PkAD09xPrZFPtJn
 NWBSpZPSdOcTRjTcqmy2eMMWuZE8QyRj3/H5HfuGKXGliB3xL6wdHVT2e0Ji/nl80wnV
 fCzk0Ukb+veDISdhuDpb9+X+p0uSl0vmMcNxIorp+pDCemb4rbPJYpy9X4JNBvmT9ewM
 MXtD6SS7kVxbBYVcu86Dcd/cdWmfc8ZlyajXaeuv9g7HLRxKLttvLJL2+evCGcgndv8y
 U1uw==
X-Gm-Message-State: AB4q+uEnpE8Uskj+rtXpzSeTyU8BwTMLi6RDNQErKjSTgQYt7nWM1mmx
 Jh3I+c7R6gsNAJeOFEAajhNPRVxFfEkeH0wiOqRS3g6O+30TC/Rf9c4X8Et422+M1W7FYCrtsUV
 2aDq9C2vhxlkFyglhbCBejDRkqUfUEPGAH2ihyJq5kiGFNQyrw/5yVkcTc6f0ATY1bBYKa/h9m1
 EmFUS/OdgEerma8qr++z2WKRJ/9lw3R0TpbmyyKrn3sZV7Kj4MMMaK2fQrCXgVEbN6Jqs=
X-Received: from qvqn14.prod.google.com ([2002:a0c:ec4e:0:b0:923:b2f0:b37b])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id
 6a1803df08f44-923e5280815mr64925646d6.10.1797034763471; 
 Fri, 11 Dec 2026 16:19:23 -0800 (PST)
Date: Fri, 11 Dec 2026 19:19:18 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212001922.4111813-1-markyacoub@google.com>
Subject: [PATCH i-g-t v4 0/4] tests/kms_multipipe_modeset: Cleanup, valid CRTC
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
   igt_assign_crtcs_for_outputs() in lib/igt_kms using a polynomial
   O(V*E) Kuhn augmenting-path bipartite matcher.
3. Use igt_assign_crtcs_for_outputs() in kms_multipipe_modeset, keep
   basic-max-pipe-crc-check strict max-pipe (supporting >= count_crtcs
   connected outputs), and add a separate dynamic subtest
   connected-outputs-crc-check (%dx-outputs) for 2+ connected displays.
4. Fit simultaneous modes within bandwidth via igt_fit_modes_in_bw()
   with primary planes attached before collecting reference CRCs, and
   assert on failure.

v4:
- Replace factorial backtracking in igt_assign_crtcs_for_outputs() with
  a polynomial O(V*E) Kuhn augmenting-path matcher (zero heap alloc).
- Restore "Driver requirement: i915, xe" Intel testplan metadata in
  kms_multipipe_modeset.c.
- Add reset_test_state() at the start of run_test() so the second
  subtest starts cleanly if the first skips or fails mid-run.

v3:
- Resend as a standalone thread so Patchwork creates a clean 4-patch
  series instead of mixing v2 4/4 onto the 3-patch v1 series.

v2:
- Add Reviewed-by from Gil Dekel on patch 1.
- Extract 1:1 CRTC assignment into lib/igt_kms
  (igt_assign_crtcs_for_outputs()).
- Keep basic-max-pipe-crc-check strict max-pipe and move partial-pipe
  coverage to connected-outputs-crc-check (%dx-outputs); drop redundant
  drmModeGetResources().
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

 lib/igt_kms.c                 |  74 ++++++++++++
 lib/igt_kms.h                 |   3 +
 tests/kms_multipipe_modeset.c | 206 ++++++++++++++++++++++++----------
 3 files changed, 225 insertions(+), 58 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

