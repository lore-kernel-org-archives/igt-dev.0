Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D16606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cV+TJQzv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC27B10E716;
	Tue,  8 Dec 2026 13:11:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1702910E118
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:08:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735328; x=1828271328;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=BZELkIbcdw2Di03xzX36q557jX+jIE/fmYyYy5J0g1E=;
 b=cV+TJQzvTBYRhpLmIosXglKWxsHUivJ7EdkqGmC8q26PT8O1vdZp6rii
 mnQZHmqNG74L+mA6VtL45J6fPKZD/okS1VkCo7Ugmzg2YaoqPnXmXLJ5c
 /fPXSwJoi7AuH5AueUhxdOV/PUEZRfazUgWFmxwuOVU8dtmDMn+CfU+/S
 LOEnzLOVBhex2onToazpOQFhXueKrhALq9kjcu0W/fgoVJ2bFvQpuzxiu
 zCk/cE6ImRopknOfNGT2A7ciDJfIt7cYO0qIzag1atKNONR3I1Zjpa6oF
 DFdu7N9Jf/oi3VctmBKVi5EAfBZeNgWnteVbnzhvS4T+Rd3YgBSt2erP0 A==;
X-CSE-ConnectionGUID: vqnGx/cOQ0qRIZbYv0C4PA==
X-CSE-MsgGUID: mopMQVjcSSOsNJobug4NCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5584830"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5584830"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:47 -0800
X-CSE-ConnectionGUID: J2RNYuxlR/yqYZKhhEEtIA==
X-CSE-MsgGUID: V7ZOYaYAQnqTbHACgEa5wA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15189422"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:44 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:43 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:43 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.20)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g4Dt/zyBeGTvv/rwPv0zVMYY0m14cKa+8oZt2d6O/ZmjnlDjTanHouM2v+pQze4GNg68bd7HMpVmIGoBT03Ac77RKimOaKJ5L7BR8v2pdN7Jo7KflaFUd7dqvoM4+rx8mgtIjLR//915rnNxjo9LA85rdP/wV3Tcr6afbkfvTx7Dcppw/+lGjoFN6uAfhCQhcqLbWu0ixJf2WitLGrxDajusCzFjzEJC+kUbDM15yK7wn/P16pwG9W0s0MBR8RxC2c7PefyzopR21RNii6naYSZJ1FA/UJeRGQiIfxNI3Vxd8LzZ3uUCbqEeE5McNAqe0XP05G2gmOXQIkLQaWV2JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BZELkIbcdw2Di03xzX36q557jX+jIE/fmYyYy5J0g1E=;
 b=AH8tfLlh3B8vO7JROX4dv9HXLX/D4poM3m9qJ0L4MXxNy2OusUEed8KSZb/7ljkBCuP2eRUtLpRohycmO7iYQ9GtJWe1D9NQBoVPN6p6uhaRaWi4pU9hLef7QU/9fPDURXm0eeZJRUAAD1KxLFS9wEJ48ao4OOFcl0aPK4w6TtcgAquPn95Wk1W93fV8kLjd2WTLBFNZiVRstjif/vAx8QRTPsO9vKSQVu0QOCcZRlbQ6pNDC5MJ0JCUweoXLDauGJ4Gg+RkHnYV8yJJjNTOFJ8c8R8/E7HuH3/O9km8kzqdDHlr8uBSxUtL3YQyFKs80ReEe0iH53aNRYIl2wZaVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:41 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:41 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 06/12] tools/intel_gpu_top: use the shared igt_gputop
 library
