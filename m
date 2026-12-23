Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E363606A31A
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 13:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NR8Ws4J4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA14110E523;
	Wed, 23 Dec 2026 13:12:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB37110FBF3;
 Wed, 23 Dec 2026 13:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798031162; x=1829567162;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=YAMCy+wzrsjytja+fgDjCfu2wrrfrO6BWI/5UXN6fH4=;
 b=NR8Ws4J4KzUNWUYail0i8EyUPWGVU/UmblRPRT6wxkvGmfnkn1lY0bc6
 I5/m5fW2GVgY3SIrsbhXlxI8ecWsAqAwKAm09340jfTlbStTjk0Dvq3FF
 1kZ+ErX/ZQFX4w0oRhMCmmK5ovdIx2seqi77Nw1bxZuapS1ePOAZ5kJur
 murN8tG5et/wIRRuW6AXHQxcDouei6J/CXNlfG6K+OEMqkNSzV86m4hyQ
 Yn4EofMpwV/rFH3NrWNQB+F6lAkD5Ar1gXycxA6T4lwSYHGh/EVC5zstK
 ht4BoTgS1/jzyb5pMqRwTUcCBhTNdNA2zfoE7Rshop7ArR+ANPS9TITZy Q==;
X-CSE-ConnectionGUID: F8vceTcwTv6beHuU6OUCXA==
X-CSE-MsgGUID: xzu/CiyrSb2HxvyOiQXp+w==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7119844"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7119844"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:04:50 -0800
X-CSE-ConnectionGUID: cIObT2fcRkmwmxErnyDq9A==
X-CSE-MsgGUID: /1DVswTbSzOKKcahzqmq4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19616953"
Received: from jkrzyszt-mobl2.ger.corp.intel.com (HELO
 jkrzyszt-mobl2.intranet) ([10.245.246.107])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:04:48 -0800
From: Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: intel-gfx-trybot@lists.freedesktop.org,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Chris Wilson <chris.p.wilson@intel.com>,
 Andi Shyti <andi.shyti@linux.intel.com>,
 Krzysztof Karas <krzysztof.karas@intel.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
Subject: [PATCH i-g-t 4/4] lib/i915: Fix engine property write errors ignored
Date: Wed, 23 Dec 2026 14:02:39 +0100
Message-ID: <20261223130345.3462749-10-janusz.krzysztofik@linux.intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223130345.3462749-6-janusz.krzysztofik@linux.intel.com>
References: <20261223130345.3462749-6-janusz.krzysztofik@linux.intel.com>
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When using buffered file writes, potential kernel errors may be returned
as late as on file close.  When that happens while setting engine
properties, no single error message is emitted.  This issue was
identified while trying to disable heartbeat (set it to 0) as a
resolution of [1].

Don't ignore error codes returned by fclose.

[1] https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/8898

Signed-off-by: Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
Cc: Chris Wilson <chris.p.wilson@intel.com>
---
 lib/i915/gem_engine_topology.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/i915/gem_engine_topology.c b/lib/i915/gem_engine_topology.c
index c251060341..817163ff9c 100644
--- a/lib/i915/gem_engine_topology.c
+++ b/lib/i915/gem_engine_topology.c
@@ -560,7 +560,9 @@ int gem_engine_property_printf(int i915, const char *engine, const char *attr,
 	ret = vfprintf(file, fmt, ap);
 	va_end(ap);
 
-	fclose(file);
+	if (igt_debug_on(fclose(file)))
+		return -errno;
+
 	return ret;
 }
 
-- 
2.55.0

