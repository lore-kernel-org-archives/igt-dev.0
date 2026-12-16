Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5789606A322
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nc9q7V16
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71C2310E190;
	Wed, 16 Dec 2026 18:18:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 352FD10E190
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797445039; x=1828981039;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=MBsEHE3y+9yKjEmSSnh3VlWyrvGR1JIb53h1uWp5u4c=;
 b=nc9q7V16yQTjc5oGu7VWx9GNGQZs0Mg5BI/JElzc0plxT0QOc1XibaDc
 /845hcq7jZ6WTA938oXbgihbjB4/L087nasT0aUgewJRHvBGYpydxouBo
 bj50sYfuTFj/LU32AwHmqwZtjeO8F/om9MQp7fcA8K4DQB0eWP0gd8Bo8
 /RSxeRerZeMNFSlhIiAQeHxofU+hmzrk1/RFbQ8kDs/GdHag9rEidwM1p
 wOwQ6y+xQW/1jd+LC+bCzSfojaeZ4bYL6rnLQp3jwPIIMm5ABjOuqmTEo
 GjUJYkFJwNDc4bruliV+1kFpgdDlo/Bcq+hjscvBxUmlos5q52syO6Gjf w==;
X-CSE-ConnectionGUID: MhAOs48rTcaMsCXTNXiWdg==
X-CSE-MsgGUID: Tz7crOcGSZCYkHjvdifz2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6548296"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6548296"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:17:18 -0800
X-CSE-ConnectionGUID: Fh7y4ZBmRz+bFpKEYi4OXg==
X-CSE-MsgGUID: CkMwUZoWT+62AVzLzW8TNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17529781"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:17:16 -0800
From: =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH i-g-t] tests/intel/xe_exec_system_allocator: Fix mem/file
 leakage in backed
Date: Wed, 16 Dec 2026 19:17:13 +0100
Message-ID: <20261216181712.1447858-2-zbigniew.kempczynski@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lack of unlinking temporary files in case of FILE_BACKED leads
to consume system memory because such files stays in /tmp forever.
Single run is not a problem, but CI run where many tests are executed
may left temporary files and eat many megabytes.

Unlink these files and keep /tmp directory clean.

Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
---
 tests/intel/xe_exec_system_allocator.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
index 55e06aa2a9..c0c953f600 100644
--- a/tests/intel/xe_exec_system_allocator.c
+++ b/tests/intel/xe_exec_system_allocator.c
@@ -131,6 +131,7 @@ static void open_sync_file(void)
 static void close_sync_file(void)
 {
 	close(sync_fd);
+	unlink(sync_file);
 }
 
 struct process_data {
@@ -1608,6 +1609,7 @@ test_exec(int fd, struct drm_xe_engine_class_instance *eci,
 
 				file_fd = mkstemp(name);
 				posix_fallocate(file_fd, 0, bo_size);
+				unlink(name);
 			} else {
 				mmap_flags |= MAP_ANONYMOUS;
 			}
-- 
2.43.0

