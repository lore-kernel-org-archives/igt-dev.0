Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03436606A339
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 17:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nitQ0qvR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A959710E371;
	Fri, 18 Dec 2026 17:35:35 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C8B210E728
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 17:34:25 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94b075c37d7so520680485a.2
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 09:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797615264; x=1798220064;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XexQEcNacJkkxVtBMa1+usWiUCycGgqWoGJbyloxvFs=;
 b=nitQ0qvRy8imRwfyWb84vTayCvQObKJggqtz+5l6UW8z7f5gKako3QPCzRh7vdLcBz
 9fruS0Rn2eC8AzcND8az1538/N9aY+Pth/98gMp6VNNJH2FRZmewKWe85/88E8rM7JA5
 AuZNm+UvU61zw86ubxRlfI+fb4EIGC4DHZrnHyx5rBUQhd9TQ7VshZzFjk2g0YJsXkQJ
 Z9rLpJH6bZ0l3k6zvERBf96f56bd9dHJZIuvkb0iMmDBLAtkhQ6M99ewRbggUfUZZhnK
 7yiU9+rzjxWsSOqIcaq3Vymd84KGNoxvaMl46SL1PpYSI8S771pv7Pd24Xi9r7EXXPMV
 9tyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797615264; x=1798220064;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XexQEcNacJkkxVtBMa1+usWiUCycGgqWoGJbyloxvFs=;
 b=Z5gdzDIk3nZnkEPT968drKbrXiSLBJYPdzRqDveYhUIVYEcKLWQAkwz4mCfzodnfkp
 Fxw320QeBYX/E84G48o318SMPtlP3xgtqCHP+w1j5PgtQ4c52wtNMasyUTw+zdliaTbZ
 80VCKyDtBQaZ+GUCyhcK0dS9WMjzv51CXv1WZrl8IY2bCRshyRETcpavd3TS5oJvGYOw
 yofskPKbAyPSuYlJ6PkyeQ804cFm+jNy7agcNEtR2ul9ClAUPimDp3SN3G+mD+VyxID2
 a4kYjjQapLBd2fhnsyph+nLJhoAfWfzrK9YKeQeKjYK+1/MgdWx/i8croWJz2zDAuUDW
 sXbA==
X-Gm-Message-State: AB4q+uE/+54AOWjaBfcxjPxBj/lnN/UVeitk0BmjchxPehc8glt5ERWy
 9KtiaUpdh74RnB4d9uYx6GScf962mbyftoU2+9io5g+MAAWXCS6cSicFWlQqX/jp9baGJAEAEHx
 UEWAWJqGT6ArC1rTN2EOgKn+6vJ3uuSAjxhA83PiVdKOfn1s0c+9u8ck7Xhkgucv+vCYm5+D80c
 8tmGF6EdaqWYWd2hjudaMDiL7YkEXwNUICe7Y9BkxAwcxT40w9BftkoIA+vWyr+LhwUTw=
X-Received: from qkhb13.prod.google.com ([2002:a05:620a:4ed:b0:94c:7d17:540f])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4448:b0:94c:998a:1214 with SMTP id
 af79cd13be357-94f13364708mr1106002885a.75.1797615264113; 
 Fri, 18 Dec 2026 09:34:24 -0800 (PST)
Date: Fri, 18 Dec 2026 12:34:17 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218173418.2631468-1-markyacoub@google.com>
Subject: [PATCH i-g-t] lib/igt_core: Default and validate display detect
 timeout
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, louis.chauvet@bootlin.com, 
 Mark Yacoub <markyacoub@google.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 "=?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?=" <zbigniew.kempczynski@intel.com>, 
 "=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?=" <ville.syrjala@linux.intel.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

common_init_config() initializes timeout to 0.0 and only sets it to
DEFAULT_DETECT_TIMEOUT when reading DisplayDetectTimeout from .igtrc
returns an error. When no .igtrc file exists, igt_key_file is NULL,
g_key_file_get_double() is skipped, and error stays NULL. As a result,
igt_default_display_detect_timeout() returns 0.0 instead of
DEFAULT_DETECT_TIMEOUT (3.0 seconds), causing callers that wait for
connector detection to skip the delay.

Initialize both default_display_detect_timeout and the local timeout in
common_init_config() to DEFAULT_DETECT_TIMEOUT (dropping the
unnecessary static qualifier), and fall back to DEFAULT_DETECT_TIMEOUT
if DisplayDetectTimeout is negative or non-finite. Add a unit test in
lib/tests/ covering pre-init, missing, empty, custom, and invalid
.igtrc configs.

Fixes: 82afb7ecc120 ("lib/igt_kms: Add a detect timeout value")
Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Zbigniew Kempczy=C5=84ski <zbigniew.kempczynski@intel.com>
Cc: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_core.c                 |  7 +--
 lib/tests/igt_detect_timeout.c | 89 ++++++++++++++++++++++++++++++++++
 lib/tests/meson.build          |  1 +
 3 files changed, 94 insertions(+), 3 deletions(-)
 create mode 100644 lib/tests/igt_detect_timeout.c

diff --git a/lib/igt_core.c b/lib/igt_core.c
index 7fbd7a6fb..00aeb88d1 100644
--- a/lib/igt_core.c
+++ b/lib/igt_core.c
@@ -55,6 +55,7 @@
 #include <ctype.h>
 #include <limits.h>
 #include <locale.h>
+#include <math.h>
 #include <uwildmat/uwildmat.h>
 #ifndef ANDROID
 #include <glib.h>
@@ -391,7 +392,7 @@ static int _igt_dynamic_tests_executed =3D -1;
 /**
  * default_display_detect_timeout: Timeout for display detection, in secon=
ds
  */
