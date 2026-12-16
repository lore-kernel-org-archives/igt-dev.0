Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333A0606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 17:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jt1Fue08
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D647F10E25E;
	Wed, 16 Dec 2026 17:04:34 +0000 (UTC)
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 189A710EE18
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 17:03:22 +0000 (UTC)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55f25154c37so7805191cf.1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 09:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797440601; x=1798045401;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xRcX4pFFnQz/IOdtvR0xcFgOVmfjabh/mYbyNWTAQ1M=;
 b=jt1Fue08lzdQiPIA+VneGlb9rQacj8zdItbQDY67DgU75MFlvX6CBQ1KPXTcGHN9Mq
 jrOWI2tw82PXYepE/kP18ljyAu75k1fM9RoGKvhPcTb7jZNzmRk2QMczMlbfh+OOUZhv
 1/XdCehKQ9sIs2NYKtY0HL9C8GKcl8hAm5WAKTLryBje03gUOy2cOjGLl9bCPMVB8tca
 0SEGDmWei7V9e/vH5LAHfTOlGBFkEKwTj4wYwVDm8YAZkrgWovHLlxTKtIW2GBq4GNcb
 /zciBchnK323edVw1c2R7AfqIkvrmjajhr84yZ52pop3hZMx4GrjLnTGPKhHkbMDKT5+
 e6WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797440601; x=1798045401;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xRcX4pFFnQz/IOdtvR0xcFgOVmfjabh/mYbyNWTAQ1M=;
 b=uNZzVwyik1J1LpbrXdU1d4FTZl7TL+zpjQmJFDpez3w5ac4MVrhs8uP9BsDARs6hWv
 m23yyIox2eSaa5hn28AmyIu8E124JexUQWQwkcjW33lMqgm+YcC9ma64YXq2yvasrwcJ
 ABW7g8s4goEYOf3Qy/IUoKe+5ND4sCLcudlExnpa5SPgQXRHE/hev1Dm5IVtvEdk67Mv
 tCqA7YFrM2TjnwwFsg25hLvO98uK7/EUcpyQVLtn0JfNAHqZU+wZJXL6lCPPf9dp6wp8
 L8F0+3VKMTGokuU8HU71JExqHWNlpv+ORgl35S4f6zaHRWFXGE+vY2HAcJqL2YwS0mxo
 R4hA==
X-Gm-Message-State: AB4q+uEF9pyviBzr3lYlWrXGSqB0P6Npp9Vi5Tf7KI0vEGqxyc1ZA+3f
 SlnB+C5lVd6i3140xFNTzNI3xcbMClibHbBFb009WY/5qIj4q43oRWFpBlF2tDpXHrdlp9I0v1N
 Q4N7ZXWiYu529a3LBaN4Zp8UWz5lPmZ+KqiCFhZeknwJYHKXQUrHEpm2f7T1sRE4yRvQb5nmaSH
 uKXaSspsgG2DSlo1+RWv5qN7JudFyQfNFsGN7XytEkowo1X+fTr9nwO7z/PPiEjZJol1Q=
X-Received: from qtcow10-n1.prod.google.com
 ([2002:a05:622b:44a:10b0:55e:b02b:5aa6])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622b:305:b0:560:2272:5940 with SMTP id
 d75a77b69052e-5603ff98d4amr32601101cf.74.1797440600516; 
 Wed, 16 Dec 2026 09:03:20 -0800 (PST)
Date: Wed, 16 Dec 2026 12:03:16 -0500
In-Reply-To: <20261216170317.1365325-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216170317.1365325-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216170317.1365325-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/2] tests/intel/kms_pm_backlight: Make sysfs backlight
 discovery generic
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kms_pm_backlight currently opens only Intel drivers and hardcodes
/sys/class/backlight/intel_backlight and card%i-%s-backlight with a
fixed-offset cardX- symlink check. The underlying sysfs read/write
helpers in lib/igt_kms.c are already driver-agnostic, and non-Intel
platforms (such as ARM SoCs using platform or OF backlight drivers like
panel0-backlight) register backlight nodes whose device symlink points
to a platform device rather than a DRM connector.

