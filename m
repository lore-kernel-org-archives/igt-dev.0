Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786A1606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 17:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JSPyo+Jw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29A5410E67C;
	Fri, 18 Dec 2026 17:41:30 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A4E010E67C
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 17:40:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id CCA424E41A06;
 Fri, 18 Dec 2026 17:40:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8B8DE6044E;
 Fri, 18 Dec 2026 17:40:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DC5FD103C1455; Fri, 18 Dec 2026 18:40:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797615612; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=m8eCX4oBfyrLBPvLJF/+imqZWO5F5VYgw+FpcDHpl3I=;
 b=JSPyo+Jwn2WgvlH7Fl+KKlWyXna7qRtu6oYwcNGispYER2xcTj5zN+Yh5njbfRm4f9zQ0w
 oz4vHXO3vP7szJGeWF4ZO55xs00FTkD/yE6lh3kmj351FJBPd1cc/LDBYQrRzPVOoYMmA8
 apsfrNZGTHKR3bWkNpS8+X4THYL9P3v53NzFw/UHRDEHvjmnqZU0L8XSEk8/oS/5PEm4A1
 7a2Y7Nj78PA3JW4YBVLWXhIhpRjQpMRM54MMFtCwoVXv1Eq4Lq7sRFxZUGTRklokhtMBxl
 /R2+eOIbAINMnEgbaPatSsXmW/4GvcujKTIs8a/SQyLXkZsYlPkb2e61zoszkA==
