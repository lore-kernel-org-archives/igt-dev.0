Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED0A606A32F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=To22NSU5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA48910FB8B;
	Wed, 16 Dec 2026 10:38:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B79810FB8B
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797417326; x=1828953326;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=t7qZo8ki/OysuRKT2VdZSWcWmGgVaxlwK+O72X8LTz0=;
 b=To22NSU5RbS49P48DGNvdiPzICuSXbHNSBmsjlafq3v8eSVS51ScEi2l
 tf+b3FjZ/0axgIjuF5u4KPyztwJ8yHs/PwwTz6HmoX0784WuhuLpEixjg
 breN9/p/K4EQ6dURZl14bBkk1QXmFJsURI+bXmjUpPfJJSSTHNaGHKEEy
 R5sReWRsKL2f73jWf87I6noA1QUGkWAEUbzpVrH9+K4Plc1bxd59h4jKL
 QYtDFwD3uhFPT0ldkyTT8ukReH5rFz4SOEqJxTgYcnqBllg3DD1mWuHoW
 88vC/VhI5bJPiSQIrQQ+sTlAu00zi208TfAjNOIjfJooZJ1VSmhjoLQx0 w==;
X-CSE-ConnectionGUID: IbOMc1duSHO4IaHA/02bfQ==
X-CSE-MsgGUID: l2DHNZynQEWuOf69lplETg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6415567"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6415567"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:35:26 -0800
X-CSE-ConnectionGUID: WwmVmh1JTX+1tl9cDGh9pQ==
X-CSE-MsgGUID: kNYTa8pfQnaVREoIhkrhPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17101537"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:35:23 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: soham.purkait@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 anshuman.gupta@intel.com, raag.jadav@intel.com,
 mallesh.koujalagi@intel.com, sk.anirban@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v4 2/4] tests/intel/xe_err_injection: add CPER trace event
 helpers
Date: Wed, 16 Dec 2026 16:04:58 +0530
Message-Id: <20261216103500.2583912-3-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216103500.2583912-1-ravi.kishore.koppuravuri@intel.com>
References: <20261216103500.2583912-1-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 tests/intel/xe_cper.h          |   9 ++
 tests/intel/xe_err_injection.c | 237 +++++++++++++++++++++++++++++++++
 2 files changed, 246 insertions(+)

diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
index 74003eb2d..3ab780611 100644
--- a/tests/intel/xe_cper.h
+++ b/tests/intel/xe_cper.h
@@ -16,4 +16,13 @@
 #define TRACEFS_TRACE_PIPE	TRACEFS_ROOT "/trace_pipe"
 #define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
 
+/* Timeout waiting for a trace event to appear (seconds) */
+#define CPER_EVENT_TIMEOUT_SEC		10
+
+/* Initial trace buffer allocation; doubled on demand */
+#define TRACE_BUF_INIT_SIZE		65536
+
+/* Max size of a parsed trace event field value, including '\0' */
+#define CPER_FIELD_VAL_SIZE		512
+
 #endif /* XE_CPER_H */
diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
index 8ccfc476f..c00b06a21 100644
--- a/tests/intel/xe_err_injection.c
+++ b/tests/intel/xe_err_injection.c
@@ -649,6 +649,243 @@ static void assert_attr_value(const char *path, char expected)
 	igt_assert_f(val == expected, "%s: expected '%c', got '%c'\n", path, expected, val);
 }
 
