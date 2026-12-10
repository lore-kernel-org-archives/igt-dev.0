Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16526606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 02:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JoOzwo0J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1A9610E54F;
	Thu, 10 Dec 2026 02:46:47 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FDE110E54F
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 02:44:50 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923c287b30eso31631176d6.1
 for <igt-dev@lists.freedesktop.org>; Wed, 09 Dec 2026 18:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796870689; x=1797475489;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7WZioZ5t/pWnBr5IaI55felOntS3y4CYco+anS2gF5I=;
 b=JoOzwo0Jfw5OuPg7kjrZka8UHhchzG3jN0j5dYidcnHAHktBtDIajEmL0SJlPllCm3
 kVirxHtxJt/NTlL1Y5k8CPIugiz46BrdEiGiwsINHF9lZN/W3xyNZoxIo5QJ4xBMKzBv
 Uu0OrCN9rPzjecqFExxhdr1Cjh/Cx8wJ49CYrfnqMogX4lppaJF/LN5frwjlmPTNmHf2
 FcaSsEVtFcs+2ZgpMSkgk9/VDtYF/QAduAa4csMPBvOXERUCD4PkWczmdDzt1F5JBeuu
 efmZ3ZKn9gMIrZs9muZAT6ESrgS/FEJcheY0vOlJscIYLbH6Hao6YC1x0nuqi+gJfsMK
 LIIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796870689; x=1797475489;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7WZioZ5t/pWnBr5IaI55felOntS3y4CYco+anS2gF5I=;
 b=jxP9xTZJh974OWYICvGta8kX+vb10fF6z9aYtzrgUNPrXIV0cg66MXHK0qJuTR0NWN
 LsUsFGpTuj1uEUh9quXhUZv/X+FwnvJoHa1TNkRXERFikdzOx2D9FXmPoTWyRv8yoSP+
 oSlh1KKpB1SqeL67k/5mxVWRe0BulJXYf4aAf06HAo9NZFXPEC5z00oaiF1v3KZvAxTu
 QkeaO29qIPv/Tm5Sp52fKBuHRaGQgYiRARv6S9bNREPw8+9gJojDPPtrMXsgMBULqHOc
 3rgr7GeJVUWgSYYohVmukG1Cc+sOiZk7JCGVK+vbjuc6kmXzVHvvwpKLWlDiIadLcFe+
 AS5g==
X-Gm-Message-State: APuU4Z9ykU6splTl/6GYniy+sVZILw/HFOBmY9BUhaiWDqvbmrnUKC0P
 ATghBaE1Nq7jnua7oBrxBrK7fSVYu5nFa4mdaaICYspErC9P9D67/+yriskurx5IvCgj5tra4Eg
 6tTmTevB10ogmmm99HM/pLBdhvXF3SGXh+naIp8nnw9n47kJ22ywc863n0tWFCHqA6Lq+swzxA4
 P3ODfUl4NOqkfpkgThkzTOwSno/s9lO0Ez/jWeTb7MepAKnhrFBOCpsx9v
X-Received: from qknyf11.prod.google.com
 ([2002:a05:620a:3bcb:b0:93e:50ce:7aa9])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1333:b0:94a:d096:ffa2 with SMTP id
 af79cd13be357-94ad097012emr431996185a.64.1796870688932; 
 Wed, 09 Dec 2026 18:44:48 -0800 (PST)
Date: Wed,  9 Dec 2026 21:44:41 -0500
In-Reply-To: <20261210024442.412555-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210024442.412555-1-gildekel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210024442.412555-2-gildekel@google.com>
Subject: [PATCH i-g-t 1/2] lib/igt_kms: add wildcards to --connector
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit b9d117a86a59 ("lib/igt_kms: add --connector option to
filter outputs by name"), --connector and IGT_CONNECTOR match output
names with a single strstr():
https://lore.kernel.org/igt-dev/20260603152140.3501317-1-juhapekka.heikkila@gmail.com/

Because of substring matching, "DP" and "DP-1" also match "eDP-1"
(and "DP-10"), and there is no way to select multiple connectors or
exclude one.

Move igt_output_matches_connector_filter() out of line into
lib/igt_kms.c (dropping the unused string.h and igt_core.h includes
from lib/igt_kms.h) and evaluate strstr() || uwildmat() using the
RFC 3977 matcher already used by --run-subtest and --dynamic-subtest.
Because DRM connector names never contain wildcard, comma, or negation
characters, keeping strstr() preserves existing plain-string filters
("HDMI", "DP", empty string) while enabling expressions such as
"DP-*", "DP-1,HDMI-A-1", "DP-[1]", and "*,!eDP-*". Behavior is
unchanged when the filter is unset.

Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Mark Yacoub <markyacoub@google.com>
Assisted-by: Gemini, Claude
Signed-off-by: Gil Dekel <gildekel@google.com>
---
 lib/igt_core.c | 10 +++++++++-
 lib/igt_core.h |  7 ++++---
 lib/igt_kms.c  | 28 ++++++++++++++++++++++++++++
 lib/igt_kms.h  | 23 +----------------------
 4 files changed, 42 insertions(+), 26 deletions(-)

diff --git a/lib/igt_core.c b/lib/igt_core.c
index 7fbd7a6fb..d8d48c666 100644
--- a/lib/igt_core.c
+++ b/lib/igt_core.c
@@ -251,6 +251,14 @@
  * - '*,!basic*' match any subtest not starting basic
  * - 'basic*,!basic-render*' match any subtest starting basic but not starting basic-render
  *
+ * The same wildcard expressions can be passed to --connector (or the
+ * IGT_CONNECTOR environment variable) to filter KMS outputs by connector name,
+ * for example 'DP-*', 'DP-1,HDMI-A-1', or '*,!eDP-*'. Plain strings without
+ * wildcard characters continue to match as substrings (for example, 'HDMI'
+ * matches all HDMI connectors); to match a single connector name exactly
+ * without matching superstrings (such as 'DP-1' without 'eDP-1' or 'DP-10'),
+ * use a wildcard expression such as 'DP-[1]' or 'DP-1,'.
+ *
  * It is possible to run a shell script at certain points of test execution with
  * "--hook". See the usage description with "--help-hook" for details.
  *
@@ -1002,7 +1010,7 @@ static void print_usage(const char *help_str, bool output_on_stderr)
 		   "  --help-description\n"
 		   "  --describe\n"
 		   "  --device filters\n"
-		   "  --connector <name>\n"
+		   "  --connector <pattern>\n"
 		   "  --version\n"
 		   "  --help|-h\n");
 	if (help_str)
