Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B78606A327
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 02:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kG7Gjgu/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2968F10E422;
	Thu, 10 Dec 2026 02:45:49 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8334410E422
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 02:44:45 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9495af07676so26387285a.2
 for <igt-dev@lists.freedesktop.org>; Wed, 09 Dec 2026 18:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796870684; x=1797475484;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xRqBiy/GzNEbqhotS2qUV3llkxFTkhSxA20NJWiuR1U=;
 b=kG7Gjgu/0POrElNSKnte6x/YWvSg4vQGcW5KxbVXPIuzMunA3tYGfEHj7okm9euyHw
 E7z3Hgd8dgE1kWNUJItk0XBe5DkAMgwcq+9z+yt7FLXmoFrJk3gRu41oV3alO8rq9G//
 0yI1DegMikBCF0QC6kL+QDSf+spWpV4O4gfWAnbmIZhatCUOg4owAqSzaI4IS22Auph0
 NikA6E/fWdUfFHg/jWwff/AG3QZZxYwHQfCEk7XpIIzX0whU7NgoYcQtqy31PCYs2u7I
 mspZcJFxfZbI5agpeh/a9FaeDM5n/acPvYlGMfLTbS2NeL59gpEJnYBps/dw3xjePJQ/
 Fokw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796870684; x=1797475484;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xRqBiy/GzNEbqhotS2qUV3llkxFTkhSxA20NJWiuR1U=;
 b=WbN6v2n2Q2MR7xoFSUYblE4uWHoCBRKG+uTt8eokwiKY7r+D3B1Sx71UZVzHZXSTie
 UaOXmKO/o4TzqNIyd1LVgV4OkmrcR8nTVXfNFISrh0tUcN7zSPZ0Epj580KSoeXt2FUL
 ve3hHK6ScvLkV5SL016Nryyb0D3Hbenn1aHD7fsiLdzty9fMsW3ugUy69yk1avv5F2Wq
 1ECT9QKJCMNUuIeqEfYuL2IkGNUiR21A40e4Qjgn7ZyTmlMrrsJmdX+ei01D4dIH73v4
 kPN3gxGhqOxHmBD7VlMLbqCFaQBON/3Je0CJMYEFMonPJi0yEyBDd/xh6064FPpzMY6K
 bCHg==
X-Gm-Message-State: APuU4Z9+ayc6ekyYuQI7uocBYuKkqe01/nUnOE10WXLDPTXYH547J607
 mc3HauTKuP+Ihs5Bz8jQNAZioM+BLQUqGHTqR23KNc+mJC6Jsod5mXd51vqOc/ELC0ZR7jZFSkI
 8E2XC9R28i16yzfYgZMFKtlGCqfeKAX7k65xeZqCWQ/Sx/zRmYeHp7IJ+BOE5TI4Jx2bjKbfny4
 5WuvAXcvZKPkzvZDIu3Uv93dXWspYLpQKKItK4TXVtdCzAG2hXNuC26+57
X-Received: from qkcbb2-n1.prod.google.com
 ([2002:a05:620a:6e82:10b0:945:fedd:e5df])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2956:b0:949:7069:3fab with SMTP id
 af79cd13be357-94ac2eba1a4mr842049285a.83.1796870684077; 
 Wed, 09 Dec 2026 18:44:44 -0800 (PST)
Date: Wed,  9 Dec 2026 21:44:40 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210024442.412555-1-gildekel@google.com>
Subject: [PATCH i-g-t 0/2] lib/igt_kms: add wildcards to --connector
From: Gil Dekel <gildekel@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Gil Dekel <gildekel@google.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Karthik B S <karthik.b.s@intel.com>, Jani Nikula <jani.nikula@intel.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Mark Yacoub <markyacoub@google.com>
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
     full connector names.
  2. Add host unit tests in lib/tests/igt_connector_filter.c wired into
     meson test.

One open question for Juha-Pekka: keeping strstr() preserves existing
plain-string filters ("HDMI", "DP", empty string), at the cost of bare
"DP-1" still matching "eDP-1" and "DP-10" (exact single-connector
selection uses "DP-[1]" or "DP-1,"). If you prefer pure uwildmat()
(making bare strings exact and requiring "HDMI*" for prefixes, with an
empty-string guard), I am happy to switch to that in v2.

Tested via meson test and on a multi-display system (eDP-1, DP-2,
DP-5) with filters "DP", "DP-*", "*,!eDP-*", "DP-2,eDP-1", and
"DP-*,!DP-2".

[1] https://lore.kernel.org/igt-dev/20260603152140.3501317-1-juhapekka.heikkila@gmail.com/

Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Mark Yacoub <markyacoub@google.com>
Assisted-by: Gemini, Claude

Gil Dekel (2):
  lib/igt_kms: add wildcards to --connector
  lib/tests: add connector filter unit tests

 lib/igt_core.c                   |  10 ++-
 lib/igt_core.h                   |   7 +-
 lib/igt_kms.c                    |  28 ++++++
 lib/igt_kms.h                    |  23 +----
 lib/tests/igt_connector_filter.c | 146 +++++++++++++++++++++++++++++++
 lib/tests/meson.build            |   1 +
 6 files changed, 189 insertions(+), 26 deletions(-)
 create mode 100644 lib/tests/igt_connector_filter.c

-- 
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display
