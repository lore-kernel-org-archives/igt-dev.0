Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F230C606A682
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WloIpmcW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D4BB10EEDA;
	Fri, 11 Dec 2026 19:35:35 +0000 (UTC)
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F64110EEBF
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:24:14 +0000 (UTC)
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc0a182ed9so10594375e9.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017053; x=1797621853;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ieTTVlJP3uMpoglHo2deEBGo1ZQi1VQhZTN0/r5Utxk=;
 b=WloIpmcWl4NnrrhhTaq1wmgdL5ISPfuWNgfarplbeJKlcixjySEcsQh/p2vUZLEaaM
 aFY5d9vdxcuJl4cV4V075gCvQxAvK8RHI7GZyWNnTbi64nu3ufxb2eIu7+Jkog+oE9ML
 wj/yVEseis8rqGPe3H8HXQmz9SzwAcD0LfnJ1oON5qTHElJ1NAVNLdN9u91S8fXDL0zZ
 EngOeV3BN5VuPVuB4edbt7Bj8GFc3Chq61VloUCvTRf0czCW+lSQk4XapZ06LTxpkPeH
 mwCDtY5yaPGSTVjhrY5fLIcqC1vrtON31ZKTt/SEpH00gDUcer6X7xtpY0WQTTuy9LYH
 lrEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017053; x=1797621853;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ieTTVlJP3uMpoglHo2deEBGo1ZQi1VQhZTN0/r5Utxk=;
 b=CpKtD1AxIk0Y6pxUzCUPv7cq0XiCrTgvmfpmoyhNWGCtRuJEqTAt3uSsvbTjrFVkGn
 qUNITiwMqRmjeOQ+eLVQ0gdinRLHGtQ/uxMTJX13ooqszhrM6iNlaKpDLoGfjN/+ZYzd
 ln8KjMKHbMSiOGSwJTl2vAJN0p+1dNEf4GizVTZs64QK4aGPuqdpP0AfkfPK5t+Z3ri5
 1OXl+BicErk3gymzS4/KPnJywv7aoYsTrAECY4RLErTq0R5+7iilp3IbTjaFT9NkiZI3
 ZGrqE6YLQkoeGtOsn75cG878C4k48r92sLYgW3xJxPLD4/4cV6yc+wAU4Iqi9BSu+zlT
 bRrg==
X-Gm-Message-State: APuU4Z8yT+FdLcJgUxoefLZXeEzVA2bAXiYDVx+kMe8hz4pArtidq9+S
 mVHs4EIZ3H84QPSYmEMo5eS0G5Gu4j60h28oaxOYD+WyBoIS0NapdlNd8wvNZx5LlAVNDoUuS3e
 3Zo+5z9jO5jhcu03BNzdccXta/Jq8qdq8pOU5vn0T99P1LadFv91xzSGaVJVOMYRTslwP38d0BB
 eO3wrZ2gBVolHff67pe5HFauJ4urrig2Im+bawYd9JqiP0xIgoigQWzZ5A
X-Received: from wmsz2.prod.google.com ([2002:a05:600c:c162:b0:4bc:29a6:a929])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3486:b0:4bb:7757:fe6d with SMTP id
 5b1f17b1804b1-4bc279faa6amr75669315e9.11.1797017052795; 
 Fri, 11 Dec 2026 11:24:12 -0800 (PST)
Date: Fri, 11 Dec 2026 14:24:06 -0500
In-Reply-To: <20261211192406.4039797-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211192406.4039797-1-gildekel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211192406.4039797-3-gildekel@google.com>
Subject: [PATCH i-g-t v2 2/2] lib/tests: add connector filter unit tests
From: Gil Dekel <gildekel@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>,
 Karthik B S <karthik.b.s@intel.com>, Jani Nikula <jani.nikula@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Mark Yacoub <markyacoub@google.com>, Gil Dekel <gildekel@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

igt_output_matches_connector_filter() had no host unit tests covering
either the existing substring matching behavior or the newly added
RFC 3977 wildcard matching.

