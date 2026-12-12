Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2F4606A31D
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A55d28HN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D61F510EA78;
	Sat, 12 Dec 2026 00:22:45 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DF3B10EAA7
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:19:23 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921dd972129so24806026d6.3
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034762; x=1797639562;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JzZO44/EncrqKSqeQDHAiJEKKQqImud1GTgo9OaCleM=;
 b=A55d28HNE2SR9KP05WtY7VYvi+f85CGYNAWOsuAwapyEznOG+Kzec43lCS3oRkjiPy
 65/KWOq5I09QOhOcJ9jAFmjGTAKo4BV+saDUh3ftV2ZlkTiItzcAuS3ybjJq77xarI2P
 +LJBkst0RxzDANOVRzIxRd9LHFEhuhZWM09n2JKwrDyyJ9Jy2KAgqvqQFY+0xtbDfuIj
 UlAgLaEIn5hGvAaOJK2+dvrIlptNUPVKHTUE7L4o5q+zuvbW6BuFM+ycjRIe/nU7L/VU
 MrnP96u8uEOCeGTQyOvKn9LcGtaNQf/hVlzIzFCA+DRHMuikBZsFMn84oexLnvmb7o0S
 Vy9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034762; x=1797639562;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JzZO44/EncrqKSqeQDHAiJEKKQqImud1GTgo9OaCleM=;
 b=DWDNmzgS4+L8JIWcGDbNwEHdxesdqe1hiUJNCW5nWBcMhLqfArKX0FHyc6yRaB/sri
 uLf5am0eLbDWfotZYvROOIgkpsarvfly3crLZAq73iD9yUxihxGRY0wQcY6vtiWcX1oM
 r39Xb6InbsFloPfxVqkVSrIrgke5gZCtyuwB9hEXdlyzm77MlkVipYwEZ+P1SnOcyc9L
 2mvYC76cvCXWSO7lsUUbSTX7+4VInsD33TZKXP9VnON9v/TefOhQaVC8qBZvW/bnnkdO
 biHDkje30XiWOKRNtKQzu5kuvZGBMkONmgAuVtkJKPtuHAVEoqnW/5XCkGMLnziknbog
 MDmQ==
X-Gm-Message-State: AB4q+uHihzhUMuyKP5ghB3DeaJ6/M5v6H8SEnRs2/7807T+pB8TkvrSA
 WnXuH0ZptFLsY+zKC37BD54q+9Ns1nCeTXLyv2wk9OrmR6uH967GUSUx3Tc+IbwjztllHGmRCZf
 AQd+OW/rfwtrVd4epzkBlCQ==
X-Received: from qvbek7.prod.google.com ([2002:ad4:5987:0:b0:921:db5a:6d9a])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:3110:b0:923:c549:788c with SMTP id
 6a1803df08f44-923f5e57efcmr5646606d6.37.1797034762413; 
 Fri, 11 Dec 2026 16:19:22 -0800 (PST)
Date: Fri, 11 Dec 2026 19:19:21 -0500
In-Reply-To: <20261212001047.1297154-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212001047.1297154-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212001921.4111697-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v3 3/4] tests/kms_multipipe_modeset: Use valid CRTC
 routing and add partial-pipe subtest
From: Mark Yacoub <markyacoub@google.com>
To: gildekel@google.com
Cc: igt-dev@lists.freedesktop.org, karthik.b.s@intel.com, 
 ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com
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

Thanks for the review. Addressed in v4:

- Restored "Driver requirement: i915, xe" to match the other cross-driver
  kms_* tests and avoid Intel testplan churn.
- Added reset_test_state() at the top of run_test() (free_pipe_crcs(),
  igt_display_reset(), plus try_commit2 + igt_remove_fb when fb_id is
  set) so connected-outputs-crc-check starts isolated if
  basic-max-pipe-crc-check fails or skips mid-run.
- Kept connected-outputs-crc-check accepting n_pairs >= 2 (including
  n_pairs == num_crtcs) so harnesses can run it standalone on both
  partial-pipe and max-pipe rigs.

Thanks,
Mark
