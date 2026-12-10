Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97930606A32E
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kawTAtVW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48BEF10E043;
	Thu, 10 Dec 2026 23:18:43 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5A70112FC6
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:17:35 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-947a607ec40so32667585a.3
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796944655; x=1797549455;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=N8eMd7PMQ7FQ1PRG3pMWZXUnxPfA/J/7gTkQddrxrgw=;
 b=kawTAtVWC2Wy51Snu2DKXASX67l6HVV2qxtVIYfvM+vRMW33adix95xVdm4lB5uT4U
 Qq7LSfKVKsKcf+DEm/GZwuFLpA+SC8RsGSbNHzyxz2SzB5r1zF0CIECLzMnt8PgP4uB5
 9lbsMt75tdBd1NHmYjOTsNK+TiS7a8pW+8usbJ/CuFQd6UfURZT/Sxd1Lq6cv5yaXDq3
 6Kpk22rCeJPnCqK0l8PMzQdmIc025JLMzNbjChBN1uRa+3Fv7SatnhlqfnP6bH+aACBj
 sVSjJ6A1EpzLQV8sPieiHBZnOtkEyXOexuxFSoBMBWW55ivbMLnQZgSl0S6Hnp4WiGuV
 vjsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944655; x=1797549455;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=N8eMd7PMQ7FQ1PRG3pMWZXUnxPfA/J/7gTkQddrxrgw=;
 b=Inn2bMGVKEm30uGxp/w1Z9y/AxyC5plmqGJKUSU2HsTHhSDnuB9Slk9LY0DJ+St0/4
 Ix5xWKPJ23OSZZkBVhIpOZhhzYuZ4lK71gp9o8tJNOserwV5cW4CvbPw9vIzcxiZJ2TJ
 IvHrrxPSzm84CmCy7rwA8linsl5Vph4pbbTSF0aOImGgTRVL7lPPY4UWImLplmtDwVvr
 /9gGa73x+Ucq872uM4/globyL/BzlfUy/gNwaK3ye5nn0lQ90GUnekZzD3MHO1Pd+Uc2
 VQfpI5bVbDCo6ONspVWdwlWN4XObup6L/RHrtUUUqnYlQlowZb4ou5uID1gmghBaB6T+
 1B2g==
X-Gm-Message-State: APuU4Z+jGwrsfG9jZsVqZeASI4mSHMv/ICu7kJEwwlOTe/qbRynLaFVQ
 WEsrGh2VhgBNPVI3AkHjXI4j6GD543EkdIvZwlsESbBKtJv8awzvk21LnVEdlWS0tSlsfad5bk9
 EodFdL90lU/GBJI7n67a/zQ1gjHC+zVTvI8UyLjqtmnPZTq3vGSQh4V5L4jPUhKDBdxuoyrZckd
 pvhjBZJy4KZvt9xbcb7CVWDKaalfnMDex3a/RsPl5Fg/MupsByjkfvaeWKa6vnZqLRO1M=
X-Received: from qknpe27.prod.google.com
 ([2002:a05:620a:851b:b0:94a:5422:84cb])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2914:b0:93e:48fc:aa88 with SMTP id
 af79cd13be357-94ae6ec8355mr106390185a.44.1796944654327; 
 Thu, 10 Dec 2026 15:17:34 -0800 (PST)
Date: Thu, 10 Dec 2026 18:17:30 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210231733.1754386-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/3] tests/kms_multipipe_modeset: Support partial
 outputs, valid CRTC routing, BW fallback, and cleanup
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kms_multipipe_modeset currently requires connected outputs to match
count_crtcs exactly, assigns CRTCs sequentially without checking
connector routing compatibility, does not fall back to lower modes when
simultaneous preferred modes exceed bandwidth, and leaks CRC handles
and plane/output state on teardown.

This series fixes these four issues so basic-max-pipe-crc-check runs
cleanly on multi-pipe systems with 2 or more connected displays:

1. Clean up pipe CRC handles, primary plane FBs, outputs, and the DRM
   fd on teardown and in the exit fixture.
2. Relax valid_outputs == count_crtcs to drive up to
   min(connected, count_crtcs) outputs (>= 2) with valid CRTC routing
   checked via igt_crtc_connector_valid() and
   intel_pipe_output_combo_valid().
3. Call igt_fit_modes_in_bw() before sizing the framebuffer and
   collecting reference CRCs so both reference and simultaneous commits
   use bandwidth-fitted modes.

Mark Yacoub (3):
  tests/kms_multipipe_modeset: Clean up CRCs, planes, outputs, and DRM
    fd
  tests/kms_multipipe_modeset: Support partial outputs and valid CRTC
    routing
  tests/kms_multipipe_modeset: Fit simultaneous modes within bandwidth

 tests/kms_multipipe_modeset.c | 214 ++++++++++++++++++++++++++--------
 1 file changed, 164 insertions(+), 50 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