Add lib/tests/igt_connector_filter.c and wire it into meson test to
verify unset and empty filters, backwards-compatible substring matching,
wildcard prefixes and character classes, comma-separated lists,
negation and pattern ordering, malformed patterns, and NULL output
names.

Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Mark Yacoub <markyacoub@google.com>
Assisted-by: Gemini, Claude
Signed-off-by: Gil Dekel <gildekel@google.com>
Reviewed-by: Mark Yacoub <markyacoub@google.com>
---
 lib/tests/igt_connector_filter.c | 146 +++++++++++++++++++++++++++++++
 lib/tests/meson.build            |   1 +
 2 files changed, 147 insertions(+)
 create mode 100644 lib/tests/igt_connector_filter.c

diff --git a/lib/tests/igt_connector_filter.c b/lib/tests/igt_connector_fil=
ter.c
new file mode 100644
index 000000000..4cffdd6ea
--- /dev/null
+++ b/lib/tests/igt_connector_filter.c
@@ -0,0 +1,146 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright =C2=A9 2026 Google LLC
+ */
+
+#include "drmtest.h"
+#include "igt_core.h"
+#include "igt_kms.h"
+
+/**
+ * TEST: igt_connector_filter
+ * Category: Core
+ * Description: Test connector name filtering via igt_output_matches_conne=
ctor_filter()
+ *
+ * SUBTEST: unset-filter
+ * Description: Verify NULL filter matches all outputs including NULL name
+ *
+ * SUBTEST: empty-filter
+ * Description: Verify empty string filter preserves match-all behavior
+ *
+ * SUBTEST: substring-match
+ * Description: Verify plain strings preserve substring matching
+ *
+ * SUBTEST: wildcard-prefix
+ * Description: Verify wildcard prefix distinguishes DP from eDP
+ *
+ * SUBTEST: wildcard-char-class
+ * Description: Verify character-class matching distinguishes exact IDs
+ *
+ * SUBTEST: comma-list
+ * Description: Verify comma-separated lists perform exact full-name match=
ing
+ *
+ * SUBTEST: negation-exclude
+ * Description: Verify RFC 3977 negation excludes matching connectors
+ *
+ * SUBTEST: negation-order
+ * Description: Verify RFC 3977 last-match-wins and standalone negation be=
havior
+ *
+ * SUBTEST: malformed-pattern
+ * Description: Verify empty negation and unterminated classes match nothi=
ng
+ *
+ * SUBTEST: null-output-name
+ * Description: Verify NULL output name never matches an active filter
+ */
+
+static bool matches_filter(const char *filter, const char *name)
+{
+	char *saved =3D igt_connector_filter;
+	igt_output_t output =3D { .name =3D (char *)name };
+	bool matched;
+
+	igt_connector_filter =3D (char *)filter;
+	matched =3D igt_output_matches_connector_filter(&output);
+	igt_connector_filter =3D saved;
+
+	return matched;
+}
+
+int igt_main()
+{
+	igt_subtest("unset-filter") {
+		igt_assert(matches_filter(NULL, "eDP-1"));
+		igt_assert(matches_filter(NULL, "DP-1"));
+		igt_assert(matches_filter(NULL, "HDMI-A-1"));
+		igt_assert(matches_filter(NULL, NULL));
+	}
+
+	igt_subtest("empty-filter") {
+		igt_assert(matches_filter("", "eDP-1"));
+		igt_assert(matches_filter("", "DP-1"));
+		igt_assert(matches_filter("", "HDMI-A-1"));
+		igt_assert(!matches_filter("", NULL));
+	}
+
+	igt_subtest("substring-match") {
+		igt_assert(matches_filter("HDMI", "HDMI-A-1"));
+		igt_assert(matches_filter("HDMI", "HDMI-A-2"));
+		igt_assert(!matches_filter("HDMI", "DP-1"));
+
+		igt_assert(matches_filter("DP", "DP-1"));
+		igt_assert(matches_filter("DP", "eDP-1"));
+		igt_assert(!matches_filter("DP", "HDMI-A-1"));
+
+		igt_assert(matches_filter("DP-1", "DP-1"));
+		igt_assert(matches_filter("DP-1", "DP-10"));
+		igt_assert(matches_filter("DP-1", "eDP-1"));
+	}
+
+	igt_subtest("wildcard-prefix") {
+		igt_assert(matches_filter("DP-*", "DP-1"));
+		igt_assert(matches_filter("DP-*", "DP-2"));
+		igt_assert(matches_filter("DP-*", "DP-10"));
+		igt_assert(!matches_filter("DP-*", "eDP-1"));
+		igt_assert(!matches_filter("DP-*", "HDMI-A-1"));
+	}
+
+	igt_subtest("wildcard-char-class") {
+		igt_assert(matches_filter("DP-[0-9]", "DP-1"));
+		igt_assert(matches_filter("DP-[0-9]", "DP-2"));
+		igt_assert(!matches_filter("DP-[0-9]", "DP-10"));
+		igt_assert(!matches_filter("DP-[0-9]", "eDP-1"));
+
+		igt_assert(matches_filter("DP-[1]", "DP-1"));
+		igt_assert(!matches_filter("DP-[1]", "DP-10"));
+		igt_assert(!matches_filter("DP-[1]", "eDP-1"));
+	}
+
+	igt_subtest("comma-list") {
+		igt_assert(matches_filter("DP-1,HDMI-A-1", "DP-1"));
+		igt_assert(matches_filter("DP-1,HDMI-A-1", "HDMI-A-1"));
+		igt_assert(!matches_filter("DP-1,HDMI-A-1", "eDP-1"));
+		igt_assert(!matches_filter("DP-1,HDMI-A-1", "DP-10"));
+		igt_assert(!matches_filter("DP-1,HDMI-A-1", "HDMI-A-2"));
+
+		igt_assert(matches_filter("DP-1,", "DP-1"));
+		igt_assert(!matches_filter("DP-1,", "DP-10"));
+		igt_assert(!matches_filter("DP-1,", "eDP-1"));
+	}
+
+	igt_subtest("negation-exclude") {
+		igt_assert(matches_filter("*,!eDP-*", "DP-1"));
+		igt_assert(matches_filter("*,!eDP-*", "HDMI-A-1"));
+		igt_assert(!matches_filter("*,!eDP-*", "eDP-1"));
+
+		igt_assert(matches_filter("DP-*,!DP-1", "DP-2"));
+		igt_assert(matches_filter("DP-*,!DP-1", "DP-10"));
+		igt_assert(!matches_filter("DP-*,!DP-1", "DP-1"));
+		igt_assert(!matches_filter("DP-*,!DP-1", "eDP-1"));
+	}
+
+	igt_subtest("negation-order") {
+		igt_assert(matches_filter("!eDP-*,*", "eDP-1"));
+		igt_assert(!matches_filter("!eDP-*", "DP-1"));
+	}
+
+	igt_subtest("malformed-pattern") {
+		igt_assert(!matches_filter("!", "DP-1"));
+		igt_assert(!matches_filter("DP-[1", "DP-1"));
+	}
+
+	igt_subtest("null-output-name") {
+		igt_assert(!matches_filter("*", NULL));
+		igt_assert(!matches_filter("DP-*", NULL));
+		igt_assert(!matches_filter("*,!eDP-*", NULL));
+	}
+}
diff --git a/lib/tests/meson.build b/lib/tests/meson.build
index 18967e592..99a943f57 100644
--- a/lib/tests/meson.build
+++ b/lib/tests/meson.build
@@ -4,6 +4,7 @@ lib_tests =3D [
 	'igt_can_fail',
 	'igt_can_fail_simple',
 	'igt_conflicting_args',
+	'igt_connector_filter',
 	'igt_describe',
 	'igt_dynamic_subtests',
 	'igt_edid',
--=20
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display

