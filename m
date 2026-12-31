Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B799606A683
	for <igt-dev@archiver.kernel.org>; Thu, 31 Dec 2026 05:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KFRIpDBT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1280B10E03C;
	Thu, 31 Dec 2026 05:52:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8C4C10F212
 for <igt-dev@lists.freedesktop.org>; Thu, 31 Dec 2026 05:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798696074; x=1830232074;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=W94WLItIBV/tcub/ruzML3uaq7rfU0xEAgHrcFBRIgI=;
 b=KFRIpDBTophUyAgAClFHS2zcc+a3uu9c/D5PXja+dnNIafkRsqM3jAHQ
 clcEtqKJpOhJcPI2PWEPh0cCknGtCEcggGT77EFfFYfuTP31yZ5oljXYA
 guL2wsQJM47Il4MgS47aGmvNO/v6/wpsb4DDguvr0amVmW+GHNqKV728I
 MvEk4YcrtagrOry5x/BHgr3t4BtWsQP/IzH6VGyE3WDG/jBKOz/Pat8e8
 j0OKnXi268ywo0u8HhV2TwWGZW1vHN5mmx2vLDv11XMFh+kh+YmEsyeN/
 OgvBFtGeDHz0CkvIDW/4Gy1IN23ZA4E8ImedJq+e1gSz3aFFdrPccAiUR Q==;
X-CSE-ConnectionGUID: 1a7/yGXKS5igffq/Ti7lgQ==
X-CSE-MsgGUID: sEOH9Q4oRsuuvLMKKb6A4A==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522813"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522813"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 21:47:54 -0800
X-CSE-ConnectionGUID: 6CvkDJ3/R7+mIKgu1isWOA==
X-CSE-MsgGUID: aNhAuaI/RuWf8fqvSZ6PbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20584069"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 21:47:51 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: soham.purkait@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 anshuman.gupta@intel.com, raag.jadav@intel.com,
 mallesh.koujalagi@intel.com, sk.anirban@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v7 2/4] tests/intel/xe_ras: add CPER trace event helpers
Date: Thu, 31 Dec 2026 11:17:18 +0530
Message-Id: <20261231054720.170011-3-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231054720.170011-1-ravi.kishore.koppuravuri@intel.com>
References: <20261231054720.170011-1-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tracefs helpers to read and inspect XE_CPER_EVENT_NAME events,
including CPER event polling, field extraction, and little-endian
hex value parsing.

Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
---
v7:
  - hexbuf_to_byte_arr() reports malformed input and allocation failure separately (Soham)
  - start_cper_tracing() takes the cper_on_query path instead of rebuilding it (Soham)
  - Cosmetic changes (Soham)
v6:
  - Combine the CPER exit handlers into one (Soham)
  - Restore the original CPER attribute values when tracing stops
  - Cosmetic changes (Soham)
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
 tests/intel/xe_cper.h |   8 ++
 tests/intel/xe_ras.c  | 248 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 256 insertions(+)

diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
index af4cf4d9c..c7d3fc09d 100644
--- a/tests/intel/xe_cper.h
+++ b/tests/intel/xe_cper.h
@@ -14,5 +14,13 @@
 #define XE_CPER_EVENT_DIR	TRACEFS_ROOT "/events/xe/" XE_CPER_EVENT_NAME
 #define XE_CPER_ENABLE		XE_CPER_EVENT_DIR "/enable"
 #define XE_CPER_FORMAT		XE_CPER_EVENT_DIR "/format"
+#define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
+
+/* Timeout waiting for a trace event to appear (seconds) */
+#define CPER_EVENT_TIMEOUT_SEC		10
+
+/* Initial trace buffer allocation; doubled on demand up to CPER_TRACE_BUF_MAX_SIZE */
+#define CPER_TRACE_BUF_INIT_SIZE	65536
+#define CPER_TRACE_BUF_MAX_SIZE		(16U * 1024 * 1024)
 
 #endif /* XE_CPER_H */
diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
index 6a98c81df..bce570026 100644
--- a/tests/intel/xe_ras.c
+++ b/tests/intel/xe_ras.c
@@ -3,6 +3,7 @@
  * Copyright © 2026 Intel Corporation
  */
 
