Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FAB606A325
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 20:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aYEB0gdT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BDF010E07E;
	Thu, 10 Dec 2026 20:19:30 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AAE5112E93
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 20:18:25 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a75bc3ba8so31930785a.0
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 12:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796933904; x=1797538704;
 darn=lists.freedesktop.org; 
 h=content-type:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Eud1jHok0QOEVosk4LxGpi8RzyBmju4p7of9qk2bD/E=;
 b=aYEB0gdTe3s6c+gIrUj4Zf/7X7pCeN3j2g93nhW4pmzEVLkTeL5X6RE/O0emQQUjvX
 tDnmMG1NFSz2CuSjE4lsWUAabkMay/gENoH9n9HWae0EMJWh8PABkgH0bNbBoUMNj/zj
 tRA+Xw94hmmCd8dezFJDHBv+fyjnbcwVKavhYA1CGVBWkGt3BsueG0HEVHSIJzVbpql7
 ylYv5gqmcyUchQdxyBB3rhrOsTk92LGVr8XhDfehSB8QzTy4PLqvyaZ2pR1qkvf7Px1R
 WOoFvmZwnoBNWApeNiA4H89zjgX8g0yYE4KyI2iasEqF31LcpdN6U94lJDCNnl4bssjV
 tfgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796933904; x=1797538704;
 h=content-type:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Eud1jHok0QOEVosk4LxGpi8RzyBmju4p7of9qk2bD/E=;
 b=AH49zgomorIE3aQWPUCpbNzoLP2OFv1PSG9Uvv8aevcxlpJOxQDsvOgkzVulxzjrjP
 vLqkdhyx1OlNI5Stbc9G7opSFsTYFPnANUz/XgYVN+a+wrL5tf6wrRDmzp36jrCqWvdy
 w1ZYWDgBlEPxQfjt7prgsXM8vVsM1slWr/6DwFTAMR8gUb5wI+p2tV+1oL7L40YoIBhQ
 Mcuow79cSrjgZRviMCEasb5n7RZnukfsAfu4x8yLzDMT7nvVqZ+sYSUCgZhSNLpTpiUr
 9nemZt48X2yVRFBBhtnjF7luPJ59+C9Ll4AXxMU+QTt0gZMW+Z6UlgifgtYxe/c/nhq3
 BBtA==
X-Forwarded-Encrypted: i=1;
 AL+hErEVuuP1Y12lf8zUUfCF7JSBv99BQYCdlZPKmX6joSK1bYfbWe1+4ZpDZ8HywaKIENr/AMc+OKcZ@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/gejco9VY4XHNZdzIfDuvQmAgdMm8v+NTS88puB1NBoYP5F0r8
 q1LlJHPggXnokEg8HUuqajy/sDwIuHsnLfe8ZVwvNkj6fCUMOD6CMznEyQZoz1mn9EHyg+784qn
 x1mjFCa4YE7BiQw==
X-Received: from qkoe7.prod.google.com ([2002:a05:620a:12a7:b0:949:5bb9:50bb])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:470b:b0:94a:70bf:23a4 with SMTP id
 af79cd13be357-94ae6dad87bmr21808685a.50.1796933903878; 
 Thu, 10 Dec 2026 12:18:23 -0800 (PST)
Date: Thu, 10 Dec 2026 15:18:22 -0500
In-Reply-To: <20261210151908.1206970-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210151908.1206970-1-markyacoub@google.com>
 <20261210151908.1206970-2-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210201822.1062776-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t 1/2] tests/kms_plane_lowres: Guard
 intel_display_ver() behind is_intel_device()
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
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

Hi Mark,

Two things to fix in a v2:

1. Overlay-less non-Intel CRTCs regress from SKIP to FAIL (or stay FAIL):
   Previously, on a 2-plane CRTC (primary + cursor, such as default VKMS),
   the cursor iteration called first_sdr_plane() -> igt_output_get_plane(3)
   -> igt_crtc_get_plane(), which hit igt_require_f(plane_idx < n_planes)
   and skipped cleanly. With this patch, primary and cursor are both
   skipped by setup_plane(), tested stays 0, and test_planes_on_pipe()
   fails at igt_assert(tested > 0). The same happens on msm sc7180
   (2 primary + 2 cursor, no overlay), which stays failing.

   Adding an igt_require_f() check for at least one DRM_PLANE_TYPE_OVERLAY
   plane before the loop (or turning igt_assert(tested > 0) into
   igt_require_f(tested > 0, ...)) keeps overlay-less CRTCs skipping
   cleanly without masking driver errors.

2. Commit message accuracy: on CRTCs with <= 3 planes, indexing plane 3
   hits igt_require_f() in igt_crtc_get_plane() (a skip, not an assertion
   failure).

When sending v2, it would also help to Cc the KMS maintainers (e.g.
Juha-Pekka Heikkila, Karthik B S, Swati Sharma, Kamil Konieczny).

Assisted-by: Gemini, Claude
