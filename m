Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A82E606A325
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l+k0RbMY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECB5A10EEAA;
	Fri, 11 Dec 2026 19:17:36 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EE5610EA10
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:11:13 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-91c6c1e082bso14964646d6.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016272; x=1797621072;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=V+0/0T+XeoV6bQgM378r+vPeoQXJMVfbFaPY4ODQd7E=;
 b=l+k0RbMYbHwGvFEzXMN+Bx6tcGLT13OCjcvFq8CRL8ms1ZpME0l5+mHOV1y/3Ka1NA
 BzeI2phft5DDMuLpifMdjnzZEmzp2iFKvHP8ATZkSr52MPQeHCLd/QjeBp0KU9ISfeOj
 ACIoEONFlmbMVUmdPnLZev06Nk4jtcIHOvEKqkmJfO/zw7zO9J4fPR04EyUvInxmAEJR
 NC4Q75zpOjyCLblCcWfB9AahRYwbcayY4ivINbd6hwUfWlSOKX5uHC2kBDVkPFnUFesx
 Q7BfibgCsPRd7eHy7T7Ckd6RKi7kRw9LGDSH5PCV6kdV23eD68NWaof7vPEWsyRrqAhS
 GO1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016272; x=1797621072;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V+0/0T+XeoV6bQgM378r+vPeoQXJMVfbFaPY4ODQd7E=;
 b=bFIAmcDWJannx/L9HxKhlDTfEWwiNfk1BxjkzTEG+Uc8/My/kVVQqAkNn41ymdOYgJ
 ekbNqgUo7yrF+FAUeL2DvE10zpEWnPeZQpdTkcWO+A43ZfFhOsosKpoYe/Sf0jerRMU+
 PJcLeEEK0biAEsn0hkjb33bYb0bb4iNVJqp5ssBCVEnmsg5FvRfJ96YgfU4OVQ44NAll
 M1soNNfup45rSpW1XFmGA2hw8E1XfQFGs9STS4LEQ8kwb953OvraHAptbH3EAAxVELLN
 RaL7H31N6o5PBemis1gIxkZr2F5mC017VMGosYOe+8HJ58R9oANq8GbsCS2v3vKSbagW
 j2VA==
X-Gm-Message-State: AB4q+uEZgMOHsdKA9RUjP/3hHCO9RmLsHsvsfb02dXkSagr6NuYarvD7
 GUp5epkxlSD7fgaI8iaISHo4oDXKSvjwxb7rtzQ+DWlgdhgvoSiqONN1BwS/uNwiH6Li9c/L4eC
 /StZbEgQnqaEk+aoeIJwb0w==
X-Received: from qvpj4.prod.google.com ([2002:a0c:eb04:0:b0:921:d1da:7ac3])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:1bca:b0:921:cac9:9bc4 with SMTP id
 6a1803df08f44-923f3c9142cmr6175206d6.4.1797016271942; 
 Fri, 11 Dec 2026 11:11:11 -0800 (PST)
Date: Fri, 11 Dec 2026 14:11:11 -0500
In-Reply-To: <20261211184116.3694697-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211184116.3694697-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191111.2483954-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 2/3] tests/kms_multipipe_modeset: Support partial
 outputs and valid CRTC routing
From: Mark Yacoub <markyacoub@google.com>
To: gildekel@google.com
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

Hi Gil,

Thanks for the detailed review. Every item is addressed in v2:

- Driver requirement tag: dropped "Driver requirement: i915, xe" since
  the test opens DRIVER_ANY and runs on non-Intel drivers.
- Shared 1:1 CRTC helper: extracted the backtracking 1:1 CRTC-to-output
  solver into lib/igt_kms as igt_assign_crtcs_for_outputs() (v2 patch
  2), without mutating pending display state or running Intel joiner
  checks prematurely before bandwidth fallback.
- Redundant drmModeGetResources() / min_t clamp: dropped both and
  switched to igt_display_n_crtcs().
- Separate partial-pipe subtest: kept basic-max-pipe-crc-check strict
  max-pipe (while fixing >= count_crtcs and asymmetric possible_crtcs
  routing) and added a separate dynamic connected-outputs-crc-check
  (%dx-outputs) subtest (v2 patch 3), noting in the commit message
  what it adds over kms_atomic_transition@modeset-transition (pipe CRC
  verification in O(N) commits instead of O(2^N) transitions).

Thanks,
Mark
