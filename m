Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF73606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ehmU4p26
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7185210EEDA;
	Fri, 11 Dec 2026 19:32:34 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D627110EE94
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:24:11 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9495dd0f07eso290252485a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017051; x=1797621851;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yEKMCFqFF9Xq3GwuFfpu4rSCzzLY8X2jgfYNF+rXJuw=;
 b=ehmU4p26RXIhC2R/xsTfCiShi4pDoubPXheyrNL765GX+c10X7BrmeWrQEfwCfLKZW
 19odr667PoHd59blT8gMxES1NjDAGdrOd54xgxbeOeCpCPjfXvmjAs+7wbafcB0d98MF
 bNwUmPSCP/pOjMtbxceuddE2+nlwlQ0TyF4PiNIcJrg22xe/QQn9GR2ahREQ/1cccFp/
 agLCTJf13f/QRiGLm149E4DhwBP2qsUb6dKAguklcZYNWxBEDTumzIPtZY0K1ixrvaJs
 V+Ns24j8PWLl6dU0HUeBG9TIgI/rFv5E5khAqvnSJVZQNA679OsHt9tb+Oz20EYkWhdF
 GhrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017051; x=1797621851;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yEKMCFqFF9Xq3GwuFfpu4rSCzzLY8X2jgfYNF+rXJuw=;
 b=R+cyUMIrQCWUKXq+7ZFxkeSPlvKtphzmjGBK5+itGc0Ku3ip3+se8il7DBGsbYlacg
 VLmikcbc1xVw2R5sxOJiaFrdpShKZNslb6jfMG2Xpgfo1y/HLo0qRA5mfTtgJfjH0O22
 1JGN4EtebkG/bxs7blycbEVUQGjO8WmOOl5cdT/8kGPUi90QPXkoVOn+dyhTD/SNsJUh
 0kIH0i9xdScuj2XjTaCNJbawUy8VSe6in5sd/fpDU4UaYzkp3ViSFe+dD3NX06kjvh3a
 mSPNjd2wujBy2sCFE0933g4Ru5gs9+Ug3GrrIgrOSAGlwGCzMmsOrlJ3YD3PpehDOB3A
 smNA==
X-Gm-Message-State: APuU4Z9+BdeORESGtg8rXsMfadBaBciTQdtJ6kBZJdKk0S1i/+jXo32N
 Rvhwpi6iUCDEIDM84ZTX7WLgqpXX1njzG/ty+Uo2ODbPTRjrw1ea9rQXO4eyqYvbjrxecSQuovK
 ajnvJIOkn6TZzMKveMiNOXrq4FNsGQYGtQHi+jO8FQO4eIjSNQF2+gxccIzpyZPtGxuGImuDMN2
 Rw6bmxXZKvfxa9mHR4Lay+xIpzxNE2djSJSodGdGc5i11+2V4s3jyRNIu1
X-Received: from qkbbk30.prod.google.com
 ([2002:a05:620a:1a1e:b0:949:37d3:df85])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:28c7:b0:94a:57df:83bb with SMTP id
 af79cd13be357-94ae6b3967bmr545201685a.12.1797017050220; 
 Fri, 11 Dec 2026 11:24:10 -0800 (PST)
Date: Fri, 11 Dec 2026 14:24:05 -0500
In-Reply-To: <20261211192406.4039797-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211192406.4039797-1-gildekel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211192406.4039797-2-gildekel@google.com>
Subject: [PATCH i-g-t v2 1/2] lib/igt_kms: add wildcards to --connector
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

