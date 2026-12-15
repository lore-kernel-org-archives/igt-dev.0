Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AF0606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HCIt+Drj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8876410E2D4;
	Tue, 15 Dec 2026 10:18:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73EFE10FD32
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 10:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797329582; x=1828865582;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=W4nELUxaFJncKpFQ4ghwg6aKRcL/32Op1l3vCpJ8diQ=;
 b=HCIt+DrjV7bCltWIytdbq21XpxV3LBgTROuURYH4Rs0JTw8NYyu3Z51n
 ahrtv0A+UT6ofdnMnSM8LAe4neYm9GhlqeFdOOed2AeO7j44WX/nFYIjM
 FfRVBCYi1mlplEJXqYsDQKjfOnMfQmuLq434E+7lpnoEc3bbfda6YXhgp
 WoMPt8vX4sqpchqutHfXE/Hrf7tio82GVXnOjH88kSj6CmZLo6woCAwt6
 sXevx8QPWY/a1nL8O4a1GsJ/lFJ1G+vNalYZcw0MBN8rfz00pWj1H6fbk
 lY5fRbH7fXkVY4+Ah8PsnyU2JHa2Ly2b2rdJnJVof43tHrTnFzlVcl7UG Q==;
X-CSE-ConnectionGUID: zWDbTFNuS7OC30dIesMt5g==
X-CSE-MsgGUID: uUMGH4QDRwqJvi9gs+j8Cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6274896"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6274896"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:13:02 -0800
X-CSE-ConnectionGUID: ZYfdRZK1QsmP/SKRvsf0/w==
X-CSE-MsgGUID: zIh/YR8GSB6QuTS9l264vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17446118"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:13:02 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:13:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:13:01 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.10) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:13:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HAIVVdat/yH66g5xe3BJWsbN3Q+izvIinsv6m/WHGwDaR5oHuWALR7F3lfpqe2Z/PrYSamSVDB2IYmffm66mffLUJcVJTsc4WatOCZeyRzQrp+rcNA1Zk0497wAdYzbPCcRFWx8e7jBEmqoyM6WZkE089ctunW7G4omuz+np0Fy4XVjoIpABo/fe30aVt9ddz47VHaW1L5AFLv5i6BO8zTYKvw2hvJM1CTxEb5Zt6Z/fWD54MNA0pxTPyOT7eS+6zv7x7TgyX31XgVjefvVFhRESHCRE98TvIZM8zXZh7kwhQ4Q+BjxgFwhbCpNhPzkDGHoMUe8IBSIGGNUZV3jBHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W4nELUxaFJncKpFQ4ghwg6aKRcL/32Op1l3vCpJ8diQ=;
 b=vPR/VhixBtgB50QRQTl7bcRKlDBvJFknDqI+mPCIbPOvqp6/qiZS9MHJDqM/pOYj5VDvn7JgB8CfMlDncDjuYJDaXSXunsmETtwjcJp+E1Tt74Y/or4KfrYVlBgb8zNY546RzOVApSzmPawcsWdRRLw/EroJzAWDQ0ihn8HriEI/cOylKVTJ5c0B3A9hIp/AoNuUyC0ngP01uFr+2N/2F+3JW5Kh1uiT2jfZpu9avrl6PwEdKMacr/rzpl/CjOhoumBeREC2fhLkdSDgXJD5NsTjaJHiIlmTh25u044Ceou97P1UJJO+tGrr8xActxRE0OFDG6NOdppja7lYw+PsuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by DS7PR11MB6128.namprd11.prod.outlook.com (2603:10b6:8:9c::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.11; Tue, 15 Dec 2026 10:12:52 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:12:52 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>
Subject: [PATCH i-g-t v3 4/4] tests: Use ARRAY_SIZE() for sizeof(a) /
 sizeof(type) element counts
Date: Tue, 15 Dec 2026 11:12:56 +0100
Message-ID: <540141fbe2ed8440084e4b8f32c3cf653660dc21.1797328495.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797328495.git.sebastian.brzezinka@intel.com>
References: <cover.1797328495.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR10CA0110.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:803:28::39) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|DS7PR11MB6128:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f44b2a7-c2f2-41f6-93e4-08df5a93fa4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: +bPuy6KBp8IjYg/5BBsjC5EpctQlF4taLeBP1MypVvqhtave+Cjx28SEputgVi6ukETL+4kodFGgkEDxI4wY815ElqrdXwuTOYO54S516UBHWkBa7HsMyCHbvhy8fTmEpuGTRgEGAIhJ8UzhRp6fyS160t6SubeSUqfKw1YkIQucOlzJcUtL6I97jq39iVe6CD7Adq3MjbC/l6rjvAWQPVwkkA3C2uhtPwnbRyf3hsjnDtT0LGOK6306thqt/i3CfhW49LquCX5NyGWrvrj3gnOogn1Hlwk8f/nAmA3j4tDqczHXKTfbifOoUVqvbR8gYuWn5m3ijPjCCiK8eXZO6k6/bdgOpeCdrrsZXDAppOQGRcVulAEdAsvJSpLoFkAajC1sUB2gJlr4CwBRuT8tWquwtQ93C1bv3b7Tiw539U1gNJJ7nCV4mFTOyLny8h06HcjB7iiM02Xl6tlDCBrStBLIcfqfN6hLvLiBTw12PStXI7ohXNFh5BVai6YL8Dr7nUjgkv2YYK9ZrnIn1R2+ljlS1dZYfWZHA4z/uhdG1aj39VKOLpbjCQGZAXH3LikOxH6eQLQA83S3rWIQYcR0NFKzORElEb6yNNsvTpDoNjFZM62acS1ZW/MW8P88hbkKdBtepn7y1wjafOfY2la4lTZYWE7/yZ0JGxp/b3bsJSc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Bsqn5SQ1er/l9XeCF29sVvrq6UcY3LHPozINptdHGBANm9yLk5wxcpzCcW94?=
 =?us-ascii?Q?kEeeM/aZXBDhP3ZyU64Rcftz0uHPaSa95rjj/MoDS9QRiMRBNFrck03WLAiH?=
 =?us-ascii?Q?Ewt96Y6J0JVnKWNBLxgWih7RhxweARH2sx/FDTSqudqV5U4F5/8cXpaonDe5?=
 =?us-ascii?Q?h28EeuWYpMz1iR8lIhWpF/izUgcXxPLfjDaAHWOD+m/85oO4q7Gvo8NItyyG?=
 =?us-ascii?Q?S5adDVHti2D0yypZ9ToHweGPndPhH+xpuA+3GYRh0XgyescfsY6qljFbl79G?=
 =?us-ascii?Q?4bFY1+F9Tiz1sSdCJD866BHXpJGxUv1QRxX2DyuxboyOzUINHP6WvJRV0OPt?=
 =?us-ascii?Q?PLE1mNDxXgZJ7jmqtLZA2842DnKb162V9cQggoECCJNETVX+SuultKeUf5lH?=
 =?us-ascii?Q?HtdwxWDKhUCt2tlXr5BZ41ykYdLTAGw8sihrhOCNntfpzJb6bN2DRMfUahai?=
 =?us-ascii?Q?OSwcYSwEhylgFJbaMXSgEVOqYzNqMqZINo9zouS+pdjGe0AvzVzxFsgzEbeR?=
 =?us-ascii?Q?AU8T/usYTYzGTy+eenk8QFzr9EPICKneEwF0ml75SbKkCi4zLH6SRA2sTSK+?=
 =?us-ascii?Q?YL8kKsiEMuV0TLB2p9LAYG0p0a7uqNBtGLMdRHFRqAgrJyLXDpM5FeS0VmRu?=
 =?us-ascii?Q?pc1spUMChPEF1iyCgBikPfz7KWVfVc7JTITJ6U32w0BFCYBJAyxkHpCbbNeh?=
 =?us-ascii?Q?jhLym2n0Bm6n7pWeJBTL83+tccSN20Q6m/PEncBRYsQVWj2VqR/43xR4XAss?=
 =?us-ascii?Q?cQbITxEN/c/2osSkpbHWOB3AzeT9BJS7RL0owozOKbX/iYxx5h6J1Y0/IPPa?=
 =?us-ascii?Q?2/lCXWjiqy7c30WCAz3THL6aqgHjUn/ILm69CrLZnWh6Myp8SnJoUho/dW5D?=
 =?us-ascii?Q?9HMjtA99w12+ayGxJ4Ns2A32PQ+LWaRboT9dZH7tojcjRR7zw30rEFsjxJjL?=
 =?us-ascii?Q?ffZ7/serrueySoGOZudPjjUADizRPKTlzYZgM572omxG41x22Q9xSp+txNaU?=
 =?us-ascii?Q?zyaHR7uGHM8HA/GPJ9lsnaD9ZX8Gt5IF/b3OHNXZkxRsRqlz5VwBFGXZG0rU?=
 =?us-ascii?Q?HV6lzL76pttmon6TI6k1Lm8DK/sUPbtDY3kJiHt0ccJxgbEffiDfqO0kG/At?=
 =?us-ascii?Q?X4dpjwthhmzrWgmw3XRxi6iqqBa7oik5kwY4sIgpdliN/4q0pi0NmwJHTmjb?=
 =?us-ascii?Q?7IX76zPbU1zQvsdCVAT7NEsx0+Dia405EmzXPrQgqx+cwHlkDtstgk9R2QF1?=
 =?us-ascii?Q?MhPBT6xP1ycPVy/fyC/hpp83pEzi2D9a6OEXOdYVc9nSdzVTaIkczLevIZZF?=
 =?us-ascii?Q?QEfazB3CpHyGeryE+73Liog2Bow1CrAdZ3/E9GQ4YWFBEQ/nAJV5vdZ7mibp?=
 =?us-ascii?Q?k1jhiuQTWTUEm/p1lUIINjGY9z3sLKhSt0JX/ao55b685jF45I3MYnMeOuPw?=
 =?us-ascii?Q?ku2KD3J8wC56GaCqwsNNlQbrkyuJx65tHJgiQ29JzNKJiJ6r9QNOrnjE8Lxb?=
 =?us-ascii?Q?aekLVnRP70rTm9HpD/8nr9tkirxztkMf5dJIIvmNTK0yH4lyMvHM0jO+CD1L?=
 =?us-ascii?Q?wAy2yUCmOr0iZMiZxSEcwKrAQC6R7jSOEP3Wa614OOD0utDvvuVwZRd7XsMb?=
 =?us-ascii?Q?kDnkOn6HKNREGLt3qUALRBvRxxDeBopY6u34pSvaAeGbfqVKolBo6zj4fdLD?=
 =?us-ascii?Q?g38AkcHszOL62b2kSMoRTBmz68rzWDwOZNrnmhQ/gPyoZt1ZT2ObI1v0rTdZ?=
 =?us-ascii?Q?gNiiNKnHXWx5CbQlGsuprCERj1HN2WA=3D?=
