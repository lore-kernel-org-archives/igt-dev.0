Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6185D606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 17:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fYUXRRjL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C6AC10FB28;
	Tue,  1 Dec 2026 17:21:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E2F010FB3B
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 17:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796145455; x=1827681455;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=TcPPew4PSwEbqpc6mA2UGAwqlxTrISiPN9GT/IyQkWI=;
 b=fYUXRRjLUHY4hobZc7p9wfq0Fi7PCCjyyDUSPurysaBKUXdiGA/5MujN
 8D5qFRz7SJiGR1vtZKxGvbVPdPyZIwNtIlYJptce9gUktevOPwAl56G1T
 Xx3WR7etEyRqxbut2S4kd/Cy01oknTOMmAaucrk4ZPUxlWR+FS1Zf199r
 JLQP3mSIa6H655rJyq+P0hon/Dgrb0D8tD+QvFefFJmMdHM44TxtgjyKa
 dOgbexM9zI7nHNjozW3rLfhYnn4ad5Q3cbvpwrAn3vD5OuXyw5We0+Ldh
 3vGTlLe23JixrnrBoJcjqJO8m2PvvjDhgREOSkJU4z4qTc/v3oyd3cFeU w==;
X-CSE-ConnectionGUID: m83YX0rYTHSxvzJT65Fx5w==
X-CSE-MsgGUID: RELM8xEyTgW1Max/j5xl8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4950968"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4950968"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:17:35 -0800
X-CSE-ConnectionGUID: ZP78xIWwSnmJwXb7ul8+HQ==
X-CSE-MsgGUID: lNVwQ27WQj60hDI+75LB2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13113650"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.6])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:17:34 -0800
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Subject: [PATCH i-g-t v3 1/3] runner/executor: Build test command line before
 fork
Date: Tue,  1 Dec 2026 18:17:16 +0100
Message-ID: <20261201171719.69166-2-kamil.konieczny@linux.intel.com>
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

Create a separate test command line building in main runner
process before forking, so it could be later processed for other
purposes like reporting.

v2: free cmd line before closing fd, rename label (Gustavo)

Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
---
 runner/executor.c | 68 ++++++++++++++++++++++++++++++-----------------
 1 file changed, 43 insertions(+), 25 deletions(-)

diff --git a/runner/executor.c b/runner/executor.c
index 8103c2a52..5bd95b929 100644
--- a/runner/executor.c
+++ b/runner/executor.c
@@ -1618,28 +1618,29 @@ static int monitor_output(pid_t child,
 	return killed;
 }
 
-static void __attribute__((noreturn))
-execute_test_process(int outfd, int errfd, int socketfd,
-		     struct settings *settings,
-		     struct job_list_entry *entry)
+static void free_test_command(struct igt_vec *arg_vec)
 {
-	struct igt_vec arg_vec;
-	char *arg;
-	size_t rootlen;
+	for (size_t i = 0; i < igt_vec_length(arg_vec); i++)
+		free(*((char **)igt_vec_elem(arg_vec, i)));
 
-	dup2(outfd, STDOUT_FILENO);
-	dup2(errfd, STDERR_FILENO);
+	igt_vec_fini(arg_vec);
+}
 
