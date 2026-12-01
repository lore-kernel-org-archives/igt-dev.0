Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB99606A322
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 17:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pf340pgW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E69210E36A;
	Tue,  1 Dec 2026 17:20:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B25EB10E9E7
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 17:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796145458; x=1827681458;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=W83SFXEklSeekUO3PAzhEIBADUKpA3ugUC2Fc7bmBy8=;
 b=Pf340pgWhq+rimyxEbIFcmBkdUV+yjcE6r9jKpia3nSAxx7xbrEoTTav
 ykkLrKAkcdt2kpJNxCCBCHVV7Ssr/gPXjWutgCfAq/pW4hXPZ79WZDZIk
 Dx/+xf+RQaolEltToI4AWNjEWBfD6nLdP41/5KL2g6HQfXOZSHeTuJc5d
 X9QDRrBwJ4WICemFxIJ2OpCOz+cIFDuJLR+7dnqLaijS6buYkEj9NrS14
 MbmpxVJ8pvD6TN96pT0tNuKNQNHGtl0A+QqLqpX9SSFnw64wfszIOone0
 13Lk3i0Nd/Wc6wFwfTTwX/fH6LKty/wYhcED/UJ9zELGoUP2ptKHck4Xc g==;
X-CSE-ConnectionGUID: MG0rxG3lRgmlQs+ajkUr1Q==
X-CSE-MsgGUID: ln6vfmu0Q4COMp6M1K2qhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4924125"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4924125"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:17:38 -0800
X-CSE-ConnectionGUID: 4yNLp8PiTWKHg+OpepPsUA==
X-CSE-MsgGUID: IQhUZzv/TCybWXgbKcUKFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13160992"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.6])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:17:36 -0800
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Subject: [PATCH i-g-t v3 2/3] runner/executor: Create cmd.txt with command
 used for test exec
Date: Tue,  1 Dec 2026 18:17:17 +0100
Message-ID: <20261201171719.69166-3-kamil.konieczny@linux.intel.com>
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

Create cmd.txt in test dir so it could be added to results. Also
print a command line used for executing a test, when the log
level is normal or above.

v2: move constructing exec command string to separate function
    (Gustavo)
v3: Create cmd.txt with used command (Kamil)

Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
---
 runner/executor.c | 89 ++++++++++++++++++++++++++++++++++++++++-------
 runner/executor.h |  1 +
 2 files changed, 77 insertions(+), 13 deletions(-)

diff --git a/runner/executor.c b/runner/executor.c
index 5bd95b929..aefa19cc5 100644
--- a/runner/executor.c
+++ b/runner/executor.c
@@ -546,6 +546,7 @@ static const char *filenames[_F_LAST] = {
 	[_F_ERR] = "err.txt",
 	[_F_DMESG] = "dmesg.txt",
 	[_F_SOCKET] = "comms",
+	[_F_CMD] = "cmd.txt",
 };
 
 static int open_at_end(int dirfd, const char *name)
@@ -1626,6 +1627,49 @@ static void free_test_command(struct igt_vec *arg_vec)
 	igt_vec_fini(arg_vec);
 }
 
+static char *entry_exec_cmd(struct igt_vec *arg_vec)
+{
+	char *m, *n;
+	int mlen, s_len, vec_len;
+
+	mlen = 4096;
+	m = malloc(mlen);
+	if (!m)
+		return NULL;
+
+	vec_len = igt_vec_length(arg_vec);
+	s_len = 0;
+	for (size_t i = 0; i < vec_len; i++) {
+		int nlen;
+
+		n = *((char **)igt_vec_elem(arg_vec, i));
+		if (!n)
+			break;
+
+		nlen = strlen(n);
+		if (s_len + nlen + 2 > mlen) {
+			char *p;
+
+			mlen *= 2;
+			p = realloc(m, mlen);
+			if (!p)
+				break;
+
+			m = p;
+		}
+
+		if (i)
+			m[s_len++] = ' ';
+
+		memcpy(m + s_len, n, nlen);
+		s_len += nlen;
+	}
+
+	m[s_len++] = 0;
+
+	return m;
+}
+
 static void build_test_command(struct settings *settings,
 			       struct job_list_entry *entry,
 			       struct igt_vec *arg_vec)
@@ -1846,24 +1890,43 @@ static int execute_next_entry(struct execute_state *state,
 	}
 
 	build_test_command(settings, entry, &arg_vec);
+	{
+		int cmdfd;
+		char *displayname, *cmd;
 
-	if (settings->log_level >= LOG_LEVEL_NORMAL) {
-		char buf[100];
-		char *displayname;
-		int width = digits(total);
-		int len;
+		displayname = entry_display_name(entry);
+		cmd = entry_exec_cmd(&arg_vec);
+		if ((cmdfd = outputs[_F_CMD]) >= 0) {
+			dprintf(cmdfd, "%s cmd: %s\n", displayname, cmd ? cmd : "");
+			close(cmdfd);
+			outputs[_F_CMD] = -1;
+			if (settings->sync)
+				fsync(idirfd);
+		}
 
-		len = snprintf(buf, sizeof(buf),
-			       "[%0*zd/%0*zd] ", width, idx + 1, width, total);
+		if (settings->log_level >= LOG_LEVEL_NORMAL) {
+			char buf[100];
+			int width = digits(total);
+			int len;
 
-		len += print_time_left(state, settings,
-				       buf + len, sizeof(buf) - len);
+			len = snprintf(buf, sizeof(buf),
+				       "[%0*zd/%0*zd] ", width, idx + 1, width, total);
 
-		displayname = entry_display_name(entry);
-		len += snprintf(buf + len, sizeof(buf) - len, "%s", displayname);
-		free(displayname);
+			len += print_time_left(state, settings,
+					       buf + len, sizeof(buf) - len);
+
+			len += snprintf(buf + len, sizeof(buf) - len, "%s", displayname);
+
+			outf("%s\n", buf);
+			if (cmd)
+				outf("%s cmd: %s\n", displayname, cmd);
+		}
+
+		if (cmd)
+			free(cmd);
 
-		outf("%s\n", buf);
+		if (displayname)
+			free(displayname);
 	}
 
 	/*
diff --git a/runner/executor.h b/runner/executor.h
index bc6ac80dc..6fb89d68b 100644
--- a/runner/executor.h
+++ b/runner/executor.h
@@ -22,6 +22,7 @@ enum {
 	_F_ERR,
 	_F_DMESG,
 	_F_SOCKET,
+	_F_CMD,
 	_F_LAST,
 };
 
-- 
2.55.0