Date: Tue,  8 Dec 2026 14:08:30 +0100
Message-ID: <17e72df084d8486bb73ebbfb543f01d5a8205145.1796734916.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796734916.git.sebastian.brzezinka@intel.com>
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA2PEPF000008A0.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::64d) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SA0PR11MB4688:EE_
X-MS-Office365-Filtering-Correlation-Id: d03f483c-8bfd-4c26-c22a-08df552c6179
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261021123027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: w2O5LkgHAEmmGPHJQPNvZyMcg0O5xbc60ww3TEpGdFFwCkIAI3sNdfg8IBK85TLLQeMO/ItRxvo16jf5I75vNoNm4PL1PNO/OFj6OrrNX9X5j/eUw0n5tNRGOCRGeWigR/pQamYVTvThxpRpAUu9tTJS3qvWve3YV/5c7XJ+mMGjbr9yRCERbhWl+JKNWlifbnZ4Vhn381VW3oP1tqFyR2+UVRMRP6zQ/giHEEJomCwfiEJVv2zD6tLLw9sNi4wiC39GE1VWf+xAtIMHU0m83ZPt3wslpCotYmhsTFpdNWPgMu3If7HsD7eowgnkmxpuxtwafaKnOgsZ0Hgxv2gR6JW5+XwMR0Xu7RKyU8KjEipQaALqd/SLuK4rnmaxKHxfkQg5ctjqCY/jjiURbfy85e9kIW84T37Cup+JpuNTV/azIYnq+qDzvDEvjNULv7pWa9098kRm00+/KF7uk0DoizYOViTNEG6g70RHQ5fRCOOiJcpi1MWiD5EbL3hTi5xYDnjYpI2tPIjptNwB2x9jSwJfXKO8vifo6ZYqDdlye9oTavVDa2P3RPFeErNEffLvaWwLfy206OhzWpsS6A9BYXF8OGlDrkua+3EFGXw6CQi+r7UJ25CS3IBCY4q7Q//fwqZ8hp8SsC/tOXFfesWBKL4+lphK87KQbpD6C5XiJyE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?iuwNVPLDmdT8Rb0evhRxEzd82tJtl3pXfubKYvFkpezmW41d92OfMT4CxHu+?=
 =?us-ascii?Q?QjcKFOeJf2ri0m37dUlNYZ6If6NFvk7byThapgDzbr4/rWCYmpKPrl8ZQD6p?=
 =?us-ascii?Q?jFqHvwLwXoo9d9b5eBaYQpL7B+JoMWYKSjCvpOO2fYvcbS7yuJFDGsBpg+Kk?=
 =?us-ascii?Q?rGk3w9z5WCqJY20Xm4m6qtnyO/YCfUu2H4crwrakKbUxMXD6WueIAhl0/Xn2?=
 =?us-ascii?Q?IfUM+0/rCRL4lrTTiNFrdOKLednZqBz0oeFuPStgXbizvkx0th6jiuY/2GTd?=
 =?us-ascii?Q?81nu/EbZWKqLCq2ADCzceD5SgXbNNAFd1cCM3oE7FWvjtgyLH4jyumECuwa2?=
 =?us-ascii?Q?f8sEtRAVbnfruU/0i5Mp2faXDOepAFrq9UV2QjcvIqsrUol8vFyGwUDUcaVc?=
 =?us-ascii?Q?apvJghqOoN0Qdz1/rfDS6RfS6lq65OcgU/b7/9am/UzisZsdCvNANLERTIrb?=
 =?us-ascii?Q?DcsFlNuMxIzvi0Xn7bfVFWuHOUEYwvdy+9f/PUMP0DEW07r8cBwAFASlJ6x/?=
 =?us-ascii?Q?dJa734jTAN8tv2R+gnJPZc4IlQWHq/xpIvCdzunIezzBd66zkrRF5ImbNcPv?=
 =?us-ascii?Q?jetJpqu6dzm3A8HPmuJu5SaTR7hjsgwMP1G2z/fO94PA7nNloR6CGa6pQUh5?=
 =?us-ascii?Q?WSuE3Y13Os4odheJfyl8rVssLKaybR1k/JrdbkwHLNT3IAcmmLgRj7IC/frm?=
 =?us-ascii?Q?7C+4muocUsJTtODdzDZIWVZrdcs6yRwkyKWjbcIy66sxNvIBZmbnXyfyZUtF?=
 =?us-ascii?Q?wQzjT8RgOP9z7iT25iTcW2vxyo+0Xqj82+BHvCD/uxiy2r/ZAF1R1A10jlxH?=
 =?us-ascii?Q?UVBtL8EktT8SzJB90EMeFOvge4FEp3kqyocwiwlilEQbdneyd6wEfKU2+zbS?=
 =?us-ascii?Q?cT+bbnmFYYQ6Bx3sWV4G1jKfvpL6RnbQ3uENsU85uqe71Tgd5TFtT57oHhsz?=
 =?us-ascii?Q?hShsnlItydmoRlyI2ju5hACl7oLe3j9AlcoLo2qhRA7ZiKaf3f2XGueOC6q1?=
 =?us-ascii?Q?4q9S+I2/F/6E/l+t7XqLXwUcwd+mZEvd2LYlTt+v6z/whrbDrXY1jfNJfG0U?=
 =?us-ascii?Q?Pckdrn5dKdC3Nb3K2ZYVa7/Nl6R38XHieDo4H51C/mQ01aBIqUaRK71gzNUc?=
 =?us-ascii?Q?5p5fkiVwCZ0p8J4fTKwL7AXnqM9HMGDb1xxVt7Hj2HYfjbRWuU89yfUnKyWz?=
 =?us-ascii?Q?wYVHAoRNPtSn8CsEcWjze0mF/uLlokRp6FMEMNwypLoYSQ1I0XhbD4CCeNaK?=
 =?us-ascii?Q?bQR8ACXOHfNrRwYHhQsrlFRuKVZX44JbSaXx+EHGbeqtPOeZD/6BTYEldcii?=
 =?us-ascii?Q?j1Kgf/Xeif58yi4RjWAxBPn1TiLPWuBtdZI+ASkmM60mHrApXMJpuipLWFxQ?=
 =?us-ascii?Q?Bs2BQ7j8eZl6xkox7vKGwWF7/JVa3vJmKqxb2Fr1euqyFQ//VGsSCP4J4ND0?=
 =?us-ascii?Q?oG7hm3gl0yhAuuCNm0o5JToGpDAZTVnISg0BjIMeSMV79dnGCBj9bcSEk7r4?=
 =?us-ascii?Q?Fh8d9fOTZtLmv6VCfLBrO++A2TvTbHtbiy9n7aj9nKaCimagX3o4vIkSJUBg?=
 =?us-ascii?Q?1SOXEJfOixHbXFKsnwL6hkBz2fi0pPaYP5YdiIOuCEMouNgMpqcuK4fAQRFK?=
 =?us-ascii?Q?jlY2wB7gb0XUW5dn75jksaUzZlp9/RqPRYClGQAftFJWhc/Bv9r/KNekRZi5?=
 =?us-ascii?Q?zpQ9PbWYgE58xeAJRzfzuhKK/dTMjnbDZNKT3Cg95iIIjqQfRL/tH0XkkMNg?=
 =?us-ascii?Q?ccCe2RoSgPucImXXNVi7KJXA77lqGlw=3D?=