+/**
+ * tracefs_read_trace - read the current trace buffer into a dynamically allocated buffer.
+ * Caller must free() the dynamic memory.
+ */
+static char *tracefs_read_trace(void)
+{
+	size_t trace_buf_size = TRACE_BUF_INIT_SIZE, trace_used = 0;
+	ssize_t bytes_read;
+	char *trace_buf;
+	int fd;
+
+	fd = open(TRACEFS_TRACE, O_RDONLY);
+	igt_assert_f(fd >= 0, "Cannot open trace file: %s\n", strerror(errno));
+
+	igt_debug("Reading trace buffer: %s\n", TRACEFS_TRACE);
+
+	/* trace file size is not known ahead of time; read in chunks */
+	trace_buf = malloc(trace_buf_size);
+	if (!trace_buf)
+		close(fd);
+	igt_assert_f(trace_buf, "Failed to allocate %zu bytes for trace buffer\n", trace_buf_size);
+
+	while (1) {
+		bytes_read = read(fd, trace_buf + trace_used, trace_buf_size - trace_used - 1);
+		if (bytes_read <= 0)
+			break;
+		trace_used += bytes_read;
+
+		/* If the buffer is full, double its capacity */
+		if (trace_used >= trace_buf_size - 1) {
+			char *temp_trace_buf;
+
+			trace_buf_size *= 2;
+			temp_trace_buf = realloc(trace_buf, trace_buf_size);
+			if (!temp_trace_buf) {
+				free(trace_buf);
+				close(fd);
+			}
+			igt_assert_f(temp_trace_buf, "Failed to resize trace buffer to %zu bytes\n",
+				     trace_buf_size);
+			trace_buf = temp_trace_buf;
+		}
+	}
+	trace_buf[trace_used] = '\0';
+	close(fd);
+	igt_info("Read %zu bytes from trace buffer\n", trace_used);
+	return trace_buf;
+}
+
+static int cper_drm_fd = -1;
+static bool cper_event_enabled, cper_on_query_enabled;
+
+/* Exit handler for start_cper_tracing() if the test asserts midway */
+static void cper_tracing_exit_handler(int sig)
+{
+	igt_debug("CPER tracing exit handler called (sig=%d)\n", sig);
+
+	if (cper_on_query_enabled)
+		configure_xe_cper_on_query(cper_drm_fd, false);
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
+	igt_install_exit_handler(cper_tracing_exit_handler);
+	cper_drm_fd = drm_fd;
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
+	char *trace_buf, *trace_line, *match = NULL;
+	int elapsed = 0;
+
+	/* Poll the trace buffer until xe_error_cper appears or timeout */
+	do {
+		sleep(1);
+		elapsed++;
+		trace_buf = tracefs_read_trace();
+
+		/* Walk lines looking for "xe_error_cper:" */
+		for (trace_line = strtok(trace_buf, "\n"); trace_line;
+		     trace_line = strtok(NULL, "\n")) {
+			if (strstr(trace_line, "xe_error_cper:")) {
+				match = strdup(trace_line);
+				if (!match)
+					free(trace_buf);
+				igt_assert_f(match, "Failed to duplicate xe_error_cper trace line\n");
+				break;
+			}
+		}
+		free(trace_buf);
+	} while (!match && elapsed < CPER_EVENT_TIMEOUT_SEC);
+
+	if (!match)
+		igt_debug("Timed out after %d secs waiting for xe_error_cper event\n", elapsed);
+
+	return match;
+}
+
+/**
+ * parse_cper_event_field - extract a "key=value" token from a trace line.
+ * Returns a pointer into a static buffer; valid until the next call. Values
+ * longer than CPER_FIELD_VAL_SIZE - 1 are truncated with a warning. The
+ * exception is "cper_raw": it spans the rest of the line, so a pointer into
+ * @line is returned instead of a copy.
+ */
+static const char *parse_cper_event_field(const char *line, const char *key)
+{
+	static char field_val[CPER_FIELD_VAL_SIZE];
+	const char *field_pos = line;
+	size_t key_len, val_len;
+	bool key_seen = false;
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
+	if (!strcmp(key, "cper_raw"))
+		return field_pos;
+
+	val_len = strcspn(field_pos, " \t\n");
+
+	if (val_len >= sizeof(field_val)) {
+		igt_warn("Value of '%s' is %zu bytes, truncating to %zu\n",
+			 key, val_len, sizeof(field_val) - 1);
+		val_len = sizeof(field_val) - 1;
+	}
+	memcpy(field_val, field_pos, val_len);
+	field_val[val_len] = '\0';
+	return field_val;
+}
+
+/**
+ * hexbuf_to_byte_arr - convert a hexbuf ("xx xx xx ..." hex string, e.g. the
+ * cper_raw field) into a malloc'd byte array. Parsing stops at the first
+ * non-hex token and the byte count is stored in @len. Returns NULL on a
+ * malformed hex byte. Caller must free() the array.
+ */
+static uint8_t *hexbuf_to_byte_arr(const char *hexbuf, size_t *len)
+{
+	const char *hex_pos = hexbuf;
+	unsigned long byte_val;
+	uint8_t *byte_arr;
+	char *hex_end;
+
+	/* each byte needs at least two hex digits */
+	byte_arr = malloc(strlen(hexbuf) / 2 + 1);
+	igt_assert_f(byte_arr, "Failed to allocate byte array for hexbuf\n");
+
+	*len = 0;
+	while (1) {
+		while (*hex_pos == ' ')
+			hex_pos++;
+		byte_val = strtoul(hex_pos, &hex_end, 16);
+		if (hex_end == hex_pos)
+			break;
+		if (hex_end - hex_pos > 2) {
+			igt_warn("Malformed hex byte %zu in cper_raw\n", *len);
+			free(byte_arr);
+			return NULL;
+		}
+		byte_arr[(*len)++] = byte_val;
+		hex_pos = hex_end;
+	}
+
+	return byte_arr;
+}
+
+/**
+ * byte_arr_get_u16le - read a 2-byte little-endian u16 from a byte array starting at offset.
+ */
+static uint16_t byte_arr_get_u16le(const uint8_t *byte_arr, size_t len, size_t offset)
+{
+	igt_assert_f(offset + 2 <= len, "u16 read at offset %zu exceeds %zu bytes\n", offset, len);
+
+	return byte_arr[offset] | (byte_arr[offset + 1] << 8);
+}
+
+/**
+ * byte_arr_get_u32le - read a 4-byte little-endian u32 from a byte array starting at offset.
+ */
+static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t offset)
+{
+	uint32_t word_val = 0;
+	int i;
+
+	igt_assert_f(offset + 4 <= len, "u32 read at offset %zu exceeds %zu bytes\n", offset, len);
+
+	for (i = 0; i < 4; i++)
+		word_val |= (uint32_t)byte_arr[offset + i] << (8 * i);
+	return word_val;
+}
+
 /**
  * SUBTEST: cper_validate_tracefs_event
  * Description: Verify that the xe_error_cper tracefs event exists, that its
-- 
2.34.1

