Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689E2606A33A
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 09:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RMZMZw6E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D79F10E17B;
	Wed, 23 Dec 2026 09:31:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A51510E3E4
 for <igt-dev@lists.freedesktop.org>; Wed, 23 Dec 2026 09:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798018112; x=1829554112;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DjFpQEfUs7XQ/la439bx133G3/eRmb5eneGJ1PbBnzk=;
 b=RMZMZw6ESNnyWRyOiwNL5uG3qU5aCRpBjavVOVra64mMs0IV5TBe91WT
 j5B5cqS2fGJaHvFewQnHDN3iMMIRaXFGlJ3rHLx/8yOBZGWqnlf/advBP
 4BNSlAUip7GRHke2r1aftkwSBKfb8gnYUA6wAFfJhMqiHlwWHSs/VyKUl
 Q7Kaleo0WmfMDZ5uvKpZh4HVkts1m2yCnbV13ws9t6WGlH6cVkegfMb1V
 rgWzz0rYdYbIWYNuwDGH8KLSSxO1Mr9hRifSdV7fVXCuJz4+7+X9o24vt
 PFCe/ZPB7CWpOFKVmdEkPjxFhuoL4m1wSsDTE5KCWda75LoDwHlIvW6hF A==;
X-CSE-ConnectionGUID: N2o9UzPzSIWTxulnsv9dUA==
X-CSE-MsgGUID: 2wBThIcATHmwRwGo5/3A9A==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7060722"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7060722"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:28:32 -0800
X-CSE-ConnectionGUID: QTR5ujezQdivaym+nifj0w==
X-CSE-MsgGUID: 78WcnSn6T9CooCE1IRpUQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16097786"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:28:29 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: soham.purkait@intel.com, badal.nilawar@intel.com, anshuman.gupta@intel.com,
 mallesh.koujalagi@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v5 2/4] tests/intel/xe_ras: add CPER trace event helpers
Date: Wed, 23 Dec 2026 14:58:05 +0530
Message-Id: <20261223092807.2672026-3-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
References: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tracefs helpers to read and inspect xe_error_cper events, including
CPER event polling, field extraction, and little-endian hex value
parsing.

Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
---
v5:
  - Moved the CPER tests from xe_err_injection.c to xe_ras.c 
  - tracefs_read_trace() now reports read() errors separately from EOF, caps buffer growth at CPER_TRACE_BUF_MAX_SIZE (Soham)
  - Installed the cper_tracing_exit_handler() only once (Soham)
  - wait_for_cper_event() now reads the trace first and sleeps only between polls, and uses strtok_r() instead of strtok() (Soham)
  - parse_cper_event_field() now returns a pointer into the line and takes an optional val_len, removing the static buffer (Soham)
  - hexbuf_to_byte_arr() now returns NULL on allocation failure instead of asserting, accepts only exactly two hex digits per byte (Soham)
  - Added byte_arr_get_le() as helper for byte_arr_get_u16le() and byte_arr_get_u32le() (Soham)
  - Cosmetic changes (Soham)
v4:
  - Added an exit handler for start_cper_tracing() (Soham)
  - Release acquired resources on error paths before asserting on failure (Soham)
  - Match the whole key instead of a partial match in parse_cper_event_field() (Soham)
  - Replace hexbuf_get_byte() with hexbuf_to_byte_arr() to convert the hex string
    to a uint8_t array
  - Added a helper byte_arr_get_u16le() to read 2-bytes from byte array
  - Cosmetic changes (Soham)
v3:
  - Separated get_error_counter() from wait_cper_event() to make tracing more modular
  - Added start_cper_tracing() and stop_cper_tracing() helpers to manage CPER tracing lifecycle
---
 tests/intel/xe_cper.h |   7 +
 tests/intel/xe_ras.c  | 293 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 300 insertions(+)

diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
index 74003eb2d..c3f330915 100644
--- a/tests/intel/xe_cper.h
+++ b/tests/intel/xe_cper.h
@@ -16,4 +16,11 @@
 #define TRACEFS_TRACE_PIPE	TRACEFS_ROOT "/trace_pipe"
 #define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
 
