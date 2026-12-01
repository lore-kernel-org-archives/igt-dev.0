Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5721C606A337
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 17:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RFaRb7yY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 042B410E36A;
	Tue,  1 Dec 2026 17:19:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0033210FB28
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 17:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796145462; x=1827681462;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ThfNolRjDukeuVc+MHCo0nJ9Kdi8o3HH7D7fmhtzp2k=;
 b=RFaRb7yYAYx2zr6fJv/jtpLDqE+Ag1OP4NuvERylsqwUSLeagRTOQ18y
 EWjjYyVS8GK68fnFO23enZkbXNfATH0pNjA49/nUZX937OzFz54cYaXVh
 e0S+rMDL+/jPheQ0x/nZvrqWBqFwg0nnXwLPR15RcxOO/5okxazdA6EiY
 cgOBPOdA+CHStRkXuMum2eCNlaohQVY3OtEee3OcnQ30/SDAVDxGsWOqo
 CeP+RN4jmGjuQY90jJTohPa7I6ngzJ4eLnmLAz8mUeo0QRYKXQGw97TgT
 INIEgGukTFEZcntdf4+pFWnCezwKj4gvHov4mOa3YH38ULDQDlOJwSE8E A==;
X-CSE-ConnectionGUID: 0jaPVtUdTVmX+7+kp222qQ==
X-CSE-MsgGUID: enyZ6ZxZQPmhfPDTNZpxjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4950977"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4950977"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:17:42 -0800
X-CSE-ConnectionGUID: RGTrQk8kR/S6Rc3C+SxmEA==
X-CSE-MsgGUID: wGuZNT3/QiuG0ZMfzALjkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13113730"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.6])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:17:40 -0800
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Subject: [PATCH i-g-t v3 3/3] runner/resultgen: Create cmd with test execution
 command
Date: Tue,  1 Dec 2026 18:17:18 +0100
Message-ID: <20261201171719.69166-4-kamil.konieczny@linux.intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201171719.69166-1-kamil.konieczny@linux.intel.com>
References: <20261201171719.69166-1-kamil.konieczny@linux.intel.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Create a command used to execute a test in results. This will
make a record for tests or tests with subtest. Example:

"igt@gem_basic@create-close": {
...
"dmesg": "<6> [5881.864451] [IGT] gem_basic: executing[cut]",
"cmd": "/home/igt/igt/build/tests/gem_basic --run-subtest create-close"
},
"igt@kms_sysfs_edid_timing": {
...
"cmd": "/home/igt/igt/build/tests/kms_sysfs_edid_timing"
},

Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
---
 runner/resultgen.c | 112 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)

diff --git a/runner/resultgen.c b/runner/resultgen.c
index 94cdd0e2e..a3cf692f1 100644
--- a/runner/resultgen.c
+++ b/runner/resultgen.c
@@ -1219,6 +1219,115 @@ static int ftw_attachments_list(const char *fpath, const struct stat *sb,
 	return 0;
 }
 
+static bool fill_from_cmd(int fd, const char *key, struct json_t *tests)
+{
+	char *buf, *bufend, *s, *t;
+	char *nullchr;
+	struct stat statbuf;
+	char binary[128];
+	char subtest[128];
+	char piglit_name[256];
+	struct json_t *current_test = NULL;
+
+	if (fstat(fd, &statbuf))
+		return false;
+
+	if (statbuf.st_size == 0)
+		return true; /* File cmd.txt empty */
+
+	buf = mmap(NULL, statbuf.st_size, PROT_READ, MAP_SHARED, fd, 0);
+	if (buf == MAP_FAILED)
+		return false;
+
+	/* Avoid null characters. */
+	if ((nullchr = memchr(buf, '\0', statbuf.st_size)) != NULL)
+		bufend = nullchr;
+	else
+		bufend = buf + statbuf.st_size;
+
+	if (buf == bufend)
+		goto end_cmd;
+
+	s = buf;
+	/* find binary name */
+	t = memchr(s, ' ', bufend - s);
+	if (t) {
+		size_t len = t - s;
+
+		if (len >= sizeof(binary))
+			goto end_cmd;
+
+		memcpy(binary, s, len);
+		binary[len] = 0;
+		s = t;
+	} else {
+		goto end_cmd;
+	}
+
+	/* find subtest name, if any */
+	subtest[0] = 0;
+	piglit_name[0] = 0;
+	t = memchr(s, '(', bufend - s);
+	if (t) {
+		s = t + 1;
+		t = memchr(s, ')', bufend - s);
+		if (t && *s != ')') {
+			size_t len = t - s;
+
+			if (len >= sizeof(subtest))
+				goto end_cmd;
+
+			memcpy(subtest, s, len);
+			subtest[len] = 0;
+			s = t + 1;
+			/* cut off dynamic sub-subtest */
+			t = strchr(subtest, '@');
+			if (t)
+				*t = 0;
+		}
+	}
+
+	if (subtest[0])
+		generate_piglit_name(binary, subtest, piglit_name, sizeof(piglit_name));
+	else
+		generate_piglit_name(binary, NULL, piglit_name, sizeof(piglit_name));
+
+	/* find execution command */
+	t = memchr(s, ' ', bufend - s);
+	while (t) {
+		size_t len = bufend - t;
+		static const char *cmd = " cmd: ";
+		static const size_t clen = strlen(" cmd: ");
+
+		if (len > 6 && !memcmp(t, cmd, clen)) {
+			s = t + clen;
+			break;
+		}
+
+		++t;
+		t = memchr(t, ' ', bufend - t);
+	}
+
+	if (!t)
+		goto end_cmd;
+
+	if (*s == ' ')
+		s++;
+
+	t = memchr(s, '\n', bufend - s);
+	if (t && t != s)
+		bufend = t;
+
+	/* add key: "exec string" to results */
+	current_test = get_or_create_json_object(tests, piglit_name);
+	json_object_set_new(current_test, key, escaped_json_stringn(s, bufend - s));
+
+end_cmd:
+	munmap(buf, statbuf.st_size);
+
+	return true;
+}
+
 static bool fill_from_attachments(int idirfd, struct json_t *tests)
 {
 	char attname[32];
@@ -2337,6 +2446,9 @@ static bool parse_test_directory(int dirfd,
 		fprintf(stderr, "Error parsing output files (dmesg.txt)\n");
 	}
 
+	if (!fill_from_cmd(fds[_F_CMD], "cmd", results->tests))
+		fprintf(stderr, "Error parsing cmd file (cmd.txt)\n");
+
 	if (!fill_from_attachments(dirfd, results->tests))
 		fprintf(stderr, "Error parsing attachments directory\n");
 
-- 
2.55.0

