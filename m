Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD399606A33F
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 05:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kQ3uXSm0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74B4910E2EC;
	Tue, 22 Dec 2026 05:43:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8A7510E2DF
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 05:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797917922; x=1829453922;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=2ocj/rT6lWddg3kpTp9YSGoy95nge3zh3846Ypl3CI8=;
 b=kQ3uXSm0lhP/Hah4jiRVeQGuCTZJbDeXml4+y10Gj5HwRaQZSkAMzOCU
 jcUePq1miDBs/YGK6+PhhvpB6Gtwu6DQv9pYbJuhtOgNIEI3NnkMrrTz5
 PwSWeJ4OCpxZGqbkDGC5yEQT6kdiC3NdXiITD+Y2fDAK7KuUP1lcPi/Sp
 5YwqiK6sSH/AwL/Rg7W9jBunx5bnphmt8Q2tgALIICu5i+hP9QAtZ93YI
 oagdjPObz0Qn7xCKl2asrpQKHSN2gAMyDF/4SGCUgi5kOcOJIuHXkJjT2
 rW3mMMhUaYvCMUY0i2KouEhQg3iUQnO89dGB7xWkspZ3yjDlA2DPwNzrm A==;
X-CSE-ConnectionGUID: q40i6UOmRIqB0VZL+9uCbg==
X-CSE-MsgGUID: q1PEhaywSkKO87rRRSGc/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6917164"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6917164"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:42 -0800
X-CSE-ConnectionGUID: +vZHeeRCTTuB+DulO8zulw==
X-CSE-MsgGUID: ZnvsNEYXTOuaHkdnjheY0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="16720609"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:39 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com, karthik.b.s@intel.com, Jeevan B <jeevan.b@intel.com>
Subject: [PATCH 3/7] lib/igt_kmod: Handle Intel display as a separate kernel
 module
Date: Tue, 22 Dec 2026 11:07:43 +0530
Message-ID: <20261222053751.1970193-4-jeevan.b@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222053751.1970193-1-jeevan.b@intel.com>
References: <20261222053751.1970193-1-jeevan.b@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Intel display support is moving out of the i915 and xe drivers into a
separate intel_display kernel module that both drivers depend on. The
display module parameters (e.g. disable_display, enable_fbc, enable_psr)
then belong to intel_display. Passing them to the driver at load time is
silently ignored as an unknown parameter, so tests like
i915_module_load@reload-no-display stop doing what they claim.

Handle this in the Intel driver load/unload helpers:

- igt_intel_driver_load() routes the options that are intel_display
  parameters, and not driver ones, to intel_display, and (re)loads
  intel_display with them before the driver.
- Driver unload also unloads intel_display once no other driver uses
  it, so that the next load starts with default display parameters, as
  it did when display was part of the driver.

Add igt_intel_display_is_module() and igt_intel_display_unload() for
tests. Nothing changes on kernels where display is still part of the
driver.

Also add helpers for tests that control the module explicitly:
igt_intel_display_load() to load it alone, igt_intel_display_try_unload()
to attempt a direct removal while a driver still holds it,
igt_intel_driver_unload_keep_display() to remove only the driver,
igt_intel_display_has_holders(), igt_intel_display_prepare_alone() and
igt_assert_intel_driver_and_display_unloaded().

Opening an Intel device with DRIVER_INTEL | DRIVER_XE probes both i915
and xe, and the driver not bound to any device stays loaded, holding
intel_display. Add igt_intel_unload_unbound_drivers() and use it where
intel_display has to go away: before reloading it with display options,
after unloading the driver, and in igt_intel_display_prepare_alone().

Also make igt_kmod_has_param() match the full parameter name, so that
e.g. "enable_dc" no longer matches "enable_dc_balance".

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 lib/igt_kmod.c | 436 +++++++++++++++++++++++++++++++++++++++++++++++--
 lib/igt_kmod.h |  12 ++
 2 files changed, 437 insertions(+), 11 deletions(-)

diff --git a/lib/igt_kmod.c b/lib/igt_kmod.c
index 76680fca5..cc1def2fd 100644
--- a/lib/igt_kmod.c
+++ b/lib/igt_kmod.c
@@ -205,8 +205,10 @@ bool igt_kmod_has_param(const char *module_name, const char *param)
 		if (strcmp(key, "parmtype"))
 			continue;
 
+		/* parmtype is "<name>:<type>", match the full name */
 		val = kmod_module_info_get_value(d);
