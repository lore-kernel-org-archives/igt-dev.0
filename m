Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CE7606A331
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KKmaMx81
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C73310EC13;
	Mon, 14 Dec 2026 16:30:25 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33DFE10F7E1
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 16:29:12 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-54af6c38092so44318911cf.0
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 08:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797265751; x=1797870551;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nNeVfL8RCrypXZqYOPzoWEDJtO8Szv4OD1wWA3c5ccs=;
 b=KKmaMx818uGyopA5XiTDJ8AcadFZi/bHBnU0hROZoondeRi+/Dg/zi6L8FMvNJildc
 u7iuhhejS+ZUHldB4/FToo/cfRmq4nwJeJ1RUGJt3dT+PqUzKXPcBDE+qRazzbtxDmbp
 4DHSxDMIrBepJbEOtfFWqDBeJ7wBCXYambgb6TO9QS/6PSw66o0mYJvzqZR49HFhK/IM
 7EORYUZzpFK4+sAG0me6xRikbHCUA3gMDPo/PN/cGk6JJwNY9PeRStzRBGGYI7W/p5JS
 a0lDYua4TSO/pDafcyXJvUxD/FwRZzpYqESeZE3mv1YJkGbvUzRW6ZoduqBweVSSIf8I
 JbyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265751; x=1797870551;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nNeVfL8RCrypXZqYOPzoWEDJtO8Szv4OD1wWA3c5ccs=;
 b=F0z/kfXMdWHM+O3m/+l9TNKzheMejLQ2pjDJhbjk2NmD29OjzJ45yFyVec1oL8/oWZ
 I3UtwSh7iqEdJSZD6bD/gBXCe080Y/E6hF02Y9B0I+zgMFRF4SFQbEDj07cvtrImKZJt
 dKqnnLuJ0LkRFEYDBTXk5+g863qQOtIQfJ4/tP3NZnkC1sAzFeF7bVMjaqirG60ALU+d
 HtBdeVRSDKG6CwcoRtPlN3/gqGQu/031dHKZJfUASfi3fwmmX5X/NPTnvb7P+JuNoTPn
 spu+0pmk0Sk9/w1jwkSwqm6lQ243nOBB7h9y/9SVD7MDlR3qrgpHSuqJYdGGyQvqmB3C
 gb/g==
X-Gm-Message-State: APuU4Z+2ccr8+pbu/MN4S92iukgplJxm4ognp2KvEfVXbxfU3seCQEpM
 0QDJkVyrOnCy54wOjkeh4UtwoqDIWko5j5XtosY1G3ZkcPQtw6hNKrrzm9UimxjPEgQxr8qHjLK
 hl7OBBdeKDvkZusN4m7ek8k98TIwlqhUchLT6YIzl57gVk2C+gDDJa8RLSHztmdJoavA972LOzL
 oAmtZ4mfbAJzUjb2oX+8bHh2RpgDbwH3VXaWNY/yIwTtpe9OvCar1Sl6BRWgD/aO64LBo=
X-Received: from qtbne7.prod.google.com ([2002:a05:622a:8307:b0:55b:bbea:3616])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:54d:b0:55d:2e72:1a03 with SMTP id
 d75a77b69052e-55eab57fce2mr128113761cf.27.1797265750737; 
 Mon, 14 Dec 2026 08:29:10 -0800 (PST)
Date: Mon, 14 Dec 2026 11:29:09 -0500
In-Reply-To: <20261211191918.2569150-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191918.2569150-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214162909.1298494-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v5 0/3] tests/kms_plane_multiple: Cursor caps, FB
 cleanup, and n_planes clamp
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 swati2.sharma@intel.com, karthik.b.s@intel.com, 
 kamil.konieczny@linux.intel.com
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review and testing, Gil. All three patches are now
merged to master:

- d39557504fa6 ("tests/kms_plane_multiple: Query cursor size via DRM caps")
  https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/d39557504fa60d9f20cbd20b7545186f0874cfab
- cf8754f01974 ("tests/kms_plane_multiple: Fix FB leaks, seed, and latent 2-display bugs")
  https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/cf8754f0197430fe4ae711e6b808516fabb1df20
- ae159f250a8f ("tests/kms_plane_multiple: Clamp n_planes to crtc->n_planes")
  https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/ae159f250a8fd80d8ae40350a8a0b027e7e0cc6e

Thanks,
Mark
