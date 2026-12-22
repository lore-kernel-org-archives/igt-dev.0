Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3E4606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 05:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZIXaNFjV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60D9D10E9B8;
	Tue, 22 Dec 2026 05:44:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A08E10E2DF
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 05:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797917927; x=1829453927;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ownYyD0BYnyC4dWYowU0wOIwsLa+arGFmo6cvD2wfuk=;
 b=ZIXaNFjVQD03LKNPZfSiQWwAora1PezdWt+YCTlVzUJJhp1il5owKvuV
 vwMWhu2pJN5ZkIrdGsVgdYnoK8kblMbFU+xWAPqSB2yePL34us4LH0eOu
 N2IshEEz6+t1Rlv0fDFasTl75YdTXTJAquUjRIwz0av4RRV18MrdruKXf
 Cp4Hh50Bh6RzCUUId1cF8URsKOp+FmLcDgxmdk+WxjD6MMTdUvbeMF/xF
 8/rfO8orLpypYpmk/Tao0mYvq573gbc61rqdi/8M3xSMY6zE65DyyNRmV
 9VPdzBMosxEgjptA4B9MKnoIUsz1a8WzKw1P4ulwTAH0+CRAfegn8Ju/H w==;
X-CSE-ConnectionGUID: auiqpvppRU6pN4ltvgLEyw==
X-CSE-MsgGUID: nhYRtccfQq+6tl8XuzyBEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6917176"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6917176"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:46 -0800
X-CSE-ConnectionGUID: xKbC7IpDR2iSrML6/BtRUQ==
X-CSE-MsgGUID: 0TceaTy4Qme6ezdFSc53hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="16720619"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:44 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com, karthik.b.s@intel.com, Jeevan B <jeevan.b@intel.com>
Subject: [PATCH 5/7] tests/intel/kms_display_module: Add tests for the
 intel_display module
Date: Tue, 22 Dec 2026 11:07:45 +0530
Message-ID: <20261222053751.1970193-6-jeevan.b@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222053751.1970193-1-jeevan.b@intel.com>
References: <20261222053751.1970193-1-jeevan.b@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Add tests for Intel display support provided as the separate
intel_display kernel module, shared by the i915 and xe drivers:

- module-dependency: the driver depends on intel_display.
- unload-in-use: intel_display can not be removed while in use.
- params-location: display parameters belong to intel_display, while
  the per-device <driver>_params debugfs copies remain.
- tracepoints: display tracepoints use the intel_display trace system.
- tracepoints-modeset: intel_display tracepoints fire on modeset/flip.
  The flip is checked with intel_plane_update_arm, as flips committed
  through DSB or the flip queue skip intel_pipe_update_start.
- reload: intel_display is released and reloaded with the driver.
- reload-with-display-param: a display parameter given at driver load
  reaches intel_display and the device.
- reload-no-display: disable_display given at driver load reaches
  intel_display, leaving no connector connected.
- i915_display: run the display KUnit tests.

Opening the device probes both i915 and xe, so the reload subtests
first unload the Intel driver not bound to any device, which would
otherwise keep holding intel_display.

All subtests skip when display is not a separate module.

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_display_module.c | 613 +++++++++++++++++++++++++++++++
 tests/meson.build                |   1 +
 2 files changed, 614 insertions(+)
 create mode 100644 tests/intel/kms_display_module.c

