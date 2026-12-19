Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57380606A32D
	for <igt-dev@archiver.kernel.org>; Sat, 19 Dec 2026 01:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZnmPqtzt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70FD410E11A;
	Sat, 19 Dec 2026 01:19:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C18A610E4CB
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 01:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797643112; x=1829179112;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=+goaDokFsIfBeedxD1F8DvzBHzDQ53KiSQ/b1w/IMPU=;
 b=ZnmPqtztPIM3leF1H6Eth5bU6P0a1vLNbSdBDYmdsUihgJ6YsZxKlkhw
 SrIh+ZJbqfcxK9CNNceNzGqslHp3wUrRE1hNCq9UZ8XqeZ+wI+ZJD69IG
 7FqorEl74mv6f+Xga9pkPYhFCKEh2cWF8HuWFyhV27oNdNBGFG7Rd78jZ
 7B+q/cmQaTbUvzXVtOdbWQHMN12ftoSDSOwav7N7lF5em1YiWLYt2rPEC
 h7gsViOSDjG2ooLiwP0YFOEMRclQRDUWCHbErZvATRdei7azlMuTsBGry
 WyZ+GWabg0K97ZqmZKy4kHIT9G252MWfzKDRA/8iqNI4Dbtj5KDASY9mE w==;
X-CSE-ConnectionGUID: GBflVLl5TCic8VpwLceCag==
X-CSE-MsgGUID: mvMXY3BnSPqHOoBZspJARg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6791505"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6791505"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 17:18:31 -0800
X-CSE-ConnectionGUID: ihyx56ptQTOOvE8cEgf5qA==
X-CSE-MsgGUID: 4C2NbXwNQsGX2DtHucGFmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18048228"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 17:18:30 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: igt-dev@lists.freedesktop.org,
	harish.chegondi@intel.com
Subject: [PATCH] tests/intel/xe_eu_stall: add enable-disable-under-load subtest
Date: Fri, 18 Dec 2026 17:18:24 -0800
Message-ID: <20261219011823.2579171-2-umesh.nerlige.ramappa@intel.com>
X-Mailer: git-send-email 2.55.0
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

Repeatedly enable and disable EU stall sampling with random short delays
while a child process runs back-to-back gpgpu fills. The stream is never
read. Fail if a job timeout (GPU hang) shows up in dmesg.

Options: -d duration (s), -s fill surface width/height, -n never toggle
(control run).

Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
 tests/intel/xe_eu_stall.c | 129 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 127 insertions(+), 2 deletions(-)

diff --git a/tests/intel/xe_eu_stall.c b/tests/intel/xe_eu_stall.c
index 1ff25fa45c48..95f3bf67e494 100644
--- a/tests/intel/xe_eu_stall.c
+++ b/tests/intel/xe_eu_stall.c
@@ -23,6 +23,10 @@
  * SUBTEST: blocking-re-enable
  * Description: Run blocking read test twice with disable and enable between the runs
  *
+ * SUBTEST: enable-disable-under-load
+ * Description: Repeatedly enable and disable EU stall sampling while
+ *		back-to-back gpgpu fills run, and check for GPU hangs
+ *
  * SUBTEST: unprivileged-access
  * Description: Verify unprivileged open of a EU stall data stream fd
  *
@@ -39,11 +43,13 @@
 #include <fcntl.h>
 #include <poll.h>
 #include <sys/ioctl.h>
+#include <sys/mman.h>
 #include <sys/stat.h>
 #include <sys/wait.h>
 
 #include "igt.h"
 #include "igt_core.h"
+#include "igt_rand.h"
 #include "xe_drm.h"
 #include "xe/xe_ioctl.h"
 #include "xe/xe_query.h"
@@ -56,6 +62,9 @@
 #define NUM_ITERS_GPGPU_FILL	100
 #define DEFAULT_NUM_REPORTS	1
 #define DEFAULT_USER_BUF_SIZE	(64 * 512 * 1024)