X-Exchange-RoutingPolicyChecked: m3tfPrSjf2TFy9D3zcyFw4rniu9U2gJ1F3nFzpV8sW6ab0auzjx9fQXe82wFKvk8HROgz8mH9yUI5YOARtbf7ZAPFzvX5CpUEbArqFAOQ3mAqjQo0aeo2nQnUHtimF/ne6Trmf9KFPrX+aaa7vmBBSR89B02P/9uHcKMsXTBnihpc4BOzNUd6Dv77bm8n4MN94BE+AZjr87f7HbwFCRjHjK+yly+8mm7Vyp+ajZxJyLdr6PSFPDZTHmmbSMC1lH5u0G73Wi2IJKjBpromCFUztw7K8pChA9pKXPri7UPUFNvINJzaP7oLn4IqK5wCyWxSlSBqQzB9j6FIOcGxjSvxw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d03f483c-8bfd-4c26-c22a-08df552c6179
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:41.3586 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HkvTiP1WkxmOz0o0n+gaiVWGOYCIg2+JQF2IZUs684w0fEROIYULdUz5mQuWl6t/2C4i1LPMIhljvtMo/KEpxH6Zhvu7dyLA2d8x9HTDpK8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4688
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch class_display_name(), engine_cmp()'s ordering, and the PMU group
read helper to lib/igt_gputop.

struct pmu_counter here also tracks type/scale/units for frequency, RAPL
and IMC counters, which the library does not model, so the counter struct,
_open_pmu() and update_sample() are left untouched.  Fully unifying
those is left as a follow-up.

A failed or short perf read now drops the sample instead of asserting
and aborting the process. The library helper does not print on failure,
so the sample is skipped silently.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tools/intel_gpu_top.c | 71 ++++++++++++++-----------------------------
 tools/meson.build     |  3 +-
 2 files changed, 24 insertions(+), 50 deletions(-)

diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
index 027041684..778ca2681 100644
--- a/tools/intel_gpu_top.c
+++ b/tools/intel_gpu_top.c
@@ -47,6 +47,7 @@
 #include <sys/sysmacros.h>
 
 #include "igt_perf.h"
+#include "igt_gputop.h"
 #include "igt_drm_clients.h"
 #include "igt_drm_fdinfo.h"
 
@@ -299,24 +300,6 @@ get_pmu_config(int dirfd, const char *name, const char *counter)
 
 #define engine_ptr(engines, n) (&engines->engine + (n))
 