+/* Timeout waiting for a trace event to appear (seconds) */
+#define CPER_EVENT_TIMEOUT_SEC		10
+
+/* Initial trace buffer allocation; doubled on demand up to CPER_TRACE_BUF_MAX_SIZE */
+#define CPER_TRACE_BUF_INIT_SIZE		65536
+#define CPER_TRACE_BUF_MAX_SIZE		(16U * 1024 * 1024)
+
 #endif /* XE_CPER_H */
diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
index 9d634508d..5925ea698 100644
--- a/tests/intel/xe_ras.c
+++ b/tests/intel/xe_ras.c
@@ -3,6 +3,7 @@
  * Copyright © 2026 Intel Corporation
  */
 
+#include <ctype.h>
 #include <errno.h>
 #include <fcntl.h>
 #include <limits.h>
@@ -59,6 +60,10 @@ static struct {
 static char cper_on_query_attr[PATH_MAX];
 static char cper_enable_orig, cper_on_query_orig;
 
+static bool cper_event_enabled, cper_on_query_enabled;
+
+static bool cper_tracing_handler_installed;
+
 static void restore_gpu_health(int sig)
 {
 	if (gpu_health_ctx.sys_fd < 0)
@@ -173,6 +178,19 @@ static void configure_xe_cper_tracefs(bool state)
 	write_attr(XE_CPER_ENABLE, state);
 }
 
+/**
+ * tracefs_clear_trace - wipe the trace ring buffer
+ */
+static void tracefs_clear_trace(void)
+{
+	int fd = open(TRACEFS_TRACE, O_WRONLY | O_TRUNC);
+
+	igt_assert_f(fd >= 0, "Cannot clear trace buffer %s: %s\n", TRACEFS_TRACE,
+		     strerror(errno));
+	close(fd);
+	igt_info("Cleared trace buffer: %s\n", TRACEFS_TRACE);
+}
+
 /**
  * require_cper_tracefs - skip the test if the xe_error_cper trace event is missing
  */
@@ -301,6 +319,281 @@ static void save_cper_attrs(const char *on_query_path)
 	igt_install_exit_handler(restore_cper_attrs);
 }
 
