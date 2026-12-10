Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CB6606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j+Tgz65v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C86B10E070;
	Thu, 10 Dec 2026 23:25:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F6C010E043
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796944759; x=1828480759;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=sa7TUyOFzulGi10xxzQLUp93A5r9qqu2HixF7RlExU8=;
 b=j+Tgz65vqVTQxEqHQRT7vXZKy55HM2PrDO6WxImCCJW8NRBGaROCzRdv
 BmAA1yh4nsOiXrB+SskYu3GZH9AV2pG4dUi1NbuNISEkmUX8I6K6lT/Q2
 5zm8XYLQx+M0xOp7WXcakHwpV0vd7+G8Y0ziMynYgkX3UL5J1H46IxZxg
 nY58KSqm3mkNSQRM1qmJuU/mkvq38MpWbpp95dxtJdZ0O4oQAeAMrS52p
 5OCncvNciF5fXX5Wdh7Thms7+3izrLjh+ZsKQAmmDKGIipv5tNlDR+EJ9
 7EQXd9wUX+G3NnbfKNx3zv/oYCTSrxXWc37Gflk+0RBMDUIIZGf7mo9mF g==;
X-CSE-ConnectionGUID: gbR6V0q6T6ipoZ9+EUqQzA==
X-CSE-MsgGUID: 7d0y42CyRz2Zipp1cVSGwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5981360"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5981360"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:03 -0800
X-CSE-ConnectionGUID: c7XjQ35nRImoP29LKKYTVg==
X-CSE-MsgGUID: dQR8XGmER/qQrzn+m1lvnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15671935"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:02 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: igt-dev@lists.freedesktop.org,
	shekhar.chauhan@intel.com
Subject: [PATCH v3 6/8] tests/intel/xe_oa: Check that blocked OA stream
 waiters are woken up on unbind
Date: Thu, 10 Dec 2026 15:19:02 -0800
Message-ID: <20261210231855.363995-16-umesh.nerlige.ramappa@intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
References: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a variant that opens the stream disabled. A disabled stream
produces no OA data, so a reader blocked in read() and a poller blocked
in poll() stay blocked until the stream dies. Check that unbind wakes
them up with ENODEV and POLLERR | POLLHUP.

Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
v2: Call pthread_cancel() before pthread_join() (Shekhar)
---
 tests/intel/xe_oa.c | 147 ++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 141 insertions(+), 6 deletions(-)

diff --git a/tests/intel/xe_oa.c b/tests/intel/xe_oa.c
index cd4d694ea5f6..d713c42ba009 100644
--- a/tests/intel/xe_oa.c
+++ b/tests/intel/xe_oa.c
@@ -17,6 +17,7 @@
 #include <dirent.h>
 #include <time.h>
 #include <poll.h>
+#include <pthread.h>
 #include <math.h>
 
 #include "drm.h"
@@ -2864,6 +2865,7 @@ static bool mem_is_zero(const void *vaddr, size_t len)
 }
 
 #define UNBIND_CLOSE_BEFORE_REBIND	(1 << 0)
+#define UNBIND_STREAM_DISABLED		(1 << 1)
 
 #define UNBIND_MAX_STREAMS	16
 
@@ -2878,12 +2880,24 @@ struct unbind_stream {
 	size_t size;
 };
 
+struct unbind_waiter {
+	pthread_t thread;
+	int fd;
+	size_t report_size;
+	int ret;
+	int err;
+	short revents;
+};
+
 static char unbind_pci_slot[NAME_MAX];
 static bool unbind_state_stale;
 static struct unbind_stream unbind_streams[UNBIND_MAX_STREAMS];
 static int unbind_num_streams;
+static struct unbind_waiter unbind_reader_waiter, unbind_poller_waiter;
+static bool unbind_waiters_started;
 