-static const char *class_display_name(unsigned int class)
-{
-	switch (class) {
-	case I915_ENGINE_CLASS_RENDER:
-		return "Render/3D";
-	case I915_ENGINE_CLASS_COPY:
-		return "Blitter";
-	case I915_ENGINE_CLASS_VIDEO:
-		return "Video";
-	case I915_ENGINE_CLASS_VIDEO_ENHANCE:
-		return "VideoEnhance";
-	case I915_ENGINE_CLASS_COMPUTE:
-		return "Compute";
-	default:
-		return "[unknown]";
-	}
-}
-
 static const char *class_short_name(unsigned int class)
 {
 	switch (class) {
@@ -340,10 +323,8 @@ static int engine_cmp(const void *__a, const void *__b)
 	const struct engine *a = (struct engine *)__a;
 	const struct engine *b = (struct engine *)__b;
 
-	if (a->class != b->class)
-		return a->class - b->class;
-	else
-		return a->instance - b->instance;
+	return igt_gputop_engine_id_cmp(a->class, a->instance,
+					b->class, b->instance);
 }
 
 #define IGPU_PCI "0000:00:02.0"
@@ -430,7 +411,7 @@ static struct engines *discover_engines(char *device)
 				    ((1 << I915_PMU_SAMPLE_INSTANCE_BITS) - 1);
 
 		ret = asprintf(&engine->display_name, "%s/%u",
-			       class_display_name(engine->class),
+			       igt_gputop_class_display_name(engine->class),
 			       engine->instance);
 		if (ret <= 0) {
 			ret = errno;
@@ -666,23 +647,6 @@ static int pmu_init(struct engines *engines)
 	return 0;
 }
 
-static uint64_t pmu_read_multi(int fd, unsigned int num, uint64_t *val)
-{
-	uint64_t buf[2 + num];
-	unsigned int i;
-	ssize_t len;
-
-	memset(buf, 0, sizeof(buf));
-
-	len = read(fd, buf, sizeof(buf));
-	assert(len == sizeof(buf));
-
-	for (i = 0; i < num; i++)
-		val[i] = buf[2 + i];
-
-	return buf[1];
-}
-
 static double pmu_calc(struct pmu_pair *p, double d, double t, double s)
 {
 	double v;
@@ -724,10 +688,15 @@ static void pmu_sample(struct engines *engines)
 {
 	const int num_val = engines->num_counters;
 	uint64_t val[2 + num_val];
+	uint64_t ts;
 	unsigned int i;
 
+	/* PMU read failed: drop this sample and keep the previous one */
+	if (igt_gputop_read_multi(engines->fd, num_val, val, &ts))
+		return;
+
 	engines->ts.prev = engines->ts.cur;
-	engines->ts.cur = pmu_read_multi(engines->fd, num_val, val);
+	engines->ts.cur = ts;
 
 	engines->freq_req.val.cur = engines->freq_req.val.prev = 0;
 	engines->freq_act.val.cur = engines->freq_act.val.prev = 0;
@@ -767,15 +736,19 @@ static void pmu_sample(struct engines *engines)
 	}
 
 	if (engines->num_rapl) {
-		pmu_read_multi(engines->rapl_fd, engines->num_rapl, val);
-		update_sample(&engines->r_gpu, val);
-		update_sample(&engines->r_pkg, val);
+		if (!igt_gputop_read_multi(engines->rapl_fd, engines->num_rapl,
+					   val, NULL)) {
+			update_sample(&engines->r_gpu, val);
+			update_sample(&engines->r_pkg, val);
+		}
 	}
 
 	if (engines->num_imc) {
-		pmu_read_multi(engines->imc_fd, engines->num_imc, val);
-		update_sample(&engines->imc_reads, val);
-		update_sample(&engines->imc_writes, val);
+		if (!igt_gputop_read_multi(engines->imc_fd, engines->num_imc,
+					   val, NULL)) {
+			update_sample(&engines->imc_reads, val);
+			update_sample(&engines->imc_writes, val);
+		}
 	}
 }
 
@@ -1904,7 +1877,7 @@ static void init_engine_classes(struct engines *engines)
 
 	for (i = 0; i < num; i++) {
 		classes[i].engine_class = i;
-		classes[i].name = class_display_name(i);
+		classes[i].name = igt_gputop_class_display_name(i);
 	}
 
 	qsort(classes, num, sizeof(*classes), class_cmp);
@@ -1960,7 +1933,7 @@ static struct engines *init_class_engines(struct engines *engines)
 		engine->class = i;
 		engine->instance = -1;
 
-		engine->display_name = strdup(class_display_name(i));
+		engine->display_name = strdup(igt_gputop_class_display_name(i));
 		assert(engine->display_name);
 		engine->short_name = strdup(class_short_name(i));
 		assert(engine->short_name);
diff --git a/tools/meson.build b/tools/meson.build
index 68c31da92..2a6492517 100644
--- a/tools/meson.build
+++ b/tools/meson.build
@@ -180,7 +180,8 @@ executable('lsgpu', 'lsgpu.c',
 executable('intel_gpu_top', 'intel_gpu_top.c',
 	   install : true,
 	   install_rpath : bindir_rpathdir,
-	   dependencies : [lib_igt_perf,lib_igt_device_scan,lib_igt_drm_clients,lib_igt_drm_fdinfo,
+	   dependencies : [lib_igt_perf,lib_igt_gputop,lib_igt_device_scan,
+	                   lib_igt_drm_clients,lib_igt_drm_fdinfo,
 	                   lib_igt_drm_stub, lib_igt_tools_stub, math])
 
 executable('igt_hdmi_compliance', 'igt_hdmi_compliance.c',
-- 
2.56.1