-		if (val && strncmp(val, param, strlen(param)) == 0) {
+		if (val && strncmp(val, param, strlen(param)) == 0 &&
+		    val[strlen(param)] == ':') {
 			result = true;
 			break;
 		}
@@ -470,31 +472,376 @@ static void *strdup_realloc(char *origptr, const char *strdata)
 	return newptr;
 }
 
+/**
+ * igt_intel_display_is_module:
+ *
+ * Intel display support used to be built into the i915 and xe drivers. Newer
+ * kernels provide it as a separate kernel module, intel_display, that both
+ * drivers depend on. The display module parameters (e.g. enable_fbc,
+ * enable_psr, disable_display) then belong to intel_display, not to the
+ * driver.
+ *
+ * Returns: true if display is provided by a loadable intel_display module.
+ */
+bool igt_intel_display_is_module(void)
+{
+	struct kmod_module *kmod;
+	bool ret;
+
+	if (kmod_module_new_from_name(kmod_ctx(), IGT_INTEL_DISPLAY_MODULE, &kmod))
+		return false;
+
+	ret = kmod_module_get_initstate(kmod) != KMOD_MODULE_BUILTIN &&
+	      kmod_module_get_path(kmod);
+
+	kmod_module_unref(kmod);
+
+	return ret;
+}
+
+/**
+ * igt_intel_display_unload:
+ *
+ * Unloads the intel_display module if it is loaded and no longer used by any
+ * driver. Display module parameters only take effect when intel_display is
+ * freshly loaded, so this should follow unloading the Intel driver whenever
+ * the next load must start from default (or new) display parameters.
+ *
+ * Returns: 0 if intel_display is not loaded (anymore), -EBUSY if it is still
+ * used by a driver (e.g. xe bound to another device), or -errno on failure.
+ */
+int igt_intel_display_unload(void)
+{
+	struct kmod_module *kmod;
+	int refcnt, ret;
+
+	if (!igt_kmod_is_loaded(IGT_INTEL_DISPLAY_MODULE))
+		return 0;
+
+	if (kmod_module_new_from_name(kmod_ctx(), IGT_INTEL_DISPLAY_MODULE, &kmod))
+		return -ENOENT;
+
+	refcnt = kmod_module_get_refcnt(kmod);
+	kmod_module_unref(kmod);
+
+	if (refcnt > 0) {
+		igt_debug("%s still in use (refcnt %d)\n",
+			  IGT_INTEL_DISPLAY_MODULE, refcnt);
+		return -EBUSY;
+	}
+
+	ret = igt_kmod_unload(IGT_INTEL_DISPLAY_MODULE);
+	if (ret)
+		return ret;
+
+	return igt_kmod_is_loaded(IGT_INTEL_DISPLAY_MODULE) ? -EBUSY : 0;
+}
+
+/**
+ * igt_intel_display_has_holders:
+ *
+ * Returns: true if any module (i915, xe, i915_display_test, ...) still
+ * depends on intel_display, as listed in /sys/module/intel_display/holders.
+ */
+bool igt_intel_display_has_holders(void)
+{
+	DIR *d = opendir("/sys/module/" IGT_INTEL_DISPLAY_MODULE "/holders");
+	struct dirent *de;
+	bool held = false;
+
+	if (!d)
+		return false;
+
+	while ((de = readdir(d))) {
+		if (de->d_name[0] != '.') {
+			held = true;
+			break;
+		}
+	}
+	closedir(d);
+
+	return held;
+}
+
+/* Is any PCI device bound to @driver? */
+static bool intel_driver_bound(const char *driver)
+{
+	char path[PATH_MAX];
+	struct dirent *de;
+	bool bound = false;
+	DIR *dir;
+
+	snprintf(path, sizeof(path), "/sys/bus/pci/drivers/%s", driver);
+	dir = opendir(path);
+	if (!dir)
+		return false;
+
+	/* Bound devices are links named after their PCI address */
+	while (!bound && (de = readdir(dir)))
+		bound = de->d_type == DT_LNK && strchr(de->d_name, ':');
+	closedir(dir);
+
+	return bound;
+}
+
+/**
+ * igt_intel_unload_unbound_drivers:
+ *
+ * Unloads i915 and xe when they are loaded without driving any device.
+ * Opening an Intel device with drm_open_driver(DRIVER_INTEL | DRIVER_XE)
+ * probes both drivers, and the one not bound to the device stays loaded. With
+ * display provided by the intel_display module, that driver keeps holding
+ * intel_display, so it can not be unloaded or reloaded with new parameters.
+ *
+ * Does nothing on kernels where display is still part of the driver.
+ *
+ * Returns: 0 on success, or the error of the first driver failing to unload.
+ */
+int igt_intel_unload_unbound_drivers(void)
+{
+	static const char * const drivers[] = { "i915", "xe" };
+
+	if (!igt_intel_display_is_module())
+		return 0;
+
+	for (int i = 0; i < ARRAY_SIZE(drivers); i++) {
+		int ret;
+
+		if (!igt_kmod_is_loaded(drivers[i]) ||
+		    intel_driver_bound(drivers[i]))
+			continue;
+
+		igt_debug("Unloading %s, loaded but not bound to any device\n",
+			  drivers[i]);
+		ret = igt_kmod_unload(drivers[i]);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+/**
+ * igt_intel_display_load:
+ * @opts: options to pass to the intel_display module, or NULL
+ *
+ * Loads the intel_display module on its own. This is a no-op returning 0 if
+ * the module is already loaded.
+ *
+ * Returns: 0 on success, or a negative errno, e.g. on kernels where display
+ * is still part of the driver.
+ */
+int igt_intel_display_load(const char *opts)
+{
+	if (igt_kmod_is_loaded(IGT_INTEL_DISPLAY_MODULE))
+		return 0;
+
+	return igt_kmod_load(IGT_INTEL_DISPLAY_MODULE, opts);
+}
+
+/**
+ * igt_intel_display_try_unload:
+ *
+ * Attempts to remove the intel_display module directly, without first
+ * unloading the modules that hold it. This is expected to fail while i915 or
+ * xe is loaded, as the drivers call into display: with -EWOULDBLOCK when
+ * other modules depend on it (libkmod removes modules non-blocking), or
+ * -EBUSY when the module is otherwise in use.
+ *
+ * Returns: 0 on success or a negative errno.
+ */
+int igt_intel_display_try_unload(void)
+{
+	struct kmod_module *kmod;
+	int err;
+
+	err = kmod_module_new_from_name(kmod_ctx(), IGT_INTEL_DISPLAY_MODULE, &kmod);
+	if (err < 0)
+		return err;
+
+	err = kmod_module_remove_module(kmod, 0);
+	kmod_module_unref(kmod);
+
+	return err;
+}
+
+/**
+ * igt_intel_display_prepare_alone:
+ *
+ * Test helper: starts from a state with intel_display loaded on its own, i.e.
+ * without i915 or xe. Callers must unload their driver beforehand. Skips the
+ * test if display is not provided by a separate intel_display module, or if
+ * intel_display can not be unloaded because it is still in use. A leftover
+ * i915 or xe not bound to any device is unloaded first.
+ */
+void igt_intel_display_prepare_alone(void)
+{
+	igt_require_f(igt_intel_display_is_module(),
+		      "Display is not provided by the %s module\n",
+		      IGT_INTEL_DISPLAY_MODULE);
+	igt_intel_unload_unbound_drivers();
+	igt_require_f(!igt_intel_display_unload(),
+		      "Could not unload %s\n", IGT_INTEL_DISPLAY_MODULE);
+
+	igt_assert_eq(igt_intel_display_load(NULL), 0);
+	igt_assert(igt_kmod_is_loaded(IGT_INTEL_DISPLAY_MODULE));
+}
+
+/**
+ * igt_assert_intel_driver_and_display_unloaded:
+ * @driver: driver module, e.g. "i915" or "xe"
+ *
+ * Asserts that neither @driver nor intel_display is loaded.
+ */
+void igt_assert_intel_driver_and_display_unloaded(const char *driver)
+{
+	igt_assert_f(!igt_kmod_is_loaded(driver), "%s still loaded\n", driver);
+	igt_assert_f(!igt_kmod_is_loaded(IGT_INTEL_DISPLAY_MODULE),
+		     "%s still loaded\n", IGT_INTEL_DISPLAY_MODULE);
+}
+
+static char *strappend(char *str, const char *token)
+{
+	size_t len = str ? strlen(str) : 0;
+	char *n;
+
+	n = realloc(str, len + strlen(token) + 2);
+	igt_assert(n);
+
+	if (len)
+		n[len++] = ' ';
+	memcpy(n + len, token, strlen(token) + 1);
+
+	return n;
+}
+
+/*
+ * Split @opts into the options for @driver and the options for the
+ * intel_display module. An option goes to intel_display only if
+ * intel_display has a parameter of that name and the driver does not.
+ */
+static void split_display_opts(const char *opts, const char *driver,
+			       char **driver_opts, char **display_opts)
+{
+	char *copy, *token, *saveptr;
+
+	*driver_opts = strdup("");
+	*display_opts = NULL;
+	igt_assert(*driver_opts);
+
+	copy = strdup(opts);
+	igt_assert(copy);
+
+	for (token = strtok_r(copy, " \t", &saveptr); token;
+	     token = strtok_r(NULL, " \t", &saveptr)) {
+		char name[64];
+		size_t len = strcspn(token, "=");
+
+		snprintf(name, sizeof(name), "%.*s", (int)len, token);
+
+		if (igt_kmod_has_param(IGT_INTEL_DISPLAY_MODULE, name) &&
+		    !igt_kmod_has_param(driver, name))
+			*display_opts = strappend(*display_opts, token);
+		else
+			*driver_opts = strappend(*driver_opts, token);
+	}
+
+	free(copy);
+}
+
+/*
+ * Load intel_display with the display module parameters in @opts and return
+ * the remaining options for @driver in @driver_opts (NULL if none, to be
+ * freed by the caller). intel_display is reloaded only if @opts has display
+ * parameters; @display_loaded tells whether that happened.
+ */
+static int intel_display_load_opts(const char *opts, const char *driver,
+				   char **driver_opts, bool *display_loaded)
+{
+	char *display_opts = NULL;
+	int ret = 0;
+
+	*driver_opts = NULL;
+	*display_loaded = false;
+
+	if (!opts)
+		return 0;
+
+	if (!igt_intel_display_is_module()) {
+		*driver_opts = strdup(opts);
+		igt_assert(*driver_opts);
+		return 0;
+	}
+
+	split_display_opts(opts, driver, driver_opts, &display_opts);
+	if (!display_opts)
+		return 0;
+
+	/* A leftover unbound driver would keep the old intel_display loaded */
+	igt_intel_unload_unbound_drivers();
+
+	ret = igt_intel_display_unload();
+	if (ret) {
+		igt_warn("Could not unload %s to apply \"%s\"\n",
+			 IGT_INTEL_DISPLAY_MODULE, display_opts);
+		goto out;
+	}
+
+	igt_info("Loading %s with %s\n", IGT_INTEL_DISPLAY_MODULE, display_opts);
+	ret = igt_kmod_load(IGT_INTEL_DISPLAY_MODULE, display_opts);
+	if (ret)
+		igt_debug("Could not load %s\n", IGT_INTEL_DISPLAY_MODULE);
+	else
+		*display_loaded = true;
+
+out:
+	free(display_opts);
+	if (ret) {
+		free(*driver_opts);
+		*driver_opts = NULL;
+	}
+
+	return ret;
+}
+
 /**
  * igt_intel_driver_load:
  * @opts: options to pass to Intel driver
  *
  * Loads an Intel driver and its dependencies.
  *
+ * When display is provided by the separate intel_display module, any display
+ * module parameters in @opts are passed to intel_display instead, which is
+ * then (re)loaded first so that they take effect.
  */
 int
 igt_intel_driver_load(const char *opts, const char *driver)
 {
+	char *driver_opts;
+	bool display_loaded;
 	int ret;
 
 	if (opts)
 		igt_info("Reloading %s with %s\n\n", driver, opts);
 
-	ret = igt_kmod_load(driver, opts);
+	ret = intel_display_load_opts(opts, driver, &driver_opts,
+				      &display_loaded);
+	if (ret)
+		return ret;
+
+	ret = igt_kmod_load(driver, driver_opts);
 	if (ret) {
 		igt_debug("Could not load %s\n", driver);
-		return ret;
+		goto out;
 	}
 
 	bind_fbcon(true);
 	igt_kmod_load("snd_hda_intel", NULL);
 
-	return 0;
+out:
+	free(driver_opts);
+
+	return ret;
 }
 
 static int igt_always_unload_audio_driver(char **who)
@@ -585,19 +932,15 @@ int igt_audio_driver_load(char **who)
 	return ret;
 }
 
-int __igt_intel_driver_unload(char **who, const char *driver)
+/* Unload modules that only have a soft dependency on the driver */
+static int unload_aux_modules(char **who)
 {
-	int ret;
-
 	const char *aux[] = {
 		/* gen5: ips uses symbol_get() so only a soft module dependency */
 		"intel_ips",
 		NULL,
 	};
-
-	ret = igt_audio_driver_unload(who);
-	if (ret)
-		return ret;
+	int ret;
 
 	for (const char **m = aux; *m; m++) {
 		if (!igt_kmod_is_loaded(*m))
@@ -612,6 +955,55 @@ int __igt_intel_driver_unload(char **who, const char *driver)
 		}
 	}
 
+	return 0;
+}
+
+/**
+ * igt_intel_driver_unload_keep_display:
+ * @driver: driver module to unload, e.g. "i915" or "xe"
+ *
+ * Unloads only the driver, leaving intel_display loaded. Like
+ * igt_intel_driver_unload() it first unloads the audio driver and the
+ * auxiliary modules (e.g. intel_ips) and unbinds @driver from its devices.
+ * Tests use this to check the removal order step by step: driver first,
+ * intel_display second. Regular tests should use igt_intel_driver_unload(),
+ * which also removes an unused intel_display.
+ *
+ * Returns: 0 on success or a negative errno.
+ */
+int igt_intel_driver_unload_keep_display(const char *driver)
+{
+	int ret;
+
+	ret = igt_audio_driver_unload(NULL);
+	if (ret)
+		return ret;
+
+	ret = unload_aux_modules(NULL);
+	if (ret)
+		return ret;
+
+	if (!igt_kmod_is_loaded(driver))
+		return 0;
+
+	igt_kmod_unbind(driver, NULL);
+	ret = igt_kmod_unload(driver);
+
+	return igt_kmod_is_loaded(driver) ? (ret ?: -EBUSY) : 0;
+}
+
+int __igt_intel_driver_unload(char **who, const char *driver)
+{
+	int ret;
+
+	ret = igt_audio_driver_unload(who);
+	if (ret)
+		return ret;
+
+	ret = unload_aux_modules(who);
+	if (ret)
+		return ret;
+
 	if (igt_kmod_is_loaded(driver)) {
 		igt_kmod_unbind(driver, NULL);
 
@@ -624,6 +1016,20 @@ int __igt_intel_driver_unload(char **who, const char *driver)
 		}
 	}
 
