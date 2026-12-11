Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40EA606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZK7X+iPr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A80210F526;
	Fri, 11 Dec 2026 19:55:14 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6174110F526
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:54:06 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d3e7ba879so21807111cf.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797018845; x=1797623645;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CzWbit0B4QiVmdAM4BT8/GRy3Xl930YC5MraWa89RGo=;
 b=ZK7X+iPrirxLnT1E8Ze/QIHbC6BAvGU5WOrHA/3rf6ePcYF+iViP4xzHiQ/gpErEuM
 0T8XtCqcClpK+lrm/v+9XhxZ2VFs2xRPf7fQyTzzE4LYZaZ4JBLiNm7W8Lyp3GpkBg4K
 w36sJ9Fd8qXsTa9n3pB5S+qgLjhqGHrOSmhXsXRYTU5knZ9xBV5NnodE0XhR9qSiJiyJ
 38Nr2moEc0gshJLIWePadR7AzDkSmf8BBjOOOK6+s6z+qM4YWkY9gnBoev+003J0Okxx
 EEk/LbWJst42qeP9dTeGCsq3BQcBYdBBH/fJ0ZtwA8nkN/IlWaw6hGjjI7ePlWegzUo8
 y9sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797018845; x=1797623645;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CzWbit0B4QiVmdAM4BT8/GRy3Xl930YC5MraWa89RGo=;
 b=DYyuqAfxse3xBjTxf2z/Lt2chZPZ3f4Gd16YzPtH5T0kfD60c9JlYp9AnwcVgSrH04
 3bUMI9RQ1H0Y7cEoJ6fHqfq6xUAGJt7QGf0wtBmuP9Ualq9WPuGZnpsqFiqjxerhEAOi
 X0UofCnTAibI3DoialtT1avg7P2zYG0FqVZqaH206rTbgF0lw+abnsjzOKdkJO06cJYZ
 DeQqhyjj+Q83Dq4/HIFJlLYaN5VJ+V7gsgA7tLE1r+Obvj9drTu3Ayr1CPYastDYPdty
 cw9Dqe9REj9vwpHrsIzz0cpL1EkxoTTiAwh1k0NO0rqQOXQWs9wMhQAw8o4TM+OR+sdT
 Tgew==
X-Gm-Message-State: APuU4Z+/oNDWwRkoCatNQqNS8OaNW8+7uxvBQ3R0VXpUliB72iCjeFTQ
 ka1DCE/RRccROOfm0J+YnmEW1ME8CnkpQxhKUQWdgkdnV7GkUjacmR0f5+Zk0Dw4UlBT4pJgPvo
 ImidjZWqRlbAWqbzOHVUWHTlbC8GHlgr4aBMtHKtOjBODmZpY7UusdUvKP7P+MgTPkqcgDao0iP
 l3/ommUWQTooXMsQsicd1K0x3WNlr5tM3LeF7xwe26TEfKBh9TFbSPhtVXLiQlO/hunws=
X-Received: from qvpi2.prod.google.com ([2002:ad4:4102:0:b0:921:1c10:ffd4])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:392:b0:537:dea7:adb1 with SMTP id
 d75a77b69052e-55e98fa84a5mr60330281cf.4.1797018844914; 
 Fri, 11 Dec 2026 11:54:04 -0800 (PST)
Date: Fri, 11 Dec 2026 14:54:02 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211195404.2774667-1-markyacoub@google.com>
Subject: [PATCH i-g-t v3 0/2] tests/kms_rotation_crc: Unblock non-Intel
 drivers and drop unused format loop
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, 
 juhapekka.heikkila@gmail.com, swati2.sharma@intel.com, 
 kamil.konieczny@linux.intel.com, Mark Yacoub <markyacoub@google.com>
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

Standalone resend of v2 (identical patches) without In-Reply-To so
Patchwork and Intel CI trigger cleanly.

This series fixes two issues in kms_rotation_crc:

1. Scope Intel-only requirements properly: stop forcing
   I915_FORMAT_MOD_Y_TILED for 90/270 rotation on non-Intel drivers,
   move igt_require_intel() out of the top-level igt_fixture() in the
   reflect-x loop so it stops skipping rotation-with-cursor-movement on
   non-Intel drivers (and hoist its cursor size capability skip above
   CRTC/FB setup), and guard bad-pixel-format and bad-tiling with
   igt_require_intel().
2. Remove the dead for_each_plane_format() loop in
   test_plane_rotation(), where prepare_fbs() ignores its format
   parameter and repeats the same XRGB8888/ARGB8888 test on every
   iteration, along with the now-dead crc_rect[] and last_on_screen
   cache machinery.

v3:
- Standalone resend of v2 (no code changes) so Patchwork/Intel CI
  triggers cleanly.

v2:
- Patch 1: Note skip-to-fail behavior on non-Intel drivers restricting
  90/270 to specific modifiers/formats, and hoist the cursor size
  capability check in test_rotation_with_cursor_movement() above
  prepare_crtc() and FB creation (Gil Dekel).
- Patch 2: Drop the now-dead crc_rect[] and last_on_screen cache
  machinery, store reference CRCs directly in data->ref_crc and
  data->flip_crc, and clean up data->fb_flip in remove_fbs() (Gil Dekel).
- Carry Reviewed-by: Gil Dekel and Cc Ville Syrjala, Juha-Pekka
  Heikkila, Swati Sharma, and Kamil Konieczny.

Mark Yacoub (2):
  tests/kms_rotation_crc: Scope Intel-only requirements to Intel
    subtests
  tests/kms_rotation_crc: Remove unused format loop in
    test_plane_rotation

 tests/kms_rotation_crc.c | 214 ++++++++++-----------------------------
 1 file changed, 56 insertions(+), 158 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