+#include <ctype.h>
 #include <errno.h>
 #include <fcntl.h>
 #include <limits.h>
@@ -172,6 +173,19 @@ static void write_attr(const char *path, bool state)
 	igt_info("%s: %s\n", path, state ? "enabled" : "disabled");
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
  * get_cper_on_query_path - build the sysfs path of the device's cper_on_query attribute
  * @drm_fd: DRM device fd
@@ -317,6 +331,240 @@ static void save_cper_attrs(const char *on_query_path)
 	}
 }
 
+/**
+ * tracefs_read_trace - read the current trace buffer into a dynamically allocated buffer.
+ * Caller must free() the dynamic memory.
+ */
+static char *tracefs_read_trace(void)
+{
+	size_t trace_buf_size = CPER_TRACE_BUF_INIT_SIZE, trace_used = 0;
+	char *trace_buf, *temp_trace_buf;
+	ssize_t bytes_read;
+	int fd, err = 0;
+
+	fd = open(TRACEFS_TRACE, O_RDONLY);
+	igt_assert_f(fd >= 0, "Cannot open trace file: %s\n", strerror(errno));
+
+	igt_debug("Reading trace buffer: %s\n", TRACEFS_TRACE);
+
+	trace_buf = malloc(trace_buf_size);
+	if (!trace_buf) {
+		err = -ENOMEM;
+		goto out;
+	}
+
+	do {
+		bytes_read = read(fd, trace_buf + trace_used, trace_buf_size - trace_used - 1);
+		if (bytes_read < 0) {
+			err = -errno;
+			goto out;
+		}
+		trace_used += bytes_read;
+
+		/* If the buffer is full, double its capacity up to the limit */
+		if (trace_used >= trace_buf_size - 1) {
+			if (trace_buf_size >= CPER_TRACE_BUF_MAX_SIZE) {
+				err = -EFBIG;
+				goto out;
+			}
+
+			trace_buf_size *= 2;
+			if (trace_buf_size > CPER_TRACE_BUF_MAX_SIZE)
+				trace_buf_size = CPER_TRACE_BUF_MAX_SIZE;
+			temp_trace_buf = realloc(trace_buf, trace_buf_size);
+			if (!temp_trace_buf) {
+				err = -ENOMEM;
+				goto out;
+			}
+			trace_buf = temp_trace_buf;
+		}
+	} while (bytes_read > 0);
+
+out:
+	close(fd);
+	if (err)
+		free(trace_buf);
+	igt_assert_f(!err, "Cannot read %s (buffer %zu bytes, limit %u bytes): %s\n",
+		     TRACEFS_TRACE, trace_buf_size, CPER_TRACE_BUF_MAX_SIZE, strerror(-err));
+
+	trace_buf[trace_used] = '\0';
+	igt_info("Read %zu bytes from trace buffer\n", trace_used);
+	return trace_buf;
+}
+
+/**
+ * start_cper_tracing - enable the xe_error_cper trace event and the
+ * cper_on_query sysfs attribute, and clear the trace buffer. Must be
+ * called before get_error_counter() so the resulting CPER dump is captured.
+ * @on_query_path: path of the device's cper_on_query attribute
+ */
+static void start_cper_tracing(const char *on_query_path)
+{
+	save_cper_attrs(on_query_path);
+
+	write_attr(XE_CPER_ENABLE, true);
+	write_attr(on_query_path, true);
+	tracefs_clear_trace();
+}
+
+/**
+ * stop_cper_tracing - restore the cper_on_query sysfs attribute and the
+ * xe_error_cper trace event, and clear the trace buffer.
+ */
+static void stop_cper_tracing(void)
+{
+	restore_cper_attrs(0);
+	tracefs_clear_trace();
+}
+
+/**
+ * wait_for_cper_event - wait up to CPER_EVENT_TIMEOUT_SEC for an
+ * xe_error_cper line to appear in the trace buffer. Caller must have
+ * already called start_cper_tracing() and get_error_counter().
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
+		/* Walk lines looking for the event name followed by ':' */
+		for (trace_line = strtok_r(trace_buf, "\n", &saveptr); trace_line;
+		     trace_line = strtok_r(NULL, "\n", &saveptr)) {
+			if (strstr(trace_line, XE_CPER_EVENT_NAME ":")) {
+				match = strdup(trace_line);
+				if (!match)
+					free(trace_buf);
+				igt_assert_f(match,
+					     "Failed to duplicate " XE_CPER_EVENT_NAME " trace line\n");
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
+		igt_debug("Timed out after %d secs waiting for " XE_CPER_EVENT_NAME " event\n",
+			  elapsed);
+
+	return match;
+}
+
+/**
+ * parse_cper_event_field - find a "key=value" token in a trace line.
+ * @line: trace line to search
+ * @key: field name, without the trailing '='
+ *
+ * Returns a pointer to the text after "key=" inside @line, or NULL if the
+ * field is not found. The value is not delimited, so it runs to the end of
+ * @line; only use this for the last field of the line (cper_raw).
+ */
+static const char *parse_cper_event_field(const char *line, const char *key)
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
+
+	return field_pos + key_len + 1;
+}
+
+/**
+ * hexbuf_to_byte_arr - convert a hexbuf ("xx xx xx ..." hex string, e.g. the
+ * cper_raw field) into a malloc'd byte array.
+ * @hexbuf: NUL-terminated string of whitespace-separated hex bytes
+ * @byte_arr: receives the malloc'd array on success, NULL on failure
+ * @byte_count: receives the number of bytes parsed
+ *
+ * Returns 0 on success, -EINVAL on any token that is not exactly two hex
+ * digits, or -ENOMEM on allocation failure. Caller must free() the array.
+ */
+static int hexbuf_to_byte_arr(const char *hexbuf, uint8_t **byte_arr, size_t *byte_count)
+{
+	const char *hex_pos = hexbuf;
+	uint8_t *parsed_bytes;
+	size_t max_len;
+
+	*byte_arr = NULL;
+
+	/* each byte is exactly two hex digits */
+	max_len = strlen(hexbuf) / 2 + 1;
+	parsed_bytes = malloc(max_len);
+	if (!parsed_bytes)
+		return -ENOMEM;
+
+	*byte_count = 0;
+	while (*byte_count < max_len) {
+		while (isspace((unsigned char)*hex_pos))
+			hex_pos++;
+		if (!*hex_pos)
+			break;
+		if (!isxdigit((unsigned char)hex_pos[0]) ||
+		    !isxdigit((unsigned char)hex_pos[1]) ||
+		    (hex_pos[2] && !isspace((unsigned char)hex_pos[2]))) {
+			igt_warn("Malformed hex byte %zu in cper_raw: \"%s\"\n",
+				 *byte_count, hex_pos);
+			free(parsed_bytes);
+			return -EINVAL;
+		}
+		parsed_bytes[(*byte_count)++] = strtoul(hex_pos, NULL, 16);
+		hex_pos += 2;
+	}
+
+	*byte_arr = parsed_bytes;
+
+	return 0;
+}
+
+/**
+ * byte_arr_get_le - read a little-endian value from a byte array.
+ * @byte_arr: byte array to read from
+ * @byte_arr_len: size of @byte_arr in bytes
+ * @offset: offset of the first byte to read
+ * @size: number of bytes to read, at most 4
+ */
+static uint32_t byte_arr_get_le(const uint8_t *byte_arr, size_t byte_arr_len, size_t offset,
+				size_t size)
+{
+	uint32_t word_val = 0;
+	size_t i;
+
+	igt_assert_f(size <= sizeof(word_val), "%zu-byte read exceeds %zu-byte result\n",
+		     size, sizeof(word_val));
+	igt_assert_f(offset <= byte_arr_len && byte_arr_len - offset >= size,
+		     "%zu-byte read at offset %zu exceeds %zu bytes\n", size, offset,
+		     byte_arr_len);
+
+	for (i = 0; i < size; i++)
+		word_val |= (uint32_t)byte_arr[offset + i] << (8 * i);
+
+	return word_val;
+}
+
 /**
  * SUBTEST: cper-validate-tracefs-event
  * Description: Validate the xe_error_cper event format and toggles
-- 
2.34.1

