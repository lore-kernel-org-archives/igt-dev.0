Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F4A606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zt6+nqnz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E95D410E36A;
	Fri, 11 Dec 2026 18:42:23 +0000 (UTC)
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 99D9F10EE82
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 18:41:15 +0000 (UTC)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-86c3a053d9bso16037567b3.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 10:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797014474; x=1797619274;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KglKcUFGsJ4De9uSVEjnj/TI5YqH6uROjpDgN6isbJo=;
 b=Zt6+nqnz7nusiSrZGf1W89HzTL7HS7LDOsubV0n4yOgahi+cEoa+RcsbaUHxELPBnY
 nky3t/yPDnnOmCAxpkBbf88I5KPuaOimknezo8NfWXRxWu+o/quteNLqBXfPCSKD5W2R
 unv9KhoukI10mnRFMHx9X4iOs22IHtV1kEr1qnhbL4tzXbc2MMaua6aNLV+s9lSe/tCP
 1djepEfIFQJjcdE99b4MkHMwL4YcbPF8GnCVzC9UAk4AZEiGhM7lH+zQ/cDOHCi2X3D5
 HhDBSdjp6c63WzT7Fkha9b4pm2ghR7JWWGvxgPjUoma9aPc+UPuFukjSpZiGRbAq0Ksu
 GyOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014474; x=1797619274;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KglKcUFGsJ4De9uSVEjnj/TI5YqH6uROjpDgN6isbJo=;
 b=c8F/XVC9rVJB2rEJVRPABBgfmuCT3jpkooa5oKa2QjOXunxl5kgbDGyuhzseV1khzl
 UVM3pFR6+8QivNhN3atpxDE8dYADuHz3emfdeGSozbDcgE4x0rQ/mBxxsHnpdTPNdwBD
 AqJgxWDVzvhJEFZcUh8kUHDXq0H+hlOO+DEIy/KGSpbmGb5YctSfxrmD7RxMakzJ03oD
 5nk1Jbc/og37KawdZbsqLxTO+TCdMO2hL7Jd3mDu/az/7YAv+m0hwAGBM1lARwW5Dgx2
 ducGxTLSmMEvVLVyMDuvnoZ0c5WKDf8YsNgaskHlI8kDyatdmCdWa2Z9BGIgYzX1scGb
 tzTw==
X-Gm-Message-State: AB4q+uH+iLHbPjoAREqyRhUevbZXYTktv0vK3M5TIkiOA3DRISHLVJUT
 B8aVYcbTbUo3RXHtnfzqjoj7uXiruvev13T8Guf2hnkRaJBWkoFuyzrkFh9CQxEZncwVVeOlZFY
 4txlK1XmNVAIKIA==
X-Received: from yxth15.prod.google.com ([2002:a53:b74f:0:b0:679:5a73:6828])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:12ce:b0:67d:994d:391a with SMTP id
 956f58d0204a3-680502b9085mr2175007d50.95.1797014473915; 
 Fri, 11 Dec 2026 10:41:13 -0800 (PST)
Date: Fri, 11 Dec 2026 13:41:12 -0500
In-Reply-To: <20261210231733.1754386-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210231733.1754386-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211184112.3694178-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t 0/3] tests/kms_multipipe_modeset: Support partial
 outputs, valid CRTC routing, BW fallback, and cleanup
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

> This series fixes these four issues so basic-max-pipe-crc-check runs
> cleanly on multi-pipe systems with 2 or more connected displays:
>
> 1. Clean up pipe CRC handles, primary plane FBs, outputs, and the DRM
>    fd on teardown and in the exit fixture.
> 2. Relax valid_outputs == count_crtcs to drive up to
>    min(connected, count_crtcs) outputs (>= 2) with valid CRTC routing
>    checked via igt_crtc_connector_valid() and
>    intel_pipe_output_combo_valid().
> 3. Call igt_fit_modes_in_bw() before sizing the framebuffer and
>    collecting reference CRCs so both reference and simultaneous commits
>    use bandwidth-fitted modes.

Nit: "four issues" above a 3-item list.

Before v2, please Cc the test author and recent display reviewers on
this file (Karthik B S <karthik.b.s@intel.com>, Ville Syrjala
<ville.syrjala@linux.intel.com>, Jani Nikula <jani.nikula@intel.com>,
and Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>), especially
regarding whether basic-max-pipe-crc-check should stay strict max-pipe
with partial-pipe coverage moved to a separate subtest (and how that
relates to kms_atomic_transition@modeset-transition).

Assisted-by: Gemini, Claude