Open DRIVER_ANY and enumerate /sys/class/backlight dynamically:
1. Match connector-parented backlights (Intel, AMD, Nouveau) whose
   device symlink basename equals card<idx>-<output>, without
   hardcoded node names.
2. On non-Intel devices with a single connected internal panel
   (counted across all connected outputs regardless of --connector)
   and no connector-linked backlight, fall back to a single raw (or
   sole) platform/OF or DP AUX backlight whose device symlink is not
   a DRM connector, skipping backlights linked to any other connector
   or card.
3. Skip cleanly if no readable backlight is found, and fail if the
   chosen backlight reports an invalid max_brightness.

Also zero-initialize the backlight contexts, track the matched count
instead of a dual_edp boolean, restore brightness via an exit handler
so signals do not leave the panel dark, and clamp the fade step to at
least 1 for low max_brightness panels.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_pm_backlight.c | 209 ++++++++++++++++++++++++---------
 1 file changed, 153 insertions(+), 56 deletions(-)

diff --git a/tests/intel/kms_pm_backlight.c b/tests/intel/kms_pm_backlight.c
index 58c0b4427..659415385 100644
--- a/tests/intel/kms_pm_backlight.c
+++ b/tests/intel/kms_pm_backlight.c
@@ -33,11 +33,13 @@
  * Mega feature: Display Power Management
  */
 
+#include <dirent.h>
 #include <errno.h>
 #include <fcntl.h>
 #include <libgen.h> /* for POSIX basename */
 #include <limits.h>
 #include <stdio.h>
+#include <string.h>
 #include <sys/stat.h>
 #include <sys/types.h>
 #include <time.h>
@@ -46,6 +48,7 @@
 #include "igt.h"
 #include "igt_device.h"
 #include "igt_device_scan.h"
+#include "igt_sysfs.h"
 
 /**
  * SUBTEST: bad-brightness
@@ -167,17 +170,18 @@ static void test_bad_brightness(igt_backlight_context_t *context)
 static void test_fade(igt_backlight_context_t *context)
 {
 	int i;
+	int step = max(1, context->max / FADESTEPS);
 	static const struct timespec ts = { .tv_sec = 0, .tv_nsec = FADESPEED*1000000 };
 
 	create_color_fbs(context);
 
 	/* Fade out, then in */