-static double default_display_detect_timeout;
+static double default_display_detect_timeout =3D DEFAULT_DETECT_TIMEOUT;
=20
 static void igt_set_default_display_detect_timeout(double timeout)
 {
@@ -1026,7 +1027,7 @@ static void common_init_config(void)
 {
 	GError *error =3D NULL;
 	int ret =3D 0;
-	static double timeout =3D 0.0;
+	double timeout =3D DEFAULT_DETECT_TIMEOUT;
=20
 	igt_key_file =3D igt_load_igtrc();
=20
@@ -1050,7 +1051,7 @@ static void common_init_config(void)
 	if (igt_key_file)
 		timeout =3D g_key_file_get_double(igt_key_file, "DUT", "DisplayDetectTim=
eout",
 						&error);
-	if (error) {
+	if (error || !isfinite(timeout) || timeout < 0.0) {
 		igt_debug("Failed to read DisplayDetectTimeout, defaulting to %f\n",
 			  DEFAULT_DETECT_TIMEOUT);
 		g_clear_error(&error);
diff --git a/lib/tests/igt_detect_timeout.c b/lib/tests/igt_detect_timeout.=
c
new file mode 100644
index 000000000..59c486b76
--- /dev/null
+++ b/lib/tests/igt_detect_timeout.c
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright =C2=A9 2026 Google LLC
+ */
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <unistd.h>
+
+#include "igt_core.h"
+#include "igt_tests_common.h"
+
+static double expected_timeout;
+
+__noreturn static void check_timeout(void)
+{
+	char test[] =3D "igt_detect_timeout";
+	char *argv_run =3D test;
+	int argc =3D 1;
+
+	igt_simple_init(argc, &argv_run);
+	internal_assert(igt_default_display_detect_timeout() =3D=3D expected_time=
out);
+	igt_exit();
+}
+
+static void write_rc_file(const char *path, const char *content)
+{
+	FILE *f =3D fopen(path, "w");
+
+	internal_assert(f);
+	internal_assert(fputs(content, f) >=3D 0);
+	internal_assert(fclose(f) =3D=3D 0);
+}
+
+static int run_case(const char *path, const char *content, double expected=
)
+{
+	int status;
+
+	if (content)
+		write_rc_file(path, content);
+
+	internal_assert(setenv("IGT_CONFIG_PATH", path, 1) =3D=3D 0);
+	expected_timeout =3D expected;
+	status =3D do_fork(check_timeout);
+
+	if (content)
+		internal_assert(unlink(path) =3D=3D 0);
+
+	return status;
+}
+
+int main(int argc, char **argv)
+{
+	char tmpdir[] =3D "/tmp/igt_detect_timeout_XXXXXX";
+	char rc_path[sizeof(tmpdir) + sizeof("/igtrc")];
+	int status_missing, status_empty, status_custom, status_invalid;
+	int status_neg, status_nan, status_inf;
+
+	/* Before igt_simple_init() has read any .igtrc. */
+	internal_assert(igt_default_display_detect_timeout() =3D=3D
+			DEFAULT_DETECT_TIMEOUT);
+
+	internal_assert(mkdtemp(tmpdir));
+	snprintf(rc_path, sizeof(rc_path), "%s/igtrc", tmpdir);
+
+	status_missing =3D run_case(rc_path, NULL, DEFAULT_DETECT_TIMEOUT);
+	status_empty =3D run_case(rc_path, "", DEFAULT_DETECT_TIMEOUT);
+	status_custom =3D run_case(rc_path, "[DUT]\nDisplayDetectTimeout=3D7.5\n"=
, 7.5);
+	status_invalid =3D run_case(rc_path, "[DUT]\nDisplayDetectTimeout=3Dinval=
id\n",
+				  DEFAULT_DETECT_TIMEOUT);
+	status_neg =3D run_case(rc_path, "[DUT]\nDisplayDetectTimeout=3D-1.0\n",
+			      DEFAULT_DETECT_TIMEOUT);
+	status_nan =3D run_case(rc_path, "[DUT]\nDisplayDetectTimeout=3Dnan\n",
+			      DEFAULT_DETECT_TIMEOUT);
+	status_inf =3D run_case(rc_path, "[DUT]\nDisplayDetectTimeout=3Dinf\n",
+			      DEFAULT_DETECT_TIMEOUT);
+
+	internal_assert(rmdir(tmpdir) =3D=3D 0);
+
+	internal_assert_wexited(status_missing, IGT_EXIT_SUCCESS);
+	internal_assert_wexited(status_empty, IGT_EXIT_SUCCESS);
+	internal_assert_wexited(status_custom, IGT_EXIT_SUCCESS);
+	internal_assert_wexited(status_invalid, IGT_EXIT_SUCCESS);
+	internal_assert_wexited(status_neg, IGT_EXIT_SUCCESS);
+	internal_assert_wexited(status_nan, IGT_EXIT_SUCCESS);
+	internal_assert_wexited(status_inf, IGT_EXIT_SUCCESS);
+
+	return 0;
+}
diff --git a/lib/tests/meson.build b/lib/tests/meson.build
index 18967e592..95a029734 100644
--- a/lib/tests/meson.build
+++ b/lib/tests/meson.build
@@ -5,6 +5,7 @@ lib_tests =3D [
 	'igt_can_fail_simple',
 	'igt_conflicting_args',
 	'igt_describe',
+	'igt_detect_timeout',
 	'igt_dynamic_subtests',
 	'igt_edid',
 	'igt_exit_handler',
--=20
2.98.0.rc1.299.g237ac43ce3-goog