Since commit b9d117a86a59 ("lib/igt_kms: add --connector option to
filter outputs by name"), --connector and IGT_CONNECTOR match output
names with a single strstr():
https://lore.kernel.org/igt-dev/20260603152140.3501317-1-juhapekka.heikkila@gmail.com/

Because of substring matching, "DP" and "DP-1" also match "eDP-1"
(and "DP-10"), and there is no way to select multiple connectors or
exclude one.

Move igt_output_matches_connector_filter() out of line into
lib/igt_kms.c and evaluate strstr() || uwildmat() using the RFC 3977
matcher already used by --run-subtest and --dynamic-subtest. Because
DRM connector names never contain wildcard, comma, or negation
characters, keeping strstr() preserves existing plain-string filters
("HDMI", "DP", empty string) while enabling expressions such as "DP-*",
"DP-1,HDMI-A-1", "DP-[1]", and "*,!eDP-*". Behavior is unchanged when
the filter is unset. When a filter is set and matches no outputs,
igt_display_require() logs an informational message and
igt_display_require_output() includes the active filter in its skip
message.

Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Mark Yacoub <markyacoub@google.com>
Assisted-by: Gemini, Claude
Signed-off-by: Gil Dekel <gildekel@google.com>
Reviewed-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_core.c | 11 ++++++++++-
 lib/igt_core.h |  7 ++++---
 lib/igt_kms.c  | 47 +++++++++++++++++++++++++++++++++++++++++++++++
 lib/igt_kms.h  | 21 +--------------------
 4 files changed, 62 insertions(+), 24 deletions(-)

diff --git a/lib/igt_core.c b/lib/igt_core.c
index 7fbd7a6fb..2440a0bbd 100644
--- a/lib/igt_core.c
+++ b/lib/igt_core.c
@@ -251,6 +251,15 @@
  * - '*,!basic*' match any subtest not starting basic
  * - 'basic*,!basic-render*' match any subtest starting basic but not starting basic-render
  *
+ * The same wildcard expressions can be passed to --connector (or the
+ * IGT_CONNECTOR environment variable) to filter KMS outputs by connector name,
+ * for example 'DP-*', 'DP-1,HDMI-A-1', or '*,!eDP-*'. Plain strings without
+ * wildcard characters continue to match as substrings (for example, 'HDMI'
+ * matches all HDMI connectors); to match a single connector name exactly
+ * without matching superstrings (such as 'DP-1' without 'eDP-1' or 'DP-10'),
+ * use a wildcard expression such as 'DP-[1]' or 'DP-1,'. Connector names
+ * should use their exact kernel case (for example, 'eDP-1', 'HDMI-A-1').
+ *
  * It is possible to run a shell script at certain points of test execution with
  * "--hook". See the usage description with "--help-hook" for details.
  *
@@ -1002,7 +1011,7 @@ static void print_usage(const char *help_str, bool output_on_stderr)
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
index d554d42e9..dcc7a516a 100644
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
@@ -3328,6 +3356,21 @@ out:
 		igt_enable_connectors(drm_fd);
 
 		igt_handle_spurious_hpd(display);
+
+		if (igt_connector_filter) {
+			igt_output_t *output;
+			bool matched = false;
+
+			for_each_output(display, output) {
+				if (igt_output_matches_connector_filter(output)) {
+					matched = true;
+					break;
+				}
+			}
+			if (!matched)
+				igt_info("Connector filter '%s' matched no outputs\n",
+					 igt_connector_filter);
+		}
 	}
 	else {
 		igt_skip("No KMS driver or no outputs, pipes: %d, outputs: %d\n",
@@ -3361,6 +3404,10 @@ void igt_display_require_output(igt_display_t *display)
 	for_each_crtc_with_valid_output(display, crtc, output)
 		return;
 
+	if (igt_connector_filter)
+		igt_skip("No valid crtc/connector combinations found (connector filter: '%s').\n",
+			 igt_connector_filter);
+
 	igt_skip("No valid crtc/connector combinations found.\n");
 }
 
diff --git a/lib/igt_kms.h b/lib/igt_kms.h
index 4e4005665..540a2a379 100644
--- a/lib/igt_kms.h
+++ b/lib/igt_kms.h
@@ -687,26 +687,7 @@ static inline bool igt_output_is_connected(igt_output_t *output)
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