X-Exchange-RoutingPolicyChecked: YW0gi05dmbA5NsAeGgNGCj9OaR/O1ypGR/PCz4sq5oRiDh6AudAn+S5WZYUI7vARYbCEUZJmqAC+zC30Fc8Hrt/T4ke4P/YwfSQhp2JVcKD0BskaM+Rpko5oKfV13mcdd8myWxG7Pf3ppBCjRXnuDPR4pCJJrFggs+DTskh7zVAzQBwggNJMkB4F25DtJkfIwdvNffga3SaTYsSZBQg6A6Pn2U1DkP3vR8P2LUIMMo5m4wd3WBJbZx/lRSgEDO+VrznEa+ocxwEOkmkhF5q+By/gmA5SJ2PPF+VQwzroH/i2kUV0bCLzv1Yzm01CTaYSZo1nNF4ssYdHn5wfVc4YUQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f44b2a7-c2f2-41f6-93e4-08df5a93fa4d
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:12:51.7450 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WSJjSCy2RO+vtpcCIsqFMgNdQbPAO+P1uGDXExFNnPn+7f14CDKrvrngOcJxObEHkch0xSTAiECrmQizXMD+utS4ErikqQ0wXpDiVdHlRiQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6128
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the remaining places that compute an array element count by
dividing by the spelled-out element type instead of a[0]. The element
type matches the array in each case, so ARRAY_SIZE() yields the same
value and survives a future change of the element type.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tests/chamelium/kms_chamelium_audio.c | 5 ++---
 tests/kms_writeback.c                 | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/tests/chamelium/kms_chamelium_audio.c b/tests/chamelium/kms_chamelium_audio.c
