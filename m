Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932BB606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PtOcGSsG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 475BD10E908;
	Fri, 11 Dec 2026 19:05:42 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFB3410EE35
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:04:36 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94a7d3639f5so225214785a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797015876; x=1797620676;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5GoN3n+nDb4hhVtJMUNVzsn4LWxpvgTszkuQGOg+/YY=;
 b=PtOcGSsGRWWlsXAAv5HCVqJb1b5LwupnY8JgAub7HVmnVW0ytkqG20yI46Wojuz1da
 a/hRzyd28TgIX7KhSUQ4u7DPSvj1qFJDpApFfNh2imwbfICiO5Vkd1TCkC8TpCFWuzrr
 TKhEtWCFjPHEDKLCywvgnX76zceYp5OF4NdFKl5DyCpffC/NrseB+thxipt28+9qtzcb
 phOUnRGznHSxU44XfMn/bwZOtTPdZYzsxbpUOiDPF/lH/1dNPIT1hgZYwl2G3U/mEZUq
 ZeEbbL1wtoY3oWaGWTAqGSl74+8e3gFMLhE1P+eIbMvap8fx6v8KVYF+o75kbIdxSOfV
 EXMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797015876; x=1797620676;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5GoN3n+nDb4hhVtJMUNVzsn4LWxpvgTszkuQGOg+/YY=;
 b=GtkhK2acTFlqMEagAavzqthoORVo7qvpKTozZszoyAWZl8EGIe3YdfhlDvOMXpZDZE
 H9eynqO7wLD5O/Wf/sMOA00IoZqll4O5AG+ILze978G2w4Q/Exy7kMqBIDCpwfwuzWwh
 iKfgyg5YgvQT2s+L3lPEV2KM+iegTh4Kcmt9DBWR2iMU1XwYNfxTxb43PZ1DdrRjHQ7k
 MPva8oLyAOxfg6y+ODS7NMb7/sDKp5aTkBnOrMk72dXagPpdg49B15j4uOqtqZEcwfxl
 RECG+mho9k4HyYE9qEXQRFh13Yy7whxttuZNgAFBcZkxi4CPMc4ifdpwDGMwAPbdw0f0
 XQww==
X-Gm-Message-State: APuU4Z8zpHgcvwWueotzk4Hzaa/pTjHY6Pk+kT5VeOOojM3whyXRerd5
 C0OcEQfYzlQjjHpjK/aTp3MKpdqngvi2mb9jeWNBVfAxLSuIE1XX1P/wP6y0YkOTOxg8KNrTQ+9
 b+PR+/pVVN5HBManTagp0oKYcmwK4oQpdGPz13/eEkKmWbAxK8onTPpClJ8m+JM9gQTCs8tfl6n
 7wgDYpL6CBxIxC01l9a2KKeapA99yRyc3s367fCEtonoqpWsZ8sR9wPuSlHRCLk5r3aQs=
X-Received: from qkoe9.prod.google.com ([2002:a05:620a:12a9:b0:93f:20dc:bb74])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:454d:b0:94a:2be2:3d44 with SMTP id
 af79cd13be357-94ae6dd705fmr569696485a.35.1797015875486; 
 Fri, 11 Dec 2026 11:04:35 -0800 (PST)
Date: Fri, 11 Dec 2026 14:04:30 -0500
In-Reply-To: <20261210231733.1754386-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210231733.1754386-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211190434.2422225-1-markyacoub@google.com>
Subject: [PATCH i-g-t v2 0/4] tests/kms_multipipe_modeset: Cleanup, valid CRTC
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

