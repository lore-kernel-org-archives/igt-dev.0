Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D213F606A685
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+yE5rIQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 813AE10E36A;
	Fri, 11 Dec 2026 18:43:25 +0000 (UTC)
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1707C10EE89
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 18:41:20 +0000 (UTC)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b3b7d66416so17169557b3.3
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 10:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797014479; x=1797619279;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=giCn+4ML2j3hMtM232bQ3zCgPsk20rkAWu13s8zoUkI=;
 b=D+yE5rIQndtmrroRgOsxjYtSkwkiMGjFs2ucF3CQ4EyrF7rupImg05Slm09FbTAkHR
 G4QzH/3q9JTZgmKKGDKUCaV7GAliQegyEi0dvK0GOm3l32IjzRpQNpumzpvql2g5QhCX
 0Z5zGb3M3xgFn/wqHcQiN6bjxa/tcZu4sdUOBMLcQ9g0JuryenA24SKxYhIbHMN7MXUY
 sQXZ4qSkcWaykXm+l8WcDpCWH090Xf8goUizWhPr0X2KgGhUyyaUr9lLhQwFOs/rvcwt
 ofDYyxNh3qvB9EGJiUZvSjqXjAVuZCbq525ErXZ/Ijrse25ZhaZIWyy2e/e3ecidL4qq
 lDDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014479; x=1797619279;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=giCn+4ML2j3hMtM232bQ3zCgPsk20rkAWu13s8zoUkI=;
 b=El2u5PWivfQmAtRaYxG4g5RKaQ5427TyLtQLFhh3Ubt/eVtqKnbhGRyjpw25bPNtvy
 TOQHN5JA9+Rg/nBWv75ux8SVzUv2gFEsvq3b31ZnvwGVDcRnS6FEoc85v8sbFq3vOeos
 sC12OQs6oRqk/jajWFrwVNrVx7QmK7eQ9Spb4oZcA23vz4jyurFTZcfiUqzSgyT/gPST
 T2uXS+W+eOn7i9Cs+H9B8lZPeKk+jx0fPQTPCiu7QzUQf2wC9gd82alfzo0kpYVFri6B
 f9b822dnWTPzOEnGWTKnFZm6H51pRjo+20mT9safe/7WiWFLAfaoau5a5ua2j0w9LWbE
 oOGQ==
X-Gm-Message-State: AB4q+uFrmuMk0Mj0R8KdkWk8tuXdIjW5DDcUS7BJ9fpckpJ5OhHFAsJH
 WX75H5wDuiDokaNDmty3anNy+8vEx77PIB0+xN6TUoQ9ffEKGKh0nx1Xx2i1NJrqF7mEcTchzYh
 OU5zz930s9q9zpg==
X-Received: from ywblk6.prod.google.com ([2002:a05:690c:5706:b0:8b4:d993:e8de])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690c:698a:b0:8b4:da1a:8f6e with SMTP id
 00721157ae682-8b75ea978c2mr16415547b3.17.1797014478926; 
 Fri, 11 Dec 2026 10:41:18 -0800 (PST)
Date: Fri, 11 Dec 2026 13:41:17 -0500
In-Reply-To: <20261210231733.1754386-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210231733.1754386-1-markyacoub@google.com>
 <20261210231733.1754386-4-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211184117.3695004-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t 3/3] tests/kms_multipipe_modeset: Fit simultaneous
 modes within bandwidth
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +	/* Fit simultaneous modes within available bandwidth before sizing FB */
> +	for (i = 0; i < n_pairs; i++)
> +		igt_output_set_crtc(outputs[i], crtcs[i]);
> +
> +	igt_require_f(igt_fit_modes_in_bw(display),
> +		      "Unable to fit modes in bw\n");

Two issues here:

1. No primary FB is attached yet (igt_display_require() reset planes to
   FB_ID=0). Drivers requiring an active primary plane on an enabled
   CRTC (amdgpu_dm_crtc_helper_atomic_check() and
   drm_atomic_helper_check_crtc_primary_plane() users) return -EINVAL on
   every TEST_ONLY commit; __override_all_active_output_modes_to_fit_bw()
   retries -EINVAL across all mode combinations before returning false,
   turning the test into a slow SKIP. On i915/xe, plane-less TEST_ONLY
   also reports zero plane data rate (intel_bw_crtc_data_rate()) and
   skips plane-dependent DDB checks, so the real commit can still fail.

   Create data->fb first (sized across all connector modes of the
   selected outputs, since the fallback sorts by clock descending and
   can try modes larger than preferred), attach it to each selected
   primary plane before igt_fit_modes_in_bw(), and clear planes/outputs
   before the reference CRC loop (as kms_debugfs.c and
   kms_atomic_transition.c do).

2. igt_require_f() masks genuine multi-CRTC atomic commit regressions
   (-EINVAL/-ENOSPC across all combos, or any other errno) as SKIP. Use
   igt_assert_f() (as kms_display_modes.c does) so failures are not
   silently downgraded.

Assisted-by: Gemini, Claude