+	/*
+	 * Drop a leftover unbound i915/xe, so that intel_display goes as well
+	 * and the next load starts from default display parameters. -EBUSY:
+	 * still used by another driver, e.g. xe driving another device.
+	 */
+	igt_intel_unload_unbound_drivers();
+	ret = igt_intel_display_unload();
+	if (ret && ret != -EBUSY) {
+		if (who)
+			*who = strdup_realloc(*who, IGT_INTEL_DISPLAY_MODULE);
+
+		return ret;
+	}
+
 	return 0;
 }
 
@@ -756,6 +1162,8 @@ igt_intel_driver_unload(const char *driver)
 
 int igt_xe_driver_unload(void)
 {
+	int ret;
+
 	igt_audio_driver_unload(NULL);
 	igt_kmod_unbind("xe", NULL);
 
@@ -763,6 +1171,12 @@ int igt_xe_driver_unload(void)
 	if (igt_kmod_is_loaded("xe"))
 		return IGT_EXIT_FAILURE;
 
+	/* As in __igt_intel_driver_unload(), -EBUSY: i915 on another device */
+	igt_intel_unload_unbound_drivers();
+	ret = igt_intel_display_unload();
+	if (ret && ret != -EBUSY)
+		return IGT_EXIT_FAILURE;
+
 	return IGT_EXIT_SUCCESS;
 }
 
diff --git a/lib/igt_kmod.h b/lib/igt_kmod.h
index f6c17ff73..0ecd997b9 100644
--- a/lib/igt_kmod.h
+++ b/lib/igt_kmod.h
@@ -52,9 +52,21 @@ __attribute__((nonnull)) int igt_kmod_rebind(const char *mod_name,
 int igt_audio_driver_unload(char **whom);
 int igt_audio_driver_load(char **whom);
 
+#define IGT_INTEL_DISPLAY_MODULE "intel_display"
+
+bool igt_intel_display_is_module(void);
+int igt_intel_display_unload(void);
+int igt_intel_display_load(const char *opts);
+int igt_intel_display_try_unload(void);
+bool igt_intel_display_has_holders(void);
+int igt_intel_unload_unbound_drivers(void);
+void igt_intel_display_prepare_alone(void);
+void igt_assert_intel_driver_and_display_unloaded(const char *driver);
+
 int igt_intel_driver_load(const char *opts, const char *driver);
 int igt_intel_driver_unload(const char *driver);
 int __igt_intel_driver_unload(char **who, const char *driver);
+int igt_intel_driver_unload_keep_display(const char *driver);
 
 static inline int igt_i915_driver_load(const char *opts)
 {
-- 
2.43.0