-	setpgid(0, 0);
+static void build_test_command(struct settings *settings,
+			       struct job_list_entry *entry,
+			       struct igt_vec *arg_vec)
+{
+	size_t rootlen;
+	char *arg;
 
-	igt_vec_init(&arg_vec, sizeof(char *));
+	igt_vec_init(arg_vec, sizeof(char *));
 
 	rootlen = strlen(settings->test_root);
 	arg = malloc(rootlen + strlen(entry->binary) + 2);
 	strcpy(arg, settings->test_root);
 	arg[rootlen] = '/';
 	strcpy(arg + rootlen + 1, entry->binary);
-	igt_vec_push(&arg_vec, &arg);
+	igt_vec_push(arg_vec, &arg);
 
 	if (entry->subtest_count) {
 		size_t argsize;
@@ -1647,7 +1648,7 @@ execute_test_process(int outfd, int errfd, int socketfd,
 		size_t i;
 
 		arg = strdup("--run-subtest");
-		igt_vec_push(&arg_vec, &arg);
+		igt_vec_push(arg_vec, &arg);
 
 		if ((dynbegin = strchr(entry->subtests[0], '@')) != NULL)
 			argsize = dynbegin - entry->subtests[0];
@@ -1670,35 +1671,49 @@ execute_test_process(int outfd, int errfd, int socketfd,
 			argsize += sublen + 1;
 		}
 
-		igt_vec_push(&arg_vec, &arg);
+		igt_vec_push(arg_vec, &arg);
 
 		if (dynbegin) {
 			arg = strdup("--dynamic-subtest");
-			igt_vec_push(&arg_vec, &arg);
+			igt_vec_push(arg_vec, &arg);
 			arg = strdup(dynbegin + 1);
-			igt_vec_push(&arg_vec, &arg);
+			igt_vec_push(arg_vec, &arg);
 		}
 	}
 
 	for (size_t i = 0; i < igt_vec_length(&settings->hook_strs); i++) {
 		arg = strdup("--hook");
-		igt_vec_push(&arg_vec, &arg);
+		igt_vec_push(arg_vec, &arg);
 		arg = strdup(*((char **)igt_vec_elem(&settings->hook_strs, i)));
-		igt_vec_push(&arg_vec, &arg);
+		igt_vec_push(arg_vec, &arg);
 	}
 
 	arg = NULL;
-	igt_vec_push(&arg_vec, &arg);
+	igt_vec_push(arg_vec, &arg);
+}
+
+static void __attribute__((noreturn))
+execute_test_process(int outfd, int errfd, int socketfd,
+		     struct settings *settings,
+		     struct job_list_entry *entry,
+		     struct igt_vec *arg_vec)
+{
+	char *arg;
+
+	dup2(outfd, STDOUT_FILENO);
+	dup2(errfd, STDERR_FILENO);
+
+	setpgid(0, 0);
 
 	if (socketfd >= 0) {
 		struct runnerpacket *packet;
 
-		packet = runnerpacket_exec(arg_vec.elems);
+		packet = runnerpacket_exec(arg_vec->elems);
 		write(socketfd, packet, packet->size);
 	}
 
-	arg = *((char **)igt_vec_elem(&arg_vec, 0));
-	execv(arg, arg_vec.elems);
+	arg = *((char **)igt_vec_elem(arg_vec, 0));
+	execv(arg, arg_vec->elems);
 	fprintf(stderr, "Cannot execute %s\n", arg);
 	exit(IGT_EXIT_INVALID);
 }
@@ -1776,6 +1791,7 @@ static int execute_next_entry(struct execute_state *state,
 			      bool *abort_already_written)
 {
 	int idirfd;
+	struct igt_vec arg_vec;
 	int outputs[_F_LAST];
 	int kmsgfd;
 	int outpipe[2] = { -1, -1 };
@@ -1829,6 +1845,7 @@ static int execute_next_entry(struct execute_state *state,
 		lseek(kmsgfd, 0, SEEK_END);
 	}
 
+	build_test_command(settings, entry, &arg_vec);
 
 	if (settings->log_level >= LOG_LEVEL_NORMAL) {
 		char buf[100];
@@ -1860,7 +1877,7 @@ static int execute_next_entry(struct execute_state *state,
 	if (child < 0) {
 		errf("Failed to fork: %m\n");
 		result = -1;
-		goto out_kmsgfd;
+		goto out_fork_failed;
 	} else if (child == 0) {
 		char envstring[16];
 
@@ -1880,7 +1897,7 @@ static int execute_next_entry(struct execute_state *state,
 		setenv("IGT_SENTINEL_ON_STDERR", "1", 1);
 		setenv("IGT_RUNNER_ATTACHMENTS_DIR", attdirname, 1);
 
-		execute_test_process(outfd, errfd, socketfd, settings, entry);
+		execute_test_process(outfd, errfd, socketfd, settings, entry, &arg_vec);
 		/* unreachable */
 	}
 
@@ -1897,7 +1914,8 @@ static int execute_next_entry(struct execute_state *state,
 				outputs, time_spent, settings,
 				abortreason, abort_already_written);
 
-out_kmsgfd:
+out_fork_failed:
+	free_test_command(&arg_vec);
 	close(kmsgfd);
 out_pipe:
 	close(outpipe[0]);
-- 
2.55.0

