Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797B5606A684
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 02:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PFC6Hw3w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3191010E198;
	Thu, 10 Dec 2026 02:47:46 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CB4710E422
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 02:44:53 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921e1950a0dso31514536d6.2
 for <igt-dev@lists.freedesktop.org>; Wed, 09 Dec 2026 18:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796870692; x=1797475492;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9nti7YDQqvngE0V1sL/7O2jmWRMF7N4HYfP5JNw0qFc=;
 b=PFC6Hw3wB1Wf7sEm5Juf4EPZpUv+7wAwxjFJAMUeJ4YHCPId8m3zhTHmJR9fcMTVWj
 fi6pGlziMURkG1sW+lX79JSmdftPBSmbN4MmwUEz1jt+ESur8hiWHqKTFpUNMmfrP5k5
 7IqsJ83Nup0jl26PA6yB1RdEwC5jXYZ3qtjEkyAzEgvnaf8Kvy8r41ONd7bkuoWXpLcR
 LhRB5CvDRwzwiaPYkqZYAhsjc5wpjpzCaZ1vHJUr3jj1dhtyv7u2eVsYWKknYSxekY8M
 fk+13RoGrG/XdIKDV0LmL7L8tCx4zdyKX7CC+dL8riuelzvH2LFN6HiBsaCXdZMwUDmr
 HOFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796870692; x=1797475492;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9nti7YDQqvngE0V1sL/7O2jmWRMF7N4HYfP5JNw0qFc=;
 b=WXxCQtMvpgP3yE/azMiZkqKoOe5hv4nyoPVuI+PQv4TJGoZPBJRqaAdWc/lnzY9Lu5
 t+RxOSELqkBD8T002S3ppSePkLkdH1jlMBgm9v4tRaja4qnuJjGZ4VVkrsnIOhmTC33V
 I4stGp/Kvn8TRRDgrCObvFz+lQXpEMrLx/pPqe1Ko4U4EYa9uGd4vcRfg9QIBP9gZGQ/
 TfB1UACaZ9z2HZjLpJpJjt/QKsrgQWE0JGmZeKDVlajp0wzZwC1aeSH8AlAzlG4S0aAl
 57tznMY1c2ppE7yyqgFXSCGpfYWERZ2mWJOPoIbA+Yk3ilbevoRxUP/1siO5cRVPTOE6
 EzRA==
X-Gm-Message-State: APuU4Z/RbIB7XFCG3JfX7W8FJ+DI6HObzAWI9bz4XtJGneraHSCNH1gV
 SJ1etgJceoioHxFQuvUP1KED9hjnbi4ugvJvCPSDVSo5ZvNsmfd3NHS2vxfonVBqTvJFs1aLTRs
 8Jm/7MKTL7eRsJ5KNn9U5jVNTHTnUFnFuiEYnBIFdLYC80RY5c1Yd9NZkefaXo0t7Pj7XJtl4jH
 2L89VqlzrFODdeLz/gCHRd0JThjUFPdJc2MVLhjh2MSQWcWgayAF8eQbli
X-Received: from qknuw16.prod.google.com
 ([2002:a05:620a:4d90:b0:94a:2270:10c4])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2414:20b0:94a:d385:b5af with SMTP id
 af79cd13be357-94ad385b7e2mr148526985a.56.1796870692360; 
 Wed, 09 Dec 2026 18:44:52 -0800 (PST)
Date: Wed,  9 Dec 2026 21:44:42 -0500
In-Reply-To: <20261210024442.412555-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210024442.412555-1-gildekel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210024442.412555-3-gildekel@google.com>
Subject: [PATCH i-g-t 2/2] lib/tests: add connector filter unit tests
From: Gil Dekel <gildekel@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Gil Dekel <gildekel@google.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Karthik B S <karthik.b.s@intel.com>, Jani Nikula <jani.nikula@intel.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Mark Yacoub <markyacoub@google.com>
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

