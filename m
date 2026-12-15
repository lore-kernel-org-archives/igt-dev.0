Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CCE606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dUvXiVe1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D635310E185;
	Tue, 15 Dec 2026 19:45:06 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E01E610E185
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:42:18 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55e66b88b31so17126201cf.0
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797363738; x=1797968538;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Gbp2vBCH3DqxhTMCwGseAxAa9KlH1yalkD185KZUIZs=;
 b=dUvXiVe1WMo5RgCR9ZDiZ1WNFpZq1NEgx3qpHXKgl9lXSYnQa733HUhEjWt7dfIiOU
 UJ6lVw8Hh1LgIni427+ZiC/Xd+n4Lx8c5xcn6XaaO1SuJjHptntBC5xIQDxY8U+QMW6i
 ulx/rj5rvZGEMC7i0oA7e/7OZnivFE3sfaP6M6q623htoPQy38tYzm5beNy45jFIaov4
 jGlhgc/37EyQLeUBR8NvNOYukw3btJkL55XgQ78r0jHcypRsy0JzsZf/aBbL65FASpN+
 Utp7HpgMWM2zy7GL7n1RqqjRPBby7jK17LyoT1yZpWlYsDpCM18wTtCDaWsvVlcyHRoC
 CS/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363738; x=1797968538;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gbp2vBCH3DqxhTMCwGseAxAa9KlH1yalkD185KZUIZs=;
 b=O8jQeGUHPyE5nNvy5WNCRzLEiPdaXNcgW+pIDVqOO9RI2m/zmiLh29Ddl4Mw2AhiPK
 00C0nFBWhijBI3z671kVo96bL5h/eI+icYhXJCdnVNdwHNI4l/wOCOrZRJnVOcX5u2u9
 rBixiEAW+GTlf5S9taaW3RB1Eu/0i6dfIn49t89a/nDRBMTX88HxmuzOqSMT2r+aegS1
 UpYwYru3vfeBvAljqX3tkN0ZaUDzayTCNOsUgRHoZKjfGDl3GlGgheGl8LapJ54eYs9q
 h9pHOVZ0jIMYiVZyitaKxV/scIWOoQRt3VbNV5NeO4sjaBqn6ODV2kDpHYVsr7sltVYz
 +HSw==
X-Gm-Message-State: AB4q+uFAQecaIRfogpcM2zxgMb4mGkSNscfrZng6b3Diwd1vG+sZduPD
 65/7t7Na/X06t1EbZTmJSrbS87MToo59YWdYK8gJgEhKPrK4g2RoDygDJxPevr2j7QiGvn7Q4dZ
 NkrU2ca0TAY5rYqEu9zABtQ==
X-Received: from qtcov10-n2.prod.google.com
 ([2002:a05:622b:40a:20b0:560:35d5:3a6])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:649:b0:54d:ac62:b7f5 with SMTP id
 d75a77b69052e-5603da88b32mr9049841cf.3.1797363737544; 
 Tue, 15 Dec 2026 11:42:17 -0800 (PST)
Date: Tue, 15 Dec 2026 14:42:16 -0500
In-Reply-To: <CAF60PtwPqWORoqxjDTOe86P247V+cst-52BZNrZ+yMTBcdAy1w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <CAF60PtwPqWORoqxjDTOe86P247V+cst-52BZNrZ+yMTBcdAy1w@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215194216.1037509-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v4 3/4] tests/kms_multipipe_modeset: Use valid CRTC
 routing and add partial-pipe subtest
From: Mark Yacoub <markyacoub@google.com>
To: bbrotherton@google.com
Cc: igt-dev@lists.freedesktop.org, gildekel@google.com, karthik.b.s@intel.com, 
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brett,

Good catch on active FBs during exit teardown. Updated in v5 patch 2/3:

- Replaced free_pipe_crcs(&data) and igt_remove_fb(data.drm_fd,
  &data.fb) in the closing igt_fixture() with reset_test_state(&data).
- Checked igt_display_reset() in lib/igt_kms.c: both its CRTC and output
  loops are 0-iteration no-ops on a zeroed igt_display_t, and
  reset_test_state() only commits/removes when data->fb.fb_id is set, so
  it is safe when the setup fixture skips early.

Thanks,
Mark