-	for (i = context->max; i > 0; i -= context->max / FADESTEPS) {
+	for (i = context->max; i > 0; i -= step) {
 		commit_new_color(context);
 		test_and_verify(context, i);
 		nanosleep(&ts, NULL);
 	}
-	for (i = 0; i <= context->max; i += context->max / FADESTEPS) {
+	for (i = 0; i <= context->max; i += step) {
 		commit_new_color(context);
 		test_and_verify(context, i);
 		nanosleep(&ts, NULL);
@@ -251,15 +255,136 @@ static void test_setup(igt_display_t display, igt_backlight_context_t *context)
 	}
 }
 
+/* Basename of the backlight's parent device (e.g. "card0-eDP-1"), or "" */
+static void backlight_device_name(const char *name, char *out, size_t size)
+{
+	char dev_path[PATH_MAX];
+	char link_target[PATH_MAX];
+	ssize_t len;
+
+	out[0] = '\0';
+	if (snprintf(dev_path, sizeof(dev_path), "%s/%s/device",
+		     BACKLIGHT_PATH, name) >= sizeof(dev_path))
+		return;
+
+	len = readlink(dev_path, link_target, sizeof(link_target) - 1);
+	if (len <= 0)
+		return;
+
+	link_target[len] = '\0';
+	snprintf(out, size, "%s", basename(link_target));
+}
+
+static bool is_drm_connector_name(const char *dev)
+{
+	size_t digits;
+
+	if (strncmp(dev, "card", 4) != 0)
+		return false;
+
+	digits = strspn(dev + 4, "0123456789");
+	return digits && dev[4 + digits] == '-' && dev[5 + digits];
+}
+
+static bool backlight_init_context(igt_backlight_context_t *context,
+				   const char *name, igt_output_t *output)
+{
+	snprintf(context->backlight_dir_path, sizeof(context->backlight_dir_path),
+		 "%s", BACKLIGHT_PATH);
+	snprintf(context->path, sizeof(context->path), "%s", name);
+
+	if (igt_backlight_read(&context->old, "brightness", context) != 0)
+		return false;
+
+	/* A backlight we picked with a broken max_brightness is a bug, not a skip */
+	igt_assert_f(igt_backlight_read(&context->max, "max_brightness", context) == 0 &&
+		     context->max > 0, "%s: invalid max_brightness\n", name);
+
+	context->output = output;
+	return true;
+}
+
+static bool find_backlight_for_output(int drm_fd, igt_output_t *output,
+				      igt_backlight_context_t *context,
+				      bool allow_generic)
+{
+	DIR *dir;
+	struct dirent *entry;
+	char expected[128];
+	char match[NAME_MAX + 1] = "";
+	char raw_match[NAME_MAX + 1] = "";
+	char any_match[NAME_MAX + 1] = "";
+	int raw_count = 0;
+	int any_count = 0;
+
+	snprintf(expected, sizeof(expected), "card%i-%s",
+		 igt_device_get_card_index(drm_fd), igt_output_name(output));
+
+	dir = opendir(BACKLIGHT_PATH);
+	if (!dir)
+		return false;
+
+	while ((entry = readdir(dir)) != NULL) {
+		char dev[NAME_MAX + 1];
+		char attr[NAME_MAX + 6];
+		char *type;
+
+		if (entry->d_name[0] == '.')
+			continue;
+
+		backlight_device_name(entry->d_name, dev, sizeof(dev));
+		if (strcmp(dev, expected) == 0) {
+			snprintf(match, sizeof(match), "%s", entry->d_name);
+			break;
+		}
+
+		/* A backlight of another connector or card is never ours */
+		if (!allow_generic || is_drm_connector_name(dev))
+			continue;
+
+		snprintf(attr, sizeof(attr), "%s/type", entry->d_name);
+		type = igt_sysfs_get(dirfd(dir), attr);
+		if (type && strcmp(type, "raw") == 0) {
+			if (raw_count == 0)
+				snprintf(raw_match, sizeof(raw_match), "%s", entry->d_name);
+			raw_count++;
+		}
+		free(type);
+
+		if (any_count == 0)
+			snprintf(any_match, sizeof(any_match), "%s", entry->d_name);
+		any_count++;
+	}
+
+	closedir(dir);
+
+	if (match[0])
+		return backlight_init_context(context, match, output);
+
+	if (raw_count == 1)
+		return backlight_init_context(context, raw_match, output);
+
+	if (raw_count == 0 && any_count == 1)
+		return backlight_init_context(context, any_match, output);
+
+	return false;
+}
+
+static igt_backlight_context_t contexts[NUM_EDP_OUTPUTS];
+static int num_contexts;
+
+/* Exit handler, so a killed or timed-out run does not leave the panel dark */
+static void restore_brightness(int sig)
+{
+	for (int i = 0; i < num_contexts; i++)
+		igt_backlight_write(contexts[i].old, "brightness", &contexts[i]);
+}
+
 int igt_main()
 {
-	int fd;
 	int i = 0;
 	igt_display_t display;
 	igt_output_t *output;
-	char file_path_n[PATH_MAX] = "";
-	bool dual_edp = false;
-	igt_backlight_context_t contexts[NUM_EDP_OUTPUTS];
 	struct {
 		const char *name;
 		const char *desc;
@@ -276,70 +401,45 @@ int igt_main()
 	};
 
 	igt_fixture() {
-		bool found = false;
-		char full_name[32] = {};
-		char *name;
+		int internal_panels = 0;
+		bool allow_generic;
 
 		/*
 		 * Backlight tests requires the output to be enabled,
 		 * try to enable all.
 		 */
 		kmstest_set_vt_graphics_mode();
-		igt_display_require(&display, drm_open_driver(DRIVER_INTEL | DRIVER_XE));
+		igt_display_require(&display, drm_open_driver_master(DRIVER_ANY));
+
+		/* Count every panel, not only those passing --connector */
+		for_each_output(&display, output) {
+			if (igt_output_is_connected(output) &&
+			    output_is_internal_panel(output))
+				internal_panels++;
+		}
+
+		allow_generic = !is_intel_device(display.drm_fd) && internal_panels == 1;
 
 		for_each_connected_output(&display, output) {
 			if (!output_is_internal_panel(output))
 				continue;
 
-			if (found)
-				snprintf(file_path_n, PATH_MAX, "%s/card%i-%s-backlight/brightness",
-					 BACKLIGHT_PATH, igt_device_get_card_index(display.drm_fd),
-					 igt_output_name(output));
-			else
-				snprintf(file_path_n, PATH_MAX, "%s/intel_backlight/brightness",
-					 BACKLIGHT_PATH);
-
-			fd = open(file_path_n, O_RDONLY);
-			if (fd == -1)
-				continue;
+			if (num_contexts >= ARRAY_SIZE(contexts))
+				break;
 
-			if (found)
-				snprintf(contexts[i].path, PATH_MAX, "card%i-%s-backlight",
-					 igt_device_get_card_index(display.drm_fd),
-					 igt_output_name(output));
-			else
-				snprintf(contexts[i].path, PATH_MAX, "intel_backlight");
-
-			close(fd);
-
-			snprintf(contexts[i].backlight_dir_path, PATH_MAX, "%s", BACKLIGHT_PATH);
-
-			/* should be ../../cardX-$output */
-			snprintf(file_path_n, PATH_MAX, "%s/%s/device", BACKLIGHT_PATH,
-				 contexts[i].path);
-			igt_assert_lt(16, readlink(file_path_n, full_name, sizeof(full_name) - 1));
-			name = basename(full_name);
-			igt_assert(igt_backlight_read(&contexts[i].max,
-						      "max_brightness", &contexts[i]) > -1);
-			igt_skip_on(igt_backlight_read(&contexts[i].old,
-						       "brightness", &contexts[i]));
-
-			if (!strcmp(name + 6, output->name)) {
-				contexts[i++].output = output;
-
-				if (found)
-					dual_edp = true;
-				else
-					found = true;
-			}
+			if (find_backlight_for_output(display.drm_fd, output,
+						      &contexts[num_contexts],
+						      allow_generic))
+				num_contexts++;
 		}
-		igt_require_f(found, "No valid output found.\n");
+		igt_require_f(num_contexts > 0, "No valid output found.\n");
+		igt_install_exit_handler(restore_brightness);
 	}
 
 	for (i = 0; i < ARRAY_SIZE(tests); i++) {
 		igt_describe(tests[i].desc);
 		igt_subtest_with_dynamic(tests[i].name) {
-			for (int j = 0; j < (dual_edp ? 2 : 1); j++) {
+			for (int j = 0; j < num_contexts; j++) {
 				test_setup(display, &contexts[j]);
 
 				if (tests[i].flags == TEST_DPMS)
@@ -357,11 +457,8 @@ int igt_main()
 	}
 
 	igt_fixture() {
-		/* Restore old brightness */
-		for (i = 0; i < (dual_edp ? 2 : 1); i++) {
-			igt_backlight_write(contexts[i].old, "brightness", &contexts[i]);
+		for (i = 0; i < num_contexts; i++)
 			cleanup_fbs(&contexts[i]);
-		}
 
 		igt_display_fini(&display);
 		igt_pm_restore_sata_link_power_management();
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