diff --git a/lib/igt_core.h b/lib/igt_core.h
index c2565729b..d89a5ad8e 100644
--- a/lib/igt_core.h
+++ b/lib/igt_core.h
@@ -1370,9 +1370,10 @@ extern enum igt_log_level igt_log_level;
  * Global connector name filter, set via the '--connector' command line option
  * or the 'IGT_CONNECTOR' environment variable. When non-NULL, KMS output
  * iteration macros (e.g. for_each_connected_output(),
- * for_each_valid_output_on_crtc()) only enumerate outputs whose name contains
- * this string (matched with strstr()). NULL means no filtering
- * (all outputs are enumerated).
+ * for_each_valid_output_on_crtc()) only enumerate outputs matching the filter.
+ * Supports substring matching (e.g. "HDMI") and RFC 3977 wildcard expressions
+ * (e.g. "DP-*", "DP-1,HDMI-A-1", "*,!eDP-*"). NULL means no filtering (all
+ * outputs are enumerated).
  */
 extern char *igt_connector_filter;
 
diff --git a/lib/igt_kms.c b/lib/igt_kms.c
index d554d42e9..3a21ea757 100644
--- a/lib/igt_kms.c
+++ b/lib/igt_kms.c
@@ -51,6 +51,7 @@
 
 #include "linux_scaffold.h"
 #include <i915_drm.h>
+#include <uwildmat/uwildmat.h>
 
 #include "drmtest.h"
 #include "igt_core.h"
@@ -2617,6 +2618,33 @@ void igt_output_refresh(igt_output_t *output)
 	    igt_crtc_name(output->pending_crtc));
 }
 
+/**
+ * igt_output_matches_connector_filter:
+ * @output: #igt_output_t to check.
+ *
+ * Checks whether @output passes the global connector filter set via
+ * '--connector' or 'IGT_CONNECTOR'. Plain strings match as substrings (e.g.
+ * "HDMI" matches all HDMI connectors), while RFC 3977 wildcard expressions
+ * (e.g. "DP-*", "DP-1,HDMI-A-1", "*,!eDP-*") match the full connector name
+ * via uwildmat().
+ *
+ * Returns: True if no filter is set or @output's name matches the filter,
+ * otherwise False.
+ */
+bool igt_output_matches_connector_filter(igt_output_t *output)
+{
+	const char *filter = igt_connector_filter;
+
+	if (!filter)
+		return true;
+
+	if (!output->name)
+		return false;
+
+	/* Keep plain strings matching as substrings for backwards compatibility. */
+	return strstr(output->name, filter) || uwildmat(output->name, filter);
+}
+
 static int
 igt_plane_set_property(igt_plane_t *plane, uint32_t prop_id, uint64_t value)
 {
diff --git a/lib/igt_kms.h b/lib/igt_kms.h
index 4e4005665..f2854b3b1 100644
--- a/lib/igt_kms.h
+++ b/lib/igt_kms.h
@@ -32,13 +32,11 @@
 #include <stdbool.h>
 #include <stdint.h>
 #include <stddef.h>
-#include <string.h>
 #include <assert.h>
 #include <limits.h>
 
 #include <xf86drmMode.h>
 
-#include "igt_core.h"
 #include "igt_fb.h"
 #include "ioctl_wrappers.h"
 
@@ -687,26 +685,7 @@ static inline bool igt_output_is_connected(igt_output_t *output)
 	return false;
 }
 
-/**
- * igt_output_matches_connector_filter:
- * @output: #igt_output_t to check.
- *
- * Checks whether the given @output passes the global connector filter set via
- * the '--connector' command line option (or the 'IGT_CONNECTOR' environment
- * variable). The match is done with strstr(), so e.g. "HDMI" matches all HDMI
- * connectors.
- *
- * Returns: True if no filter is set or the @output's name contains the filter
- * string, otherwise False.
- */
-static inline bool igt_output_matches_connector_filter(igt_output_t *output)
-{
-	if (!igt_connector_filter)
-		return true;
-
-	return output->name &&
-	       strstr(output->name, igt_connector_filter);
-}
+bool igt_output_matches_connector_filter(igt_output_t *output);
 
 /**
  * igt_crtc_connector_valid:
-- 
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display