Message-ID: <f06b1b34-8645-479f-af79-40a6e90def2f@bootlin.com>
Date: Fri, 18 Dec 2026 18:40:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t] lib/igt_core: Default and validate display detect
 timeout
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 =?UTF-8?Q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
References: <20261218173418.2631468-1-markyacoub@google.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261218173418.2631468-1-markyacoub@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 18/12/2026 à 18:34, Mark Yacoub a écrit :
> common_init_config() initializes timeout to 0.0 and only sets it to
> DEFAULT_DETECT_TIMEOUT when reading DisplayDetectTimeout from .igtrc
> returns an error. When no .igtrc file exists, igt_key_file is NULL,
> g_key_file_get_double() is skipped, and error stays NULL. As a result,
> igt_default_display_detect_timeout() returns 0.0 instead of
> DEFAULT_DETECT_TIMEOUT (3.0 seconds), causing callers that wait for
> connector detection to skip the delay.
> 
> Initialize both default_display_detect_timeout and the local timeout in
> common_init_config() to DEFAULT_DETECT_TIMEOUT (dropping the
> unnecessary static qualifier), and fall back to DEFAULT_DETECT_TIMEOUT
> if DisplayDetectTimeout is negative or non-finite. Add a unit test in
> lib/tests/ covering pre-init, missing, empty, custom, and invalid
> .igtrc configs.
> 
> Fixes: 82afb7ecc120 ("lib/igt_kms: Add a detect timeout value")
> Cc: Louis Chauvet <louis.chauvet@bootlin.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
> Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
> Signed-off-by: Mark Yacoub <markyacoub@google.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   lib/igt_core.c                 |  7 +--
>   lib/tests/igt_detect_timeout.c | 89 ++++++++++++++++++++++++++++++++++
>   lib/tests/meson.build          |  1 +
>   3 files changed, 94 insertions(+), 3 deletions(-)
>   create mode 100644 lib/tests/igt_detect_timeout.c
> 
> diff --git a/lib/igt_core.c b/lib/igt_core.c
> index 7fbd7a6fb..00aeb88d1 100644
> --- a/lib/igt_core.c
> +++ b/lib/igt_core.c
> @@ -55,6 +55,7 @@
>   #include <ctype.h>
>   #include <limits.h>
>   #include <locale.h>
> +#include <math.h>
>   #include <uwildmat/uwildmat.h>
>   #ifndef ANDROID
>   #include <glib.h>
> @@ -391,7 +392,7 @@ static int _igt_dynamic_tests_executed = -1;
>   /**
>    * default_display_detect_timeout: Timeout for display detection, in seconds
>    */
> -static double default_display_detect_timeout;
> +static double default_display_detect_timeout = DEFAULT_DETECT_TIMEOUT;
>   
>   static void igt_set_default_display_detect_timeout(double timeout)
>   {
> @@ -1026,7 +1027,7 @@ static void common_init_config(void)
>   {
>   	GError *error = NULL;
>   	int ret = 0;
> -	static double timeout = 0.0;
> +	double timeout = DEFAULT_DETECT_TIMEOUT;
>   
>   	igt_key_file = igt_load_igtrc();
>   
> @@ -1050,7 +1051,7 @@ static void common_init_config(void)
>   	if (igt_key_file)
>   		timeout = g_key_file_get_double(igt_key_file, "DUT", "DisplayDetectTimeout",
>   						&error);
> -	if (error) {
> +	if (error || !isfinite(timeout) || timeout < 0.0) {
>   		igt_debug("Failed to read DisplayDetectTimeout, defaulting to %f\n",
>   			  DEFAULT_DETECT_TIMEOUT);
>   		g_clear_error(&error);
> diff --git a/lib/tests/igt_detect_timeout.c b/lib/tests/igt_detect_timeout.c
> new file mode 100644
> index 000000000..59c486b76
> --- /dev/null
> +++ b/lib/tests/igt_detect_timeout.c
> @@ -0,0 +1,89 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Google LLC
> + */
> +
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <unistd.h>
> +
> +#include "igt_core.h"
> +#include "igt_tests_common.h"
> +
> +static double expected_timeout;
> +
> +__noreturn static void check_timeout(void)
> +{
> +	char test[] = "igt_detect_timeout";
> +	char *argv_run = test;
> +	int argc = 1;
> +
> +	igt_simple_init(argc, &argv_run);
> +	internal_assert(igt_default_display_detect_timeout() == expected_timeout);
> +	igt_exit();
> +}
> +
> +static void write_rc_file(const char *path, const char *content)
> +{
> +	FILE *f = fopen(path, "w");
> +
> +	internal_assert(f);
> +	internal_assert(fputs(content, f) >= 0);
> +	internal_assert(fclose(f) == 0);
> +}
> +
> +static int run_case(const char *path, const char *content, double expected)
> +{
> +	int status;
> +
> +	if (content)
> +		write_rc_file(path, content);
> +
> +	internal_assert(setenv("IGT_CONFIG_PATH", path, 1) == 0);
> +	expected_timeout = expected;
> +	status = do_fork(check_timeout);
> +
> +	if (content)
> +		internal_assert(unlink(path) == 0);
> +
> +	return status;
> +}
> +
> +int main(int argc, char **argv)
> +{
> +	char tmpdir[] = "/tmp/igt_detect_timeout_XXXXXX";
> +	char rc_path[sizeof(tmpdir) + sizeof("/igtrc")];
> +	int status_missing, status_empty, status_custom, status_invalid;
> +	int status_neg, status_nan, status_inf;
> +
> +	/* Before igt_simple_init() has read any .igtrc. */
> +	internal_assert(igt_default_display_detect_timeout() ==
> +			DEFAULT_DETECT_TIMEOUT);
> +
> +	internal_assert(mkdtemp(tmpdir));
> +	snprintf(rc_path, sizeof(rc_path), "%s/igtrc", tmpdir);
> +
> +	status_missing = run_case(rc_path, NULL, DEFAULT_DETECT_TIMEOUT);
> +	status_empty = run_case(rc_path, "", DEFAULT_DETECT_TIMEOUT);
> +	status_custom = run_case(rc_path, "[DUT]\nDisplayDetectTimeout=7.5\n", 7.5);
> +	status_invalid = run_case(rc_path, "[DUT]\nDisplayDetectTimeout=invalid\n",
> +				  DEFAULT_DETECT_TIMEOUT);
> +	status_neg = run_case(rc_path, "[DUT]\nDisplayDetectTimeout=-1.0\n",
> +			      DEFAULT_DETECT_TIMEOUT);
> +	status_nan = run_case(rc_path, "[DUT]\nDisplayDetectTimeout=nan\n",
> +			      DEFAULT_DETECT_TIMEOUT);
> +	status_inf = run_case(rc_path, "[DUT]\nDisplayDetectTimeout=inf\n",
> +			      DEFAULT_DETECT_TIMEOUT);
> +
> +	internal_assert(rmdir(tmpdir) == 0);
> +
> +	internal_assert_wexited(status_missing, IGT_EXIT_SUCCESS);
> +	internal_assert_wexited(status_empty, IGT_EXIT_SUCCESS);
> +	internal_assert_wexited(status_custom, IGT_EXIT_SUCCESS);
> +	internal_assert_wexited(status_invalid, IGT_EXIT_SUCCESS);
> +	internal_assert_wexited(status_neg, IGT_EXIT_SUCCESS);
> +	internal_assert_wexited(status_nan, IGT_EXIT_SUCCESS);
> +	internal_assert_wexited(status_inf, IGT_EXIT_SUCCESS);
> +
> +	return 0;
> +}
> diff --git a/lib/tests/meson.build b/lib/tests/meson.build
> index 18967e592..95a029734 100644
> --- a/lib/tests/meson.build
> +++ b/lib/tests/meson.build
> @@ -5,6 +5,7 @@ lib_tests = [
>   	'igt_can_fail_simple',
>   	'igt_conflicting_args',
>   	'igt_describe',
> +	'igt_detect_timeout',
>   	'igt_dynamic_subtests',
>   	'igt_edid',
>   	'igt_exit_handler',