diff --git a/tests/intel/kms_display_module.c b/tests/intel/kms_display_module.c
new file mode 100644
index 000000000..0bfc5edfe
--- /dev/null
+++ b/tests/intel/kms_display_module.c
@@ -0,0 +1,613 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+/**
+ * TEST: kms display module
+ * Category: Display
+ * Description: Tests for Intel display support provided as the separate
+ *              intel_display kernel module shared by the i915 and xe drivers.
+ * Driver requirement: i915, xe
+ * Mega feature: General Display Features
+ */
+
+/**
+ * SUBTEST: module-dependency
+ * Description: Check that intel_display is loaded as a module and that the
+ *              Intel driver in use depends on it.
+ *
+ * SUBTEST: unload-in-use
+ * Description: Check that intel_display can not be removed while an Intel
+ *              driver is using it, and that display keeps working after the
+ *              failed removal.
+ *
+ * SUBTEST: params-location
+ * Description: Check that display module parameters are provided by
+ *              intel_display instead of the driver module, while the
+ *              per-device debugfs parameters remain available.
+ *
+ * SUBTEST: tracepoints
+ * Description: Check that display tracepoints are registered under the
+ *              intel_display trace system instead of the driver one.
+ *
+ * SUBTEST: tracepoints-modeset
+ * Description: Check that display tracepoints in the intel_display trace
+ *              system fire during a modeset and a page flip.
+ *              The flip is checked with intel_plane_update_arm, which fires
+ *              whether the commit is done through MMIO, DSB or the flip
+ *              queue, unlike intel_pipe_update_start which is MMIO only.
+ *
+ * SUBTEST: reload
+ * Description: Check that unloading the Intel driver also releases
+ *              intel_display, and that loading the driver loads
+ *              intel_display as a dependency with display working.
+ *
+ * SUBTEST: reload-with-display-param
+ * Description: Check that a display parameter passed when loading the Intel
+ *              driver is applied to intel_display and to the device.
+ *
+ * SUBTEST: reload-no-display
+ * Description: Check that the Intel driver can be loaded with display disabled
+ *              through intel_display, leaving no connector connected, and
+ *              that display comes back on a default reload.
+ *
+ * SUBTEST: i915_display
+ * Description: Run the display KUnit tests from the i915_display_test module.
+ */
+
+#include <dirent.h>
+#include <fcntl.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include "igt.h"
+#include "igt_device.h"
+#include "igt_kmod.h"
+#include "igt_params.h"
+#include "igt_sysfs.h"
+
+IGT_TEST_DESCRIPTION("Tests for the intel_display kernel module.");
+
+#define DISPLAY_SYSFS "/sys/module/" IGT_INTEL_DISPLAY_MODULE
+#define TRACE_INSTANCE "igt_kms_display_module"
+
+/* Display parameters which should be visible in intel_display sysfs */
+static const char * const display_params[] = {
+	"enable_fbc",
+	"enable_psr",
+	"disable_display",
+	"enable_dc",
+	"enable_dpt",
+	"enable_dsb",
+	"nuclear_pageflip",
+	"verbose_state_checks",
+};
+
+/* Display tracepoints, unconditionally defined by the display code */
+static const char * const display_events[] = {
+	"intel_pipe_enable",
+	"intel_pipe_disable",
+	"intel_pipe_update_start",
+	"intel_pipe_update_end",
+	"intel_plane_update_arm",
+	"intel_frontbuffer_flush",
+	"intel_cpu_fifo_underrun",
+};
+
+static const char *driver_name(int fd)
+{
+	return is_xe_device(fd) ? "xe" : "i915";
+}
+
+static bool path_exists(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
+static bool path_exists(const char *fmt, ...)
+{
+	char path[PATH_MAX];
+	va_list ap;
+
+	va_start(ap, fmt);
+	vsnprintf(path, sizeof(path), fmt, ap);
+	va_end(ap);
+
+	return access(path, F_OK) == 0;
+}
+
+static char *display_param_get(const char *param)
+{
+	char *val;
+	int dir;
+
+	dir = open(DISPLAY_SYSFS "/parameters", O_RDONLY);
+	igt_assert_f(dir >= 0, "No %s/parameters\n", DISPLAY_SYSFS);
+
+	val = igt_sysfs_get(dir, param);
+	close(dir);
+
+	igt_assert_f(val, "Could not read %s parameter %s\n",
+		     IGT_INTEL_DISPLAY_MODULE, param);
+
+	return val;
+}
+
+static void assert_display_param(const char *param, const char *expected)
+{
+	char *val = display_param_get(param);
+
+	igt_assert_f(!strcmp(val, expected),
+		     "%s.%s is \"%s\", expected \"%s\"\n",
+		     IGT_INTEL_DISPLAY_MODULE, param, val, expected);
+	free(val);
+}
+
+static int display_refcnt(void)
+{
+	int dir, refcnt = -1;
+
+	dir = open(DISPLAY_SYSFS, O_RDONLY);
+	if (dir < 0)
+		return -1;
+
+	igt_sysfs_scanf(dir, "refcnt", "%d", &refcnt);
+	close(dir);
+
+	return refcnt;
+}
+
+/* Modules using intel_display, e.g. i915, xe, i915_display_test */
+static int display_holders(void)
+{
+	struct dirent *de;
+	int count = 0;
+	DIR *dir;
+
+	dir = opendir(DISPLAY_SYSFS "/holders");
+	if (!dir)
+		return -1;
+
+	while ((de = readdir(dir)))
+		if (de->d_name[0] != '.')
+			count++;
+	closedir(dir);
+
+	return count;
+}
+
+static void require_display_module(void)
+{
+	igt_require_f(igt_intel_display_is_module(),
+		      "Display is not provided by the %s module\n",
+		      IGT_INTEL_DISPLAY_MODULE);
+	igt_require_f(igt_kmod_is_loaded(IGT_INTEL_DISPLAY_MODULE),
+		      "%s is not loaded\n", IGT_INTEL_DISPLAY_MODULE);
+}
+
+static void require_display(int fd)
+{
+	drmModeRes *res = drmModeGetResources(fd);
+
+	igt_require_f(res && res->count_crtcs > 0, "No display\n");
+	drmModeFreeResources(res);
+}
+
+static int count_crtcs(int fd)
+{
+	drmModeRes *res = drmModeGetResources(fd);
+	int count;
+
+	/* No KMS at all without display support in the driver */
+	if (!res)
+		return 0;
+
+	count = res->count_crtcs;
+	drmModeFreeResources(res);
+
+	return count;
+}
+
+/* Probe all connectors and count the connected ones */
+static int count_connected(int fd)
+{
+	drmModeRes *res = drmModeGetResources(fd);
+	int count = 0;
+
+	if (!res)
+		return 0;
+
+	for (int i = 0; i < res->count_connectors; i++) {
+		drmModeConnector *c = drmModeGetConnector(fd, res->connectors[i]);
+
+		if (c && c->connection == DRM_MODE_CONNECTED)
+			count++;
+		drmModeFreeConnector(c);
+	}
+	drmModeFreeResources(res);
+
+	return count;
+}
+
+static void test_module_dependency(int fd)
+{
+	const char *driver = driver_name(fd);
+
+	igt_assert_f(path_exists(DISPLAY_SYSFS "/holders/%s", driver),
+		     "%s does not depend on %s\n", driver,
+		     IGT_INTEL_DISPLAY_MODULE);
+	igt_assert_lt(0, display_refcnt());
+}
+
+static void test_unload_in_use(int fd)
+{
+	int ret;
+
+	/* Plain delete_module() without unloading the holders first */
+	ret = syscall(SYS_delete_module, IGT_INTEL_DISPLAY_MODULE, O_NONBLOCK);
+	igt_assert_f(ret == -1 && (errno == EWOULDBLOCK || errno == EBUSY),
+		     "Removing %s while in use returned %d (%m)\n",
+		     IGT_INTEL_DISPLAY_MODULE, ret);
+
+	igt_assert(igt_kmod_is_loaded(IGT_INTEL_DISPLAY_MODULE));
+	igt_assert_lt(0, count_crtcs(fd));
+}
+
+static void test_params_location(int fd)
+{
+	const char *driver = driver_name(fd);
+	int params;
+
+	for (int i = 0; i < ARRAY_SIZE(display_params); i++) {
+		const char *p = display_params[i];
+
+		igt_assert_f(path_exists(DISPLAY_SYSFS "/parameters/%s", p),
+			     "%s.%s missing\n", IGT_INTEL_DISPLAY_MODULE, p);
+		igt_assert_f(!path_exists("/sys/module/%s/parameters/%s", driver, p),
+			     "%s.%s should be %s.%s\n", driver, p,
+			     IGT_INTEL_DISPLAY_MODULE, p);
+		igt_assert_f(igt_kmod_has_param(IGT_INTEL_DISPLAY_MODULE, p),
+			     "modinfo %s lacks %s\n", IGT_INTEL_DISPLAY_MODULE, p);
+		igt_assert_f(!igt_kmod_has_param(driver, p),
+			     "modinfo %s still has %s\n", driver, p);
+	}
+
+	/* Per-device copies, used by igt_params_set(), stay in <driver>_params */
+	params = igt_params_open(fd);
+	igt_assert_f(params >= 0, "No %s_params\n", driver);
+	igt_assert(faccessat(params, "enable_fbc", F_OK, 0) == 0);
+	igt_assert(faccessat(params, "enable_psr", F_OK, 0) == 0);
+	close(params);
+}
+
+static const char *tracefs(void)
+{
+	static const char * const paths[] = {
+		"/sys/kernel/tracing",
+		"/sys/kernel/debug/tracing",
+	};
+
+	for (int i = 0; i < ARRAY_SIZE(paths); i++)
+		if (path_exists("%s/events", paths[i]))
+			return paths[i];
+
+	return NULL;
+}
+
+static void test_tracepoints(int fd)
+{
+	const char *driver = driver_name(fd);
+	const char *trace = tracefs();
+
+	igt_require_f(trace, "tracefs not available\n");
+	igt_assert_f(path_exists("%s/events/intel_display", trace),
+		     "No intel_display trace system\n");
+
+	for (int i = 0; i < ARRAY_SIZE(display_events); i++) {
+		const char *e = display_events[i];
+
+		igt_assert_f(path_exists("%s/events/intel_display/%s", trace, e),
+			     "No intel_display:%s tracepoint\n", e);
+		igt_assert_f(!path_exists("%s/events/%s/%s", trace, driver, e),
+			     "%s:%s should be intel_display:%s\n", driver, e, e);
+	}
+}
+
+static void write_at(int dir, const char *file, const char *val)
+{
+	int fd = openat(dir, file, O_WRONLY | O_TRUNC);
+
+	igt_assert_f(fd >= 0, "Could not open %s: %m\n", file);
+	igt_assert_eq(write(fd, val, strlen(val)), strlen(val));
+	close(fd);
+}
+
+#define TRACE_BUF_SIZE (1 << 20)
+
+static char *read_at(int dir, const char *file)
+{
+	char *buf = calloc(1, TRACE_BUF_SIZE);
+	ssize_t len = 0, ret;
+	int fd;
+
+	igt_assert(buf);
+
+	fd = openat(dir, file, O_RDONLY);
+	igt_assert_f(fd >= 0, "Could not open %s: %m\n", file);
+
+	while (len < TRACE_BUF_SIZE - 1 &&
+	       (ret = read(fd, buf + len, TRACE_BUF_SIZE - 1 - len)) > 0)
+		len += ret;
+	close(fd);
+
+	return buf;
+}
+
+static void test_tracepoints_modeset(int fd)
+{
+	const char *trace = tracefs();
+	enum igt_commit_style commit;
+	igt_display_t display;
+	igt_output_t *output;
+	igt_plane_t *primary;
+	drmModeModeInfo *mode;
+	struct igt_fb fb[2];
+	igt_crtc_t *crtc;
+	int instances, dir;
+	char *buf;
+
+	igt_require_f(trace, "tracefs not available\n");
+
+	/* Only the modeset needs master, the other subtests run without it */
+	igt_device_set_master(fd);
+	kmstest_set_vt_graphics_mode();
+
+	instances = open(trace, O_RDONLY | O_DIRECTORY);
+	igt_assert(instances >= 0);
+	dir = openat(instances, "instances", O_RDONLY | O_DIRECTORY);
+	close(instances);
+	igt_require_f(dir >= 0, "No tracefs instances support\n");
+	instances = dir;
+
+	igt_display_require(&display, fd);
+	igt_display_require_output(&display);
+	commit = display.is_atomic ? COMMIT_ATOMIC : COMMIT_LEGACY;
+
+	crtc = igt_first_crtc_with_single_output(&display, &output);
+	igt_require(crtc);
+
+	/* Use a private trace instance to avoid clobbering the global one */
+	unlinkat(instances, TRACE_INSTANCE, AT_REMOVEDIR);
+	igt_assert_f(mkdirat(instances, TRACE_INSTANCE, 0755) == 0,
+		     "mkdir %s/instances/%s: %m\n", trace, TRACE_INSTANCE);
+	dir = openat(instances, TRACE_INSTANCE, O_RDONLY | O_DIRECTORY);
+	igt_assert(dir >= 0);
+
+	/* New instances start with tracing on */
+	write_at(dir, "tracing_on", "0");
+	write_at(dir, "events/intel_display/intel_pipe_enable/enable", "1");
+	write_at(dir, "events/intel_display/intel_plane_update_arm/enable", "1");
+
+	/* Start from all pipes off, so the modeset enables a pipe */
+	igt_display_reset(&display);
+	igt_display_commit2(&display, commit);
+
+	mode = igt_output_get_mode(output);
+	primary = igt_crtc_get_plane_type(crtc, DRM_PLANE_TYPE_PRIMARY);
+
+	igt_create_color_fb(fd, mode->hdisplay, mode->vdisplay,
+			    DRM_FORMAT_XRGB8888, DRM_FORMAT_MOD_LINEAR,
+			    0.0, 0.0, 1.0, &fb[0]);
+	igt_create_color_fb(fd, mode->hdisplay, mode->vdisplay,
+			    DRM_FORMAT_XRGB8888, DRM_FORMAT_MOD_LINEAR,
+			    0.0, 1.0, 0.0, &fb[1]);
+
+	write_at(dir, "tracing_on", "1");
+
+	/* Modeset: enables the pipe */
+	igt_output_set_crtc(output, crtc);
+	igt_plane_set_fb(primary, &fb[0]);
+	igt_display_commit2(&display, commit);
+
+	buf = read_at(dir, "trace");
+	igt_debug("modeset trace:\n%s\n", buf);
+	igt_assert_f(strstr(buf, "intel_pipe_enable"),
+		     "No intel_display:intel_pipe_enable event on modeset\n");
+	free(buf);
+
+	/* Clear the buffer, so only the flip events are checked next */
+	write_at(dir, "trace", "");
+
+	/* Flip on the active pipe, without a modeset */
+	igt_plane_set_fb(primary, &fb[1]);
+	igt_display_commit2(&display, commit);
+
+	write_at(dir, "tracing_on", "0");
+
+	buf = read_at(dir, "trace");
+	igt_debug("flip trace:\n%s\n", buf);
+	igt_assert_f(strstr(buf, "intel_plane_update_arm"),
+		     "No intel_display:intel_plane_update_arm event on flip\n");
+	free(buf);
+	close(dir);
+
+	igt_plane_set_fb(primary, NULL);
+	igt_output_set_crtc(output, NULL);
+	igt_display_commit2(&display, commit);
+
+	igt_remove_fb(fd, &fb[0]);
+	igt_remove_fb(fd, &fb[1]);
+
+	igt_display_fini(&display);
+	igt_device_drop_master(fd);
+	igt_assert(unlinkat(instances, TRACE_INSTANCE, AT_REMOVEDIR) == 0);
+	close(instances);
+}
+
+/* Unload the driver; intel_display must go with it when nothing else uses it */
+static void unload_driver(const char *driver)
+{
+	igt_assert_eq(igt_intel_driver_unload(driver), 0);
+	igt_assert_f(!igt_kmod_is_loaded(IGT_INTEL_DISPLAY_MODULE),
+		     "%s still loaded after unloading %s\n",
+		     IGT_INTEL_DISPLAY_MODULE, driver);
+}
+
+/* The reload tests need intel_display to themselves */
+static void require_display_alone(void)
+{
+	/* e.g. i915 probed next to xe when the device was first opened */
+	igt_intel_unload_unbound_drivers();
+	igt_require_f(display_holders() == 1,
+		      "%s also used by another module\n",
+		      IGT_INTEL_DISPLAY_MODULE);
+}
+
+static int load_driver(const char *driver, const char *opts)
+{
+	int fd;
+
+	igt_assert_eq(igt_intel_driver_load(opts, driver), 0);
+	igt_assert_f(igt_kmod_is_loaded(IGT_INTEL_DISPLAY_MODULE),
+		     "%s not loaded with %s\n", IGT_INTEL_DISPLAY_MODULE, driver);
+	igt_assert_f(path_exists(DISPLAY_SYSFS "/holders/%s", driver),
+		     "%s does not depend on %s after reload\n", driver,
+		     IGT_INTEL_DISPLAY_MODULE);
+
+	/* Only the driver under test, without probing the other one */
+	fd = __drm_open_driver(strcmp(driver, "xe") ? DRIVER_INTEL : DRIVER_XE);
+	igt_assert_fd(fd);
+
+	return fd;
+}
+
+static void test_reload(const char *driver, int crtcs)
+{
+	int fd;
+
+	require_display_alone();
+	unload_driver(driver);
+
+	fd = load_driver(driver, NULL);
+	igt_assert_eq(count_crtcs(fd), crtcs);
+	drm_close_driver(fd);
+}
+
+static void test_reload_with_display_param(const char *driver, int crtcs)
+{
+	char *val;
+	int fd, params;
+
+	require_display_alone();
+	unload_driver(driver);
+
+	fd = load_driver(driver, "enable_fbc=0");
+	assert_display_param("enable_fbc", "0");
+
+	params = igt_params_open(fd);
+	igt_assert(params >= 0);
+	val = igt_sysfs_get(params, "enable_fbc");
+	close(params);
+	igt_assert_f(val && !strcmp(val, "0"),
+		     "%s_params/enable_fbc is \"%s\", expected \"0\"\n",
+		     driver, val);
+	free(val);
+	drm_close_driver(fd);
+
+	/* And back to the default */
+	unload_driver(driver);
+	fd = load_driver(driver, NULL);
+	assert_display_param("enable_fbc", "-1");
+	igt_assert_eq(count_crtcs(fd), crtcs);
+	drm_close_driver(fd);
+}
+
+static void test_reload_no_display(const char *driver, int crtcs)
+{
+	int fd;
+
+	require_display_alone();
+	unload_driver(driver);
+
+	/*
+	 * Disabled display keeps the CRTCs, but the hardware is put to sleep
+	 * and no connector can be connected.
+	 */
+	fd = load_driver(driver, "disable_display=1");
+	assert_display_param("disable_display", "Y");
+	igt_assert_eq(count_connected(fd), 0);
+	drm_close_driver(fd);
+
+	unload_driver(driver);
+	fd = load_driver(driver, NULL);
+	assert_display_param("disable_display", "N");
+	igt_assert_eq(count_crtcs(fd), crtcs);
+	igt_assert_lt(0, count_connected(fd));
+	drm_close_driver(fd);
+}
+
+int igt_main()
+{
+	char driver[8] = "";
+	int crtcs = 0;
+	int fd = -1;
+
+	igt_fixture() {
+		fd = drm_open_driver(DRIVER_INTEL | DRIVER_XE);
+		snprintf(driver, sizeof(driver), "%s", driver_name(fd));
+		require_display_module();
+		require_display(fd);
+		crtcs = count_crtcs(fd);
+	}
+
+	igt_describe("Check that the Intel driver depends on intel_display.");
+	igt_subtest("module-dependency")
+		test_module_dependency(fd);
+
+	igt_describe("Check that intel_display can not be removed while in use.");
+	igt_subtest("unload-in-use")
+		test_unload_in_use(fd);
+
+	igt_describe("Check that display parameters belong to intel_display.");
+	igt_subtest("params-location")
+		test_params_location(fd);
+
+	igt_describe("Check that display tracepoints use the intel_display system.");
+	igt_subtest("tracepoints")
+		test_tracepoints(fd);
+
+	igt_describe("Check that intel_display tracepoints fire on modeset and flip.");
+	igt_subtest("tracepoints-modeset")
+		test_tracepoints_modeset(fd);
+
+	igt_subtest_group() {
+		igt_fixture() {
+			/* The reload tests reopen the device themselves */
+			drm_close_driver(fd);
+			fd = -1;
+		}
+
+		igt_describe("Check that intel_display is reloaded with the driver.");
+		igt_subtest("reload")
+			test_reload(driver, crtcs);
+
+		igt_describe("Check that display parameters are applied on reload.");
+		igt_subtest("reload-with-display-param")
+			test_reload_with_display_param(driver, crtcs);
+
+		igt_describe("Check loading with display disabled through intel_display.");
+		igt_subtest("reload-no-display")
+			test_reload_no_display(driver, crtcs);
+
+		igt_fixture() {
+			/* Leave the driver loaded with default parameters */
+			if (!igt_kmod_is_loaded(driver))
+				igt_intel_driver_load(NULL, driver);
+		}
+	}
+
+	igt_fixture() {
+		if (fd >= 0)
+			drm_close_driver(fd);
+	}
+
+	igt_kunit("i915_display_test", NULL, NULL);
+}
diff --git a/tests/meson.build b/tests/meson.build
index e45a958e7..c666124a9 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -255,6 +255,7 @@ intel_kms_progs = [
 	'kms_ccs',
 	'kms_cdclk',
 	'kms_dirtyfb',
+	'kms_display_module',
 	'kms_dp_link_training',
         'kms_dp_linktrain_fallback',
 	'kms_draw_crc',
-- 
2.43.0

