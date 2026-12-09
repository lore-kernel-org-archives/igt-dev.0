Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4865C606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XyL6ET00
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1C9B1121CB;
	Wed,  9 Dec 2026 11:27:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B954F1121F9
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 11:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796815592; x=1828351592;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=pyV6k2ZUlWWUp5W0vcHo27xsiTGcsL/30ozHVlVj9tc=;
 b=XyL6ET00ql1JRNmsFwTfea1Ww6sUObc/8E0qGKxrfcNWHvnZA3WKeYHu
 YKdzZIgcmG51VTUO45XY1i2w5L5MwiElV7sVBXdFqIahM5t1qKB5CAWcD
 9lfEhMuQf+MKwvviAh+9h9Q17ipdQKGzRYnJBDWSXCBP2+EpgHgJWCGYx
 +DyKnB2Gh3vGmXw7MCPFXL0iJ4g87dELPaKYZ7my5usgo3nRW0pVZOH0S
 7hh70U8sehxoCyJtShflSY73aCPfj+EWEZKKbz1vDpaTFm5ejZqzCPvVQ
 2JweQ36iBaXFAPb/J0Ew5H3T5CqN+YC6dMrFhzbXGMpL9bJ1sco21tNw+ w==;
X-CSE-ConnectionGUID: e8GkKoY2SmOQ+22cyOQdfg==
X-CSE-MsgGUID: RHB58a10S4yHHUznOwJctA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5705471"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5705471"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:26:31 -0800
X-CSE-ConnectionGUID: YPiUqGRASWmxO2VmwtHP5g==
X-CSE-MsgGUID: vb18EhuiRh+dAQRsLUb5Aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15268397"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:26:31 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:26:30 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 03:26:30 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:26:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kdbpuP0G6fEJ4EJfMpAD0RJgiuk+3Hiy43joTML4FA5DL9xIMSd5XRVjJxS1yspBiBFApOqP+t9jTx2BkePrnRXfcKGoS/OeAe4t+Ra9YPgY8Ci/uDk6C3SzinlF4xvCCU5cXkg9CghxmalanvlBMHN10QtK8jKGQSI6ZRp58fk0Q2NQAz9FKrb+vCLqR+HuSH8csjU6eJReaJSD2ZFKhZQ/vxBoiu1EvXwE4gaqj1aIAqH32LsgF7sC6ko+DjfXaZbehUAMUOJ786/roM6G1YOGaqccRQ2m8V6Guvuy7VA3d+4m/mi58wzlUPy+byJTzDT0KX2t/eTjKj96jPvQ5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pyV6k2ZUlWWUp5W0vcHo27xsiTGcsL/30ozHVlVj9tc=;
 b=wR9Ieoocet49Ne5Bv6dSU0TSUVO9zcfRjlswmO0wNsH1DIU8IfVbAio17LsMBiMOCgtaqUNmuuxAsRPtOO6xjuJ7Mhz74a9verFdGz3uYZcVsonCiwTbZFae8TW1wvX/T4QDsg1OU8HlOHcwc56FRHStNoFv8vxt3u0I8VVNrgXZ7FLp8Dqkt9Dfe6HE2WLuaZfhYlzNHOOF1kGubEfouRBgKKtjR0ReEcZ7+FmI4Fwrtrd93GDiP2qe6AQ4rSpmK63pyD1sT7GhBaHrCfLqsZNYiGi0Cxg3nokLR47wrqHTxX7ad2z5Wu/vJZg6vLhZ6f8OqhSTyElIK+YhzHKvmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB5915.namprd11.prod.outlook.com (2603:10b6:510:13c::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:26:27 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:26:27 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, Peter Senna Tschudin <peter.senna@intel.com>
Subject: [RESEND PATCH i-g-t] tests/intel/i915_hangman: Add
 engine-error-state-skipped-capture
Date: Wed,  9 Dec 2026 12:26:32 +0100
Message-ID: <8eb21182020ac89581fbecfdd78433c532e7876a.1796815545.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR07CA0138.eurprd07.prod.outlook.com
 (2603:10a6:802:16::25) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|PH7PR11MB5915:EE_
X-MS-Office365-Filtering-Correlation-Id: 57a9127b-c9ed-4ce7-0f25-08df55e743b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|261022075727099003|56012099006|261028144727099003|10067099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: I/e81cghW4dvC2/J8NBbScn1hB9GchbXyLtGnSu7dxB4u+5BfX4b/XMvxF4G6y1qWzFVNXYRyZ67kOgiQ+H2wqXxzSLW2MBWu72G94S4HcSdXXFCpxtJ4KfTfyFAEWDkqyfh+cunqtCcKDtwvhmAjvUF1mN+g92uzBEOKXDIIKkk4mbRENSlqFusttVZpk3wWn1QnG/LtQVKGzfeAGQGTv4lI9URA/TAwF4KforAXX8Dl9cx7oxXiXLMmX+ByKBwOu2KYEunmJrMATXo4d+9dlr62rZ6WwBGIkHYHDWObX+9NlmRBbod3L6P0gCSv8RsvIqvy1qNsMhMcQKX0xo3pg1QeKbrY2l0zoc9B1cyooYkSsNMs2Lk2PnlWjtWFoS1wFqrjpJIp+I1DuCF2Q5q1C0CGrXYrmpSvcim/ADFIwPw7F2q9JMUa8efRpkR96hbsSWQ18aEPU0Z9uYLyVpDTJJDbwJkfbXtiS4AgNz5pfrS52bGf1GCD1BOuEOvVNBTeahQs/5oPjf5pUaY0IoZbziUg+l6CDFNNc335P5OMMcZchGdEc5/bsR9jn4QYzTSi4dfnO+AzByI6TAiBbK0U/gYOlcrtBUeSFyZ/CSyrqjsvbmhYjKE2TpDAdDD5yFN329pDvzpTdz0+ieeSEdJo94nm03xOJboniA+VtJpLVU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(261022075727099003)(56012099006)(261028144727099003)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CPiJ2c4Ow307shBJnmDKsbF5lXsDX4KpmNH8oPqw3XAbdj1cItH+WGanDl3K?=
 =?us-ascii?Q?PR9GNGx1E7FfqMdmx+SbY4asGAs407myRtJddzVcCCbIUnay60ECR5CNAkzr?=
 =?us-ascii?Q?xrMSApUnRwXKHezrbC3ypjQx6fnGJzUlTzgdM2ov0kND0NwlbQIMRdcWcNa5?=
 =?us-ascii?Q?jlIkI6XZstXtMkUR5JsVe+QQeAfOgKYYR3GGPovLIM6K5rAojOuNXqDhQx48?=
 =?us-ascii?Q?KhDK3NksmLqDYRVq1lkm4BhEZxFtAin37uJvYb+QzpvEXjpeSRiM7GYp4PID?=
 =?us-ascii?Q?2ELD6TFDY+9G/X9baHBAspgWJ1QBdcGqvoa3ODA1X+Vwuol0zl78+TtFVhr/?=
 =?us-ascii?Q?h9vUauXKPeVNcxA+ms9BWPd6KOVG+SZgESDQFTc4anDl8Gs3kUBgucoYLgDv?=
 =?us-ascii?Q?08C/RkEYQCqVRxWhWErYmehtIZPFOJnKQYNca2sNo1aBcoI3Z2G9MYJpmQJr?=
 =?us-ascii?Q?OhX3X8wRojCLttUm9uqopFCVJXb89TaeE/mFNsg47Ss0eJNguJSuxWh3HdIj?=
 =?us-ascii?Q?FZ3rpoI/SFROSNOniR1DtsVmXvQKsXrgcmkfGs5OY1zt9emXC1MkWsq7nfm1?=
 =?us-ascii?Q?SezE6lAw+N8l1UfNWEiNo3Gd0cWo8eroMeUupxMmMM3NlKX/gdDmmCZ8Dxuu?=
 =?us-ascii?Q?WclksQ0sfwzErfQiVORmpG1HSTdRL5nhzumaAD5mJYri3de1TT2qYMtMkBml?=
 =?us-ascii?Q?EL235UL71gLv5e1+saBJUApaFYWtPlkhvriG4gTFLmEmaMFGoubbfXQjfh5S?=
 =?us-ascii?Q?10auM6IjPtMuUd0w71EToFFq0g1Xl8yW45xs5XV6Lkr/NfTkQ8EqtsgNSmqS?=
 =?us-ascii?Q?XP0flyMP8regtKlOnkhLxQuaLUYNUP2kgFbU2d1WaU+xqe7fMja03irI4Igm?=
 =?us-ascii?Q?Qp8c8ZvruWCxkDwO5x+Vl5hjysrxMgNQ2l/DziWpiBmAEFFu+ErAi0U4Xt2j?=
 =?us-ascii?Q?xV6QvoZYasHVZp5dYnj+itgmMZRbfPkOYlKXj5JWjGzBbJ40LOtYDaOIDF2+?=
 =?us-ascii?Q?7v6PNCVyt3uyxteT37w+6ccVfTjd3NBqO4vCjRi7cHoAoCQP0kRk6DVbvyqA?=
 =?us-ascii?Q?yKl7foihGAq6OkVzOolHxExKGusJ/gFfbAYFiKmjvE4cCmsTFQPscksCjqVV?=
 =?us-ascii?Q?lprOS9ZmfcN8VzZ778qjpiby7175U8MCQYDpKJnH4T2aK57cHWo3SetUURg/?=
 =?us-ascii?Q?Die3VRwWY7CnYOakrotFWKYMJ8r1a1HYCfu9STmiV5xFtDIuut4V+0ZZMz3k?=
 =?us-ascii?Q?2H5dUZOMM8bbh+HY8GZCIDAf876QtYwfcg0WLFqQZSuPKBhBvxYZzwYm56md?=
 =?us-ascii?Q?2iN2mTW/2NT/jIsCerpVfzdlI6WuFvjbEAn2fuopzOm6UCn1qMFfx7WXJWI9?=
 =?us-ascii?Q?xHOXGO6PyjnmYyxlzeOa4c6if/nzXhgFwDseU5FMG9QYA/65yDqObsA+Eokf?=
 =?us-ascii?Q?SWev69sMrr7Tv7JSTRYpXZICMyAbDfyDTBuzgc5K4QPUx8+cf+Z2DruBYlMk?=
 =?us-ascii?Q?bbi4tJld/mS1UflCdpsY2yQ0szcYRLp3lVYZDD7+qyln/eqAMBlBjuFcfTx/?=
 =?us-ascii?Q?ld5aNic8iePptiFSWCE0FgBgp9IJJG3JOsRWgm0hoCbkvmtB0lghPhVwuqR/?=
 =?us-ascii?Q?KIxO/9TcBrSlG/hDG/qCYhM1w1p/pz8ZEER1XmZWHuU1xVONFbQZGT01HcH3?=
 =?us-ascii?Q?KP1O9a6kcGIhBanm7gnBY0q15pl62xSOYu8FAqL7HU1i+gVn6gHnPoT+EwN3?=
 =?us-ascii?Q?JBtJGZBrrYTgqK0XzkBbuVZzRm1+1Ko=3D?=
X-Exchange-RoutingPolicyChecked: BZmbN7LCdAsnivq6vxOwW0DHP9EE/yxDhxQ8f6liWIXMfZZlUpab1zgbxzrRvYod61NzF8zp/geS6UfVayvk6kB2cdMmoEtsdeLBTpfSG8M+E6s1OOSYn2UIzVz44pwPv6A3xVl+b7LuEzBMkmkkodcLNFTvVWGb2WUdUTlPJ9CB45N/TaXA6yokY4pEzExKz3Io4qUyGu44ISS9d/Ukzk0OzZ8eKYt08quauUDoAHKJSRPB0yGVXeupCHwFKtZT/mrdPtg2TWO7R2F8xVImjuiz+Ag350Y5yxD1YhCQ/5kSNzZ4rmWD1BFmUpFQ2fq/1mVXJOhR0qSwYr5c+/uIew==
X-MS-Exchange-CrossTenant-Network-Message-Id: 57a9127b-c9ed-4ce7-0f25-08df55e743b5
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:26:27.3098 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CZwkM1Krjb5EBFYOsz7bCBjnBz0Y5xdzmOLK4zpNOzpQjm0vkO0QKRedbQ0XjSGhtudE0IKFDUz9PLo7xSZvzY3mK25crJwf74/wP9k0Obc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5915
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that a hang whose error capture was skipped does not leak into
the error state of the next hang.

With error_capture off, hang a context on the first engine and keep
it busy there. Then turn error capture back on, clear the error state
and hang a second context on another engine. The new error state must
list only engines that hung. A stale engine->hung_ce left behind by the
skipped capture shows up as an extra engine with "hung: 0".

Needs GuC submission and the error_capture parameter, skips otherwise.

The test is based on the original written by Peter Senna Tschudin,
and was partly generated with the help of AI tools.

Co-developed-by: Peter Senna Tschudin <peter.senna@intel.com>
Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tests/intel/i915_hangman.c | 105 +++++++++++++++++++++++++++++++++++++
 1 file changed, 105 insertions(+)

diff --git a/tests/intel/i915_hangman.c b/tests/intel/i915_hangman.c
index 9414641a4..3e636e130 100644
--- a/tests/intel/i915_hangman.c
+++ b/tests/intel/i915_hangman.c
@@ -70,6 +70,12 @@
  *   Per engine error capture (engine reset)
  *   error detection
  *
+ * SUBTEST: engine-error-state-skipped-capture
+ * Description:
+ *   Check that a hang reported while error capture is off does not show
+ *   up in the error state of the next hang
+ *   error detection
+ *
  * SUBTEST: error-state-basic
  * Description:
  *   Basic error capture
@@ -441,6 +447,100 @@ test_engine_hang(const intel_ctx_t *ctx,
 	check_alive();
 }
 
+static void hang_engine(const intel_ctx_t *ctx,
+			const struct intel_execution_engine2 *e)
+{
+	uint64_t ahnd = get_reloc_ahnd(device, ctx->id);
+	igt_spin_t *spin;
+
+	spin = igt_spin_new(device,
+			    .ahnd = ahnd,
+			    .ctx = ctx,
+			    .engine = e->flags,
+			    .flags = (IGT_SPIN_FENCE_OUT |
+				      IGT_SPIN_NO_PREEMPTION));
+
+	igt_assert_eq(sync_fence_wait(spin->out_fence, 30000), 0);
+	igt_assert_eq(sync_fence_status(spin->out_fence), -EIO);
+
+	igt_spin_free(device, spin);
+	put_ahnd(ahnd);
+}
+
+static void test_error_state_skipped_capture(const intel_ctx_t *ctx)
+{
+	struct intel_execution_engine2 engines[2];
+	const struct intel_execution_engine2 *e;
+	const intel_ctx_t *ctx_a, *ctx_b;
+	unsigned int count = 0;
+	int hung = 0, not_hung = 0;
+	uint64_t ahnd;
+	igt_spin_t *spin;
+	char *error, *s;
+
+	/*
+	 * A skipped capture, here because error capture is off, must not
+	 * leave engine->hung_ce set. The next capture would report the old
+	 * context on an engine that did not hang, or use it after free.
+	 */
+	igt_require(gem_using_guc_submission(device));
+	igt_require(gem_scheduler_has_preemption(device));
+
+	for_each_ctx_engine(device, ctx, e) {
+		if (count < ARRAY_SIZE(engines))
+			engines[count++] = *e;
+	}
+	igt_require(count == ARRAY_SIZE(engines));
+
+	igt_require(igt_params_save_and_set(device, "error_capture", "%u", 0));
+
+	ctx_a = intel_ctx_create(device, &ctx->cfg);
+	context_unban(device, ctx_a->id);
+	ctx_b = intel_ctx_create(device, &ctx->cfg);
+	context_unban(device, ctx_b->id);
+
+	clear_error_state();
+	igt_info("Hang on %s with error capture off\n", engines[0].name);
+	hang_engine(ctx_a, &engines[0]);
+
+	/* Keep the first context busy on its engine */
+	ahnd = get_reloc_ahnd(device, ctx_a->id);
+	spin = igt_spin_new(device,
+			    .ahnd = ahnd,
+			    .ctx = ctx_a,
+			    .engine = engines[0].flags);
+
+	/* Start the second hang from a clean error state */
+	igt_assert(igt_params_set(device, "error_capture", "%u", 1));
+	clear_error_state();
+	igt_info("Hang on %s with error capture on\n", engines[1].name);
+	hang_engine(ctx_b, &engines[1]);
+
+	error = igt_sysfs_get(sysfs, "error");
+	igt_assert(error);
+	for (s = error; (s = strstr(s, "\n  hung: ")); s++) {
+		if (s[9] == '0')
+			not_hung++;
+		else
+			hung++;
+	}
+	free(error);
+	clear_error_state();
+
+	igt_spin_free(device, spin);
+	put_ahnd(ahnd);
+	intel_ctx_destroy(device, ctx_b);
+	intel_ctx_destroy(device, ctx_a);
+
+	igt_assert_f(hung, "no error state for the hang on %s\n",
+		     engines[1].name);
+	igt_assert_f(!not_hung,
+		     "the error state for the hang on %s lists %d engine(s) that did not hang\n",
+		     engines[1].name, not_hung);
+
+	check_alive();
+}
+
 static int hang_count;
 
 static void sig_io(int sig)
@@ -627,6 +727,11 @@ int igt_main()
 
 	do_tests("engine", "engine", ctx);
 
+	igt_describe("Check that a hang reported while error capture is off "
+		     "does not show up in the error state of the next hang");
+	igt_subtest("engine-error-state-skipped-capture")
+		test_error_state_skipped_capture(ctx);
+
 	igt_fixture() {
 		int i;
 
-- 
2.56.1

