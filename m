Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F184606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nEfK2Yne
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE54310EEDA;
	Fri, 11 Dec 2026 19:34:33 +0000 (UTC)
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 819C510E6F0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:24:10 +0000 (UTC)
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4ba078abd78so9388435e9.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017049; x=1797621849;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1BmPOod6qAvK1pKx+VypHblMELdn3cmBWZu6avsn/A4=;
 b=nEfK2YneoHWsSoQHcmCfihJgoEnKn+1AHx9gr6/9RxxDuJEFQji8+ZUz/628r4q2XK
 KuPyUEzXdnQR5cFNGu64OFpqsASO/yWEDe2G7ns0z5sc7eIydrH9mwI38+uVIC9GlONn
 ni5sLO9XGQyjVeZLgZ10CgFpObruuRdrz+zy5QkkS7wLhqBPjPmvxW2Td+ke8JBkuKDC
 oz17FglNAkLaKzWsla/+f/FfO/0TVGShjAzYK18yvvy/5YOvx1fs/nc5eihCvznfUtT/
 68v8Lwi51UIwUubIVaM0mIp30QtrCUDn4rw0AmEMHrkbfg9P+vLpwxfQuAk5ayjAuPI8
 XDyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017049; x=1797621849;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1BmPOod6qAvK1pKx+VypHblMELdn3cmBWZu6avsn/A4=;
 b=OEO0L8fy+nfZekYQzs2rCsX0k329kYLkeHg5wkkLjL/03YRTVEHz50wybrOJjKIW2s
 oxqNBewy1Fl9UTFTkINs7dR4X0EO3Eu5AX1qc08U9mg/cGxpwN0r+MQ9GIRIpErwAV+0
 rcDP0TH+C8fuVyXWOMF3MKSDBS8MBEbo+8PgXSbZBOY50+61teJd4UNyn0vtbR//J6bU
 V5wOJoF8e5PD1nK5YVV5j4LVvuskWYgbKXEI1dBYn5r6CjkU+s/dTKVDvOFMn2pboOld
 t0f/+fplZcHoaFYPxppihL+yQ6u1LO/1C9HnFp/gFy2zh8vOx4QSjwEdJf3/XMtw2wkc
 hc+A==
X-Gm-Message-State: APuU4Z+FCYvEeBB6DivM6/rp62MgVzerikkMZ4qGYKoXjaL1S0bdz4ah
 iXeca72Ivd05pwH/mR76stUKsv3N8nK82fRREObw90IJhjoVZbGrE1PTd/3QENGqYe2j35cgmsp
 S0KcwxweQTtN4NdZc4QnKFBEihZc484RhK3pB5+221sCHysAy66WnUaqwo1BvcwcwR/GeBFs2ol
 4B7Krx4gWnU8CVq03gH8A72grQRoWTtlapr9nTfqSitfqyr8A+jRuJv09u
X-Received: from wmdd26.prod.google.com ([2002:a05:600c:a21a:b0:4bc:1aef:79fb])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6d05:b0:4bb:8711:fcb9 with SMTP id
 5b1f17b1804b1-4bc27b5187bmr50941445e9.33.1797017048841; 
 Fri, 11 Dec 2026 11:24:08 -0800 (PST)
Date: Fri, 11 Dec 2026 14:24:04 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211192406.4039797-1-gildekel@google.com>
Subject: [PATCH i-g-t v2 0/2] lib/igt_kms: add wildcards to --connector
From: Gil Dekel <gildekel@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>,
 Karthik B S <karthik.b.s@intel.com>, Jani Nikula <jani.nikula@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Mark Yacoub <markyacoub@google.com>, Gil Dekel <gildekel@google.com>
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

Commit b9d117a86a59 ("lib/igt_kms: add --connector option to filter
outputs by name") [1] added --connector and IGT_CONNECTOR using a
single strstr() match. Because of substring matching, "DP" and "DP-1"
also match "eDP-1" (and "DP-10"), and there is no way to select
multiple connectors or exclude one.

This 2-patch series reuses IGT's existing in-tree RFC 3977 uwildmat()
matcher (the same syntax used by --run-subtest and --dynamic-subtest)
without adding any new exported symbols:

  1. Move igt_output_matches_connector_filter() out of line into
     lib/igt_kms.c and evaluate strstr() || uwildmat() so plain
     strings keep matching as substrings while wildcard, list, and
     negation patterns ("DP-*", "DP-1,HDMI-A-1", "*,!eDP-*") match
     full connector names. Also log an informational note when a filter
     matches no outputs.
  2. Add host unit tests in lib/tests/igt_connector_filter.c wired into
     meson test.

Changes since v1 [2]:
  - Keep lib/igt_kms.h's include block intact so standalone callers of
    for_each_crtc_with_valid_output() / for_each_plane_on_crtc() still
    get igt_can_fail() from igt_core.h.
  - Add a brief note in lib/igt_core.c advising exact kernel case for
    connector names.
  - Log igt_info() in igt_display_require() when an active filter
    matches no outputs, and include the filter in
    igt_display_require_output()'s skip message.
  - Carry Reviewed-by: Mark Yacoub on both patches.

One open question for Juha-Pekka: keeping strstr() preserves existing
plain-string filters ("HDMI", "DP", empty string), at the cost of bare
"DP-1" still matching "eDP-1" and "DP-10" (exact single-connector
selection uses "DP-[1]" or "DP-1,"). If you prefer pure uwildmat()
(making bare strings exact and requiring "HDMI*" for prefixes, with an
empty-string guard), I am happy to switch to that in v3.

[1] https://lore.kernel.org/igt-dev/20260603152140.3501317-1-juhapekka.heikkila@gmail.com/
[2] https://lore.kernel.org/igt-dev/20261210024442.412555-1-gildekel@google.com/

Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Mark Yacoub <markyacoub@google.com>
Assisted-by: Gemini, Claude

Gil Dekel (2):
  lib/igt_kms: add wildcards to --connector
  lib/tests: add connector filter unit tests

 lib/igt_core.c                   |  11 ++-
 lib/igt_core.h                   |   7 +-
 lib/igt_kms.c                    |  47 ++++++++++
 lib/igt_kms.h                    |  21 +----
 lib/tests/igt_connector_filter.c | 146 +++++++++++++++++++++++++++++++
 lib/tests/meson.build            |   1 +
 6 files changed, 209 insertions(+), 24 deletions(-)
 create mode 100644 lib/tests/igt_connector_filter.c

-- 
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display