+#define DEFAULT_DURATION	60	/* seconds */
+#define DEFAULT_SURF_DIM	2048
+#define MAX_TOGGLE_DELAY_US	20000
 
 #define WIDTH		64
 #define HEIGHT		64
@@ -70,6 +79,9 @@ static uint8_t p_gt_id;
 static uint32_t p_rate;
 static uint32_t p_user = DEFAULT_USER_BUF_SIZE;
 static uint32_t p_num_reports = DEFAULT_NUM_REPORTS;
+static uint32_t p_duration = DEFAULT_DURATION;
+static uint32_t p_surf_dim = DEFAULT_SURF_DIM;
+static bool p_no_toggle;
 static int stream_fd = -1;
 
 static volatile bool child_is_running = true;
@@ -598,9 +610,112 @@ enable:
 	eu_stall_close(stream_fd);
 }
 
+/* Count job timeouts logged since @fd was opened */
+static unsigned int kmsg_job_timeouts(int fd)
+{
+	unsigned int count = 0;
+	char buf[1024];
+	ssize_t len;
+
+	for (;;) {
+		len = read(fd, buf, sizeof(buf) - 1);
+		if (len < 0 && errno == EPIPE)	/* records overwritten */
+			continue;
+		if (len <= 0)
+			return count;
+		buf[len] = '\0';
+		if (strstr(buf, "Timedout job"))
+			count++;
+	}
+}
+
+/*
+ * Toggle EU stall sampling with random short delays while a child process
+ * runs back-to-back gpgpu fills. The stream is never read. Stop at the first
+ * job timeout, i.e. GPU hang, reported in dmesg.
+ */
+static void test_enable_disable_under_load(int drm_fd, uint32_t devid)
+{
+	igt_fillfunc_t fill = igt_get_gpgpu_fillfunc(devid);
+	struct timespec start = {};
+	unsigned int timeouts = 0;
+	uint64_t num_toggles = 0;
+	volatile bool *stop;
+	int kmsg;
+
+	uint64_t properties[] = {
+		DRM_XE_EU_STALL_PROP_GT_ID, p_gt_id,
+		DRM_XE_EU_STALL_PROP_SAMPLE_RATE, p_rate,
+		DRM_XE_EU_STALL_PROP_WAIT_NUM_REPORTS, p_num_reports,
+	};
+
+	struct xe_eu_stall_open_prop props = {
+		.num_properties = ARRAY_SIZE(properties) / 2,
+		.properties_ptr = to_user_pointer(properties),
+	};
+
+	kmsg = open("/dev/kmsg", O_RDONLY | O_NONBLOCK);
+	igt_assert_fd(kmsg);
+	lseek(kmsg, 0, SEEK_END);
+
+	stop = mmap(NULL, sizeof(*stop), PROT_READ | PROT_WRITE,
+		    MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	igt_assert(stop != MAP_FAILED);
+
+	stream_fd = eu_stall_open(drm_fd, &props);
+
+	intel_allocator_multiprocess_start();
+	igt_fork(child, 1) {
+		struct buf_ops *bops = buf_ops_create(drm_fd);
+		struct intel_buf *buf = intel_buf_create(bops, p_surf_dim / 4, p_surf_dim,
+							 32, 0, I915_TILING_NONE, 0);
+
+		while (!*stop)
+			fill(drm_fd, buf, 0, 0, p_surf_dim, p_surf_dim, COLOR_4C);
+
+		intel_buf_destroy(buf);
+		buf_ops_destroy(bops);
+	}
+
+	igt_nsec_elapsed(&start);
+	while (igt_seconds_elapsed(&start) < p_duration && !timeouts) {
+		if (p_no_toggle) {
+			usleep(100000);
+		} else {
+			do_ioctl(stream_fd, DRM_XE_OBSERVATION_IOCTL_ENABLE, 0);
+			usleep(hars_petruska_f54_1_random_unsafe() % MAX_TOGGLE_DELAY_US);
+			do_ioctl(stream_fd, DRM_XE_OBSERVATION_IOCTL_DISABLE, 0);
+			usleep(hars_petruska_f54_1_random_unsafe() % (MAX_TOGGLE_DELAY_US / 4));
+			num_toggles++;
+		}
+		timeouts = kmsg_job_timeouts(kmsg);
+	}
+
+	*stop = true;
+	igt_waitchildren();
+	intel_allocator_multiprocess_stop();
+	eu_stall_close(stream_fd);
+	munmap((void *)stop, sizeof(*stop));
+	close(kmsg);
+
+	igt_info("Surface: %ux%u, enable/disable cycles: %" PRIu64 "\n",
+		 p_surf_dim, p_surf_dim, num_toggles);
+	igt_assert_f(!timeouts, "GPU hang (job timeout in dmesg) after %" PRIu64 " toggles\n",
+		     num_toggles);
+}
+
 static int opt_handler(int opt, int opt_index, void *data)
 {
 	switch (opt) {
+	case 'd':
+		p_duration = strtoul(optarg, NULL, 0);
+		break;
+	case 's':
+		p_surf_dim = strtoul(optarg, NULL, 0);
+		break;
+	case 'n':
+		p_no_toggle = true;
+		break;
 	case 'e':
 		p_num_reports = strtoul(optarg, NULL, 0);
 		break;
@@ -627,7 +742,10 @@ static int opt_handler(int opt, int opt_index, void *data)
 	return IGT_OPT_HANDLER_SUCCESS;
 }
 
-const char *help_str =  "  --event_count | -e\t\tPoll event report count\n"
+const char *help_str =  "  --duration | -d\t\tenable-disable-under-load: duration in seconds\n"
+			"  --surf_dim | -s\t\tenable-disable-under-load: fill surface width and height\n"
+			"  --no_toggle | -n\t\tenable-disable-under-load: never enable sampling (control run)\n"
+			"  --event_count | -e\t\tPoll event report count\n"
 			"  --gt_id | -g\t\tGT ID for the GT to sample EU stalls\n"
 			"  --output | -o\t\tOutput file to write EU stall data\n"
 			"  --rate | -r\t\tSampling rate in GPU cycles\n"
@@ -635,6 +753,9 @@ const char *help_str =  "  --event_count | -e\t\tPoll event report count\n"
 			"  --workload | -w\t\tWorkload to run\n";
 
 static struct option long_options[] = {
+	{"duration", 0, 0, 'd'},
+	{"surf_dim", 0, 0, 's'},
+	{"no_toggle", 0, 0, 'n'},
 	{"event_count", 0, 0, 'e'},
 	{"gt_id", 0, 0, 'g'},
 	{"output", 0, 0, 'o'},
@@ -644,7 +765,7 @@ static struct option long_options[] = {
 	{ NULL, 0, 0, 0 }
 };
 
-int igt_main_args("e:g:o:r:u:w:", long_options, help_str, opt_handler, NULL)
+int igt_main_args("d:e:g:no:r:s:u:w:", long_options, help_str, opt_handler, NULL)
 {
 	bool blocking_read = true;
 	struct xe_device *xe_dev;
@@ -696,6 +817,10 @@ int igt_main_args("e:g:o:r:u:w:", long_options, help_str, opt_handler, NULL)
 		test_eustall(drm_fd, devid, blocking_read, 2);
 	}
 
+	igt_describe("Toggle EU stall sampling while a compute workload runs");
+	igt_subtest("enable-disable-under-load")
+		test_enable_disable_under_load(drm_fd, devid);
+
 	igt_describe("Verify that unprivileged open of a EU stall data fd fails");
 	igt_subtest("unprivileged-access")
 		test_non_privileged_access(drm_fd);
-- 
2.55.0