-static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_unit *oau)
+static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_unit *oau,
+			       unsigned int flags)
 {
 	struct intel_xe_perf_metric_set *test_set = oa_unit_metric_set(oau);
 	uint64_t fmt = test_set->perf_oa_format;
@@ -2904,6 +2918,10 @@ static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_u
 	s->properties[n++] = __ff(fmt);
 	s->properties[n++] = DRM_XE_OA_PROPERTY_OA_PERIOD_EXPONENT;
 	s->properties[n++] = oa_exponent_default;
+	if (flags & UNBIND_STREAM_DISABLED) {
+		s->properties[n++] = DRM_XE_OA_PROPERTY_OA_DISABLED;
+		s->properties[n++] = true;
+	}
 	igt_assert_lte(n, ARRAY_SIZE(s->properties));
 
 	s->param.num_properties = n / 2;
@@ -2985,6 +3003,109 @@ static void unbind_stream_check_dead(struct unbind_stream *s, const char *when)
 	igt_assert_eq(errno, ENODEV);
 }
 
+/*
+ * Blocking read until it fails. Run on a disabled stream, which produces no OA data, so the
+ * read blocks until the stream dies.
+ */
+static void *unbind_reader(void *arg)
+{
+	struct unbind_waiter *w = arg;
+	size_t size = w->report_size * 64;
+	uint8_t *buf = malloc(size);
+
+	/* No igt_assert outside the main thread, report through the waiter result */
+	if (!buf) {
+		w->ret = -1;
+		w->err = ENOMEM;
+		return NULL;
+	}
+
+	/* buf must be freed if the thread is cancelled while blocked in read() */
+	pthread_cleanup_push(free, buf);
+	do {
+		w->ret = read(w->fd, buf, size);
+		w->err = errno;
+	} while (w->ret > 0 || (w->ret < 0 && (w->err == EINTR || w->err == EIO)));
+	pthread_cleanup_pop(1);
+
+	return NULL;
+}
+
+/* Poll until the stream reports an error, also on a disabled stream so it blocks */
+static void *unbind_poller(void *arg)
+{
+	struct unbind_waiter *w = arg;
+	struct pollfd pfd = { .fd = w->fd, .events = POLLIN };
+
+	do {
+		pfd.revents = 0;
+		w->ret = poll(&pfd, 1, -1);
+		w->err = errno;
+	} while ((w->ret > 0 && !(pfd.revents & (POLLERR | POLLHUP))) ||
+		 (w->ret < 0 && w->err == EINTR));
+
+	w->revents = pfd.revents;
+	return NULL;
+}
+
+static void unbind_waiters_start(struct unbind_stream *s)
+{
+	struct unbind_waiter *reader = &unbind_reader_waiter, *poller = &unbind_poller_waiter;
+
+	memset(reader, 0, sizeof(*reader));
+	memset(poller, 0, sizeof(*poller));
+	reader->fd = s->fd;
+	poller->fd = s->fd;
+	reader->report_size = s->report_size;
+
+	igt_assert_eq(pthread_create(&reader->thread, NULL, unbind_reader, reader), 0);
+	if (pthread_create(&poller->thread, NULL, unbind_poller, poller)) {
+		/* The reader is blocked in read(), cancel it to wake it up */
+		pthread_cancel(reader->thread);
+		pthread_join(reader->thread, NULL);
+		igt_assert_f(false, "failed to create poller thread\n");
+	}
+	unbind_waiters_started = true;
+
+	/* Let the waiters block */
+	usleep(100 * 1000);
+}
+
+static void unbind_waiters_join(void)
+{
+	struct unbind_waiter *reader = &unbind_reader_waiter, *poller = &unbind_poller_waiter;
+
+	igt_set_timeout(60, "OA stream waiters not woken up on unbind");
+	pthread_join(reader->thread, NULL);
+	pthread_join(poller->thread, NULL);
+	unbind_waiters_started = false;
+	igt_reset_timeout();
+
+	igt_debug("reader: ret=%d errno=%s\n", reader->ret, strerror(reader->err));
+	igt_assert_eq(reader->ret, -1);
+	igt_assert_eq(reader->err, ENODEV);
+
+	igt_debug("poller: ret=%d revents=0x%x\n", poller->ret, poller->revents);
+	igt_assert_eq(poller->ret, 1);
+	igt_assert_eq(poller->revents, POLLERR | POLLHUP);
+}
+
+/*
+ * Stop waiters left behind by a test that bailed out, e.g. a failed unbind or waiters that
+ * were not woken up by it. They are still blocked in read()/poll(), so cancel them.
+ */
+static void unbind_waiters_cancel(void)
+{
+	if (!unbind_waiters_started)
+		return;
+
+	pthread_cancel(unbind_reader_waiter.thread);
+	pthread_cancel(unbind_poller_waiter.thread);
+	pthread_join(unbind_reader_waiter.thread, NULL);
+	pthread_join(unbind_poller_waiter.thread, NULL);
+	unbind_waiters_started = false;
+}
+
 /*
  * Restore a bound device and fresh device state if an unbind/rebind test bailed out
  * half way, so the remaining subtests can run.
@@ -2994,6 +3115,8 @@ static void unbind_rebind_recover(void)
 	char path[PATH_MAX];
 	int i;
 
+	unbind_waiters_cancel();
+
 	for (i = 0; i < unbind_num_streams; i++) {
 		struct unbind_stream *s = &unbind_streams[i];
 
@@ -3021,24 +3144,32 @@ static void unbind_rebind_recover(void)
 /**
  * SUBTEST: unbind-rebind-stream
  * Description: Open OA streams with mmapped OA buffers and test the effects of unbind
- *		and rebind: streams die, mmaps read a zeroed dummy page and refuse access
- *		through /proc/self/mem, no new streams can be opened on the removed device
- *		and the device works after rebind.
+ *		and rebind: streams die, waiters are woken up, mmaps read a zeroed dummy
+ *		page and refuse access through /proc/self/mem, no new streams can be
+ *		opened on the removed device and the device works after rebind.
  */
 static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int flags)
 {
 	struct unbind_stream *streams = unbind_streams;
 	struct unbind_stream *primary = &streams[0];
+	bool disabled = flags & UNBIND_STREAM_DISABLED;
 	int ret, i;
 
 	igt_device_get_pci_slot_name(drm_fd, unbind_pci_slot);
 	igt_debug("Device %s\n", unbind_pci_slot);
 
 	unbind_num_streams = 0;
-	unbind_stream_open(&streams[unbind_num_streams++], oau0);
+	unbind_stream_open(&streams[unbind_num_streams++], oau0, flags);
 	igt_debug("Opened %d OA stream(s)\n", unbind_num_streams);
 
-	unbind_stream_check_live(primary);
+	/*
+	 * A disabled stream produces no OA data, so a reader and a poller stay blocked on it
+	 * until unbind kills the stream
+	 */
+	if (disabled)
+		unbind_waiters_start(primary);
+	else
+		unbind_stream_check_live(primary);
 
 	/* Guard against a wedged unbind/bind */
 	igt_set_timeout(60, "xe unbind timed out (wedged?)");
@@ -3049,6 +3180,9 @@ static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int f
 	igt_reset_timeout();
 	igt_assert_f(ret == 0, "xe unbind failed: %s\n", strerror(-ret));
 
+	if (disabled)
+		unbind_waiters_join();
+
 	for (i = 0; i < unbind_num_streams; i++)
 		unbind_stream_check_dead(&streams[i], "after-unbind");
 
@@ -5568,6 +5702,7 @@ int igt_main_args("b:td", long_options, help_str, opt_handler, NULL)
 		} unbind_variants[] = {
 			{ "close", UNBIND_CLOSE_BEFORE_REBIND },
 			{ "open", 0 },
+			{ "disabled", UNBIND_STREAM_DISABLED },
 		};
 
 		for (int i = 0; i < ARRAY_SIZE(unbind_variants); i++) {
-- 
2.55.0