+/**
+ * tracefs_read_trace - read the current trace buffer into a dynamically allocated buffer.
+ * Caller must free() the dynamic memory.
+ */
+static char *tracefs_read_trace(void)
+{
+	size_t trace_buf_size = CPER_TRACE_BUF_INIT_SIZE, trace_used = 0;
+	ssize_t bytes_read;
+	char *trace_buf;
+	int fd;
+
+	fd = open(TRACEFS_TRACE, O_RDONLY);
+	igt_assert_f(fd >= 0, "Cannot open trace file: %s\n", strerror(errno));
+
+	igt_debug("Reading trace buffer: %s\n", TRACEFS_TRACE);
+
+	trace_buf = malloc(trace_buf_size);
+	if (!trace_buf)
+		close(fd);
+	igt_assert_f(trace_buf, "Failed to allocate %zu bytes for trace buffer\n", trace_buf_size);
+
+	do {
+		bytes_read = read(fd, trace_buf + trace_used, trace_buf_size - trace_used - 1);
+		if (bytes_read < 0) {
+			int err = errno;
+
+			free(trace_buf);
+			close(fd);
+			igt_assert_f(false, "Cannot read %s: %s\n", TRACEFS_TRACE, strerror(err));
+		}
+		trace_used += bytes_read;
+
+		/* If the buffer is full, double its capacity up to the limit */
+		if (trace_used >= trace_buf_size - 1) {
+			char *temp_trace_buf;
+
+			if (trace_buf_size >= CPER_TRACE_BUF_MAX_SIZE)
+				break;
+
+			trace_buf_size *= 2;
+			if (trace_buf_size > CPER_TRACE_BUF_MAX_SIZE)
+				trace_buf_size = CPER_TRACE_BUF_MAX_SIZE;
+			temp_trace_buf = realloc(trace_buf, trace_buf_size);
+			if (!temp_trace_buf) {
+				free(trace_buf);
+				close(fd);
+			}
+			igt_assert_f(temp_trace_buf, "Failed to resize trace buffer to %zu bytes\n",
+				     trace_buf_size);
+			trace_buf = temp_trace_buf;
+		}
+	} while (bytes_read > 0);
+
+	if (bytes_read > 0) {
+		free(trace_buf);
+		close(fd);
+		igt_assert_f(false, "Trace buffer %s exceeds %u bytes\n",
+			     TRACEFS_TRACE, CPER_TRACE_BUF_MAX_SIZE);
+	}
+
+	trace_buf[trace_used] = '\0';
+	close(fd);
+	igt_info("Read %zu bytes from trace buffer\n", trace_used);
+	return trace_buf;
+}
+
+/* Exit handler for start_cper_tracing() if the test asserts midway */
+static void cper_tracing_exit_handler(int sig)
+{
+	igt_debug("CPER tracing exit handler called (sig=%d)\n", sig);
+
+	if (cper_on_query_enabled)
+		write_attr(cper_on_query_attr, false);
+	if (cper_event_enabled)
+		configure_xe_cper_tracefs(false);
+}
+
+/**
+ * start_cper_tracing - enable the xe_error_cper trace event and the
+ * cper_on_query sysfs attribute, and clear the trace buffer. Must be
+ * called before query_error_counter() so the resulting CPER dump is captured.
+ */
+static void start_cper_tracing(int drm_fd)
+{
+	if (!cper_tracing_handler_installed) {
+		igt_install_exit_handler(cper_tracing_exit_handler);
+		cper_tracing_handler_installed = true;
+	}
+
+	get_cper_on_query_path(drm_fd, cper_on_query_attr, sizeof(cper_on_query_attr));
+
+	configure_xe_cper_tracefs(true);
+	cper_event_enabled = true;
+	configure_xe_cper_on_query(drm_fd, true);
+	cper_on_query_enabled = true;
+	tracefs_clear_trace();
+}
+
+/**
+ * stop_cper_tracing - disable the cper_on_query sysfs attribute and the
+ * xe_error_cper trace event, and clear the trace buffer.
+ */
+static void stop_cper_tracing(int drm_fd)
+{
+	configure_xe_cper_on_query(drm_fd, false);
+	cper_on_query_enabled = false;
+	configure_xe_cper_tracefs(false);
+	cper_event_enabled = false;
+	tracefs_clear_trace();
+}
+
+/**
+ * wait_for_cper_event - wait up to CPER_EVENT_TIMEOUT_SEC for an
+ * xe_error_cper line to appear in the trace buffer. Caller must have
+ * already called start_cper_tracing() and get_counter().
+ * Returns a malloc'd copy of the matching trace line, or NULL.
+ * Caller must free()
+ */
+static char *wait_for_cper_event(void)
+{
+	char *trace_buf, *trace_line, *saveptr, *match = NULL;
+	int elapsed;
+
+	/* Poll the trace buffer until xe_error_cper appears or timeout */
+	for (elapsed = 0; ; elapsed++) {
+		trace_buf = tracefs_read_trace();
+
+		/* Walk lines looking for "xe_error_cper:" */
+		for (trace_line = strtok_r(trace_buf, "\n", &saveptr); trace_line;
+		     trace_line = strtok_r(NULL, "\n", &saveptr)) {
+			if (strstr(trace_line, "xe_error_cper:")) {
+				match = strdup(trace_line);
+				if (!match)
+					free(trace_buf);
+				igt_assert_f(match, "Failed to duplicate xe_error_cper trace line\n");
+				break;
+			}
+		}
+		free(trace_buf);
+
+		if (match || elapsed >= CPER_EVENT_TIMEOUT_SEC)
+			break;
+
+		sleep(1);
+	}
+
+	if (!match)
+		igt_debug("Timed out after %d secs waiting for xe_error_cper event\n", elapsed);
+
+	return match;
+}
+
+/**
+ * parse_cper_event_field - find a "key=value" token in a trace line.
+ * @line: trace line to search
+ * @key: field name, without the trailing '='
+ * @val_len: if not NULL, receives the length of the value
+ *
+ * Returns a pointer to the value inside @line (not NUL-terminated at the
+ * end of the value, except for "cper_raw"), or NULL if the field is not
+ * found. "cper_raw" spans the rest of the line, so its value ends at the
+ * end of @line.
+ */
+static const char *parse_cper_event_field(const char *line, const char *key,
+					  size_t *val_len)
+{
+	const char *field_pos = line;
+	bool key_seen = false;
+	size_t key_len;
+
+	key_len = strlen(key);
+
+	/* Match the whole token " key=" so "cper" does not match inside "cper_len" */
+	while ((field_pos = strstr(field_pos, key))) {
+		key_seen = true;
+		if ((field_pos == line || field_pos[-1] == ' ') && field_pos[key_len] == '=')
+			break;
+		field_pos += key_len;
+	}
+	if (!field_pos) {
+		igt_debug("Field '%s' %s in trace line\n", key,
+			  key_seen ? "present but not a complete 'key=' token" : "not found");
+		return NULL;
+	}
+	field_pos += key_len + 1;
+
+	if (val_len)
+		*val_len = !strcmp(key, "cper_raw") ? strlen(field_pos) :
+						      strcspn(field_pos, " \t\n");
+
+	return field_pos;
+}
+
+/**
+ * hexbuf_to_byte_arr - convert a hexbuf ("xx xx xx ..." hex string, e.g. the
+ * cper_raw field) into a malloc'd byte array.
+ * @hexbuf: NUL-terminated string of space-separated hex bytes
+ * @len: receives the number of bytes parsed
+ *
+ * Parsing stops at the first non-hex token. Returns NULL on a malformed hex
+ * byte or allocation failure. Caller must free() the array.
+ */
+static uint8_t *hexbuf_to_byte_arr(const char *hexbuf, size_t *len)
+{
+	const char *hex_pos = hexbuf;
+	uint8_t *byte_arr;
+	size_t max_len;
+
+	/* each byte is exactly two hex digits */
+	max_len = strlen(hexbuf) / 2 + 1;
+	byte_arr = malloc(max_len);
+	if (!byte_arr)
+		return NULL;
+
+	*len = 0;
+	while (*len < max_len) {
+		while (*hex_pos == ' ')
+			hex_pos++;
+		if (!isxdigit((unsigned char)hex_pos[0])) {
+			if (*hex_pos && *hex_pos != '\n')
+				igt_debug("Ignoring trailing data after %zu bytes: \"%s\"\n",
+					  *len, hex_pos);
+			break;
+		}
+		if (!isxdigit((unsigned char)hex_pos[1]) ||
+		    (hex_pos[2] && !isspace((unsigned char)hex_pos[2]))) {
+			igt_warn("Malformed hex byte %zu in cper_raw\n", *len);
+			free(byte_arr);
+			return NULL;
+		}
+		byte_arr[(*len)++] = strtoul(hex_pos, NULL, 16);
+		hex_pos += 2;
+	}
+
+	return byte_arr;
+}
+
+/**
+ * byte_arr_get_le - read a little-endian value from a byte array.
+ * @byte_arr: byte array to read from
+ * @len: size of @byte_arr in bytes
+ * @offset: offset of the first byte to read
+ * @size: number of bytes to read, at most 4
+ */
+static uint32_t byte_arr_get_le(const uint8_t *byte_arr, size_t len, size_t offset,
+				size_t size)
+{
+	uint32_t word_val = 0;
+	size_t i;
+
+	igt_assert_f(offset <= len && len - offset >= size,
+		     "%zu-byte read at offset %zu exceeds %zu bytes\n", size, offset, len);
+
+	for (i = 0; i < size; i++)
+		word_val |= (uint32_t)byte_arr[offset + i] << (8 * i);
+
+	return word_val;
+}
+
+/**
+ * byte_arr_get_u16le - read a 2-byte little-endian u16 from a byte array starting at offset.
+ */
+static uint16_t byte_arr_get_u16le(const uint8_t *byte_arr, size_t len, size_t offset)
+{
+	return byte_arr_get_le(byte_arr, len, offset, 2);
+}
+
+/**
+ * byte_arr_get_u32le - read a 4-byte little-endian u32 from a byte array starting at offset.
+ */
+static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t offset)
+{
+	return byte_arr_get_le(byte_arr, len, offset, 4);
+}
+
 /**
  * SUBTEST: cper_validate_tracefs_event
  * Description: Validate the xe_error_cper tracefs event format and its
-- 
2.34.1