index 4aaa11386..16ecaf7ea 100644
--- a/tests/chamelium/kms_chamelium_audio.c
+++ b/tests/chamelium/kms_chamelium_audio.c
@@ -113,8 +113,7 @@ static int test_sampling_rates[] = {
 	/* 192000, */
 };
 
-static int test_sampling_rates_count =
-	sizeof(test_sampling_rates) / sizeof(int);
+static int test_sampling_rates_count = ARRAY_SIZE(test_sampling_rates);
 
 /* Test frequencies (Hz): a sine signal will be generated for each.
  *
@@ -128,7 +127,7 @@ static int test_frequencies[] = {
 	300, 600, 1200, 10000, 80000,
 };
 
-static int test_frequencies_count = sizeof(test_frequencies) / sizeof(int);
+static int test_frequencies_count = ARRAY_SIZE(test_frequencies);
 
 static const snd_pcm_format_t test_formats[] = {
 	SND_PCM_FORMAT_S16_LE,
diff --git a/tests/kms_writeback.c b/tests/kms_writeback.c
index b5e3b4975..2333b071f 100644
--- a/tests/kms_writeback.c
+++ b/tests/kms_writeback.c
@@ -112,7 +112,7 @@ static bool check_writeback_config(igt_display_t *display, igt_output_t *output,
 	width = override_mode.hdisplay;
 	height = override_mode.vdisplay;
 
-	for (i = 0; i < sizeof(fourcc) / sizeof(uint32_t); i++) {
+	for (i = 0; i < ARRAY_SIZE(fourcc); i++) {
 		plane = igt_output_get_plane_type(output, DRM_PLANE_TYPE_PRIMARY);
 
 		if (!igt_plane_has_format_mod(plane, fourcc[i], DRM_FORMAT_MOD_LINEAR))
-- 
2.56.1

