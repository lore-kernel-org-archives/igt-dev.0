Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8F0606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LGurkYLK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0289110FA15;
	Tue,  8 Dec 2026 13:18:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD63710FA52
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735323; x=1828271323;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=cBQqEUSvUmqdTjCoT9TgMYuOfimvEExK2LqbQFB5kdU=;
 b=LGurkYLK1bkZyhFFNLWe6MsHwweNjzSPq6LPPf0RAlLWLh2CWI4MP6H+
 BRpaThH+VhJTEE0QvjM/X28Nl5A2Biye6W5MSuzOMYEXE33Fw2LMpqIsH
 oez8iICISRZ8+E744yqjKHPv1pP6LMUxA2LJ0NZDbMSes3yyMOaXoqK9b
 i4lP4c2/CSUCFTKOgw/aIAM4/PZdxP1hFkZ3OiqTVcqdE6C+aNC3L6ttP
 0GEd9PNfLR9FPmpTN5u65eQdrtJbW/cLhKNaTaCMJh1l1mUP+qWtoCq3b
 pqb5qCqMB61XUTBbUjResisSua8EpASGmJvSc3UNp+/2E26qh3O2mLg6z A==;
X-CSE-ConnectionGUID: H9Q2P2KkRIOIT1rjXe2bmA==
X-CSE-MsgGUID: v3ov4k67Tka+ZgxdT/Iepw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5679201"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5679201"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:41 -0800
X-CSE-ConnectionGUID: Nm3vN0ZMRoqGhJWOd8Snng==
X-CSE-MsgGUID: NH8Hxl8dSP2W28aota8fHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15455032"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:41 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:40 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:40 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.50)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kJG6S72sSaEitt6UAfxcVlBPm61N7Ck520G5i8m9kQxiARd1a2om2kVVMu2tdwLSqI48AAVgo+1mSCJMmQOvCjdmxeLD7WaDialNgCjTOcTHVEHxBjNh1JTpccmtHCJtr/Rnr4CbIygGbS9due6+anIW7d0VejAqC1JKV6nTqawaQf6ZuTOrP+n4hm+7tnDbOwyqEEerwwE8odrdbcmGWrG+tMKAR0otUiEINEQ/8zXUA86R428UOUFxtUqgJaSXapxm7xOK3qHsYpS1HRyd1kdIjPo1qT5eMEgErIVJtzMKckTGruRkHihMp4E7uim5r1SEwr059H7RaB920V4nOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cBQqEUSvUmqdTjCoT9TgMYuOfimvEExK2LqbQFB5kdU=;
 b=DxpRV34OXmg+Obsm0WpMdi1MDsQdmwVjJQANScNABlegvil9ed7RVJc8zd81bMt2C0nfn250QdDGjLm8OIEwPK4YAXNVXvIMgiEkvPYzMD1rUswjBxW+z33tWjV3y53JwVVTlfIAmEPXUnt+F1IOgiUG/++iNN5VfHMUwyob7+VZDt3VvADnxWNqlTr4qbdw+BR9ceZGT4WobKFECbdMyvTbXVpByVYIFd6iv+BrUZvq8eopshJHYFqciZ+0lJ14K2s+308agnX2Pvc+IBEM5NytlGRmr+k5lrOwAEj8FK7BPj2SVbwOxmnAKaOMOU8IymiejOvFJeRg4h2H4NZmEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:37 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:37 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 04/12] lib: add igt_gputop helper library
Date: Tue,  8 Dec 2026 14:08:28 +0100
Message-ID: <82f7a386b84f82a574d84a1adb28363a2060dc85.1796734916.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796734916.git.sebastian.brzezinka@intel.com>
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA2PEPF000008A0.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::64d) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SA0PR11MB4688:EE_
X-MS-Office365-Filtering-Correlation-Id: f1d79ef6-45f4-4ff6-bb49-08df552c5f1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|5023799004|6133799003|261009223027099003|3023799007|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: apySSyAKty8dBAgo8EI4j4y2zrmP2ANv1La4xxOZXNOb4m/BaxeG2paF4gx8XELcZz44x9yT9Wm+jMCJGLTBrk7Zv34CfSJh4RRMAJPAHSq2XO/d6yJph+YZvytnEEdN57Y5FTGR+FRP96YAZpjK9+J2q95x+N8r9u3zlpF1jAdt82+9uZEiKsX4lUG/z43JEO4hvkdOWGhaVjHoXpsU0rBN/f0piOJfnVrRryVpZQawPEVOqqFJmOYANv/pi8E7L2QoZj35oPceU3MP0/cTON6CrrCyXK8t8TR9sW8yDjWl0XqvwEiQ8p/yDZ3Qc1sleuLSVSBJDeTjwpsVxnbqZfcGS1Juzz5Ypidtvqf1m5SW32QFP4ZcWpnHmWwrhS+9/pEuBYkVQf2IoDoRkbtR4LUROLLK/K3a9aRny4etDwgjl1FK/aGHVhq/54ELxJgSHN2L1RsQYOKt/oUcJfSd/dlgylboY3t7b4fN5IGZCrCaV2cmGIJyWdxjlG/orlLDwIvhiI4A2ybFFAQfYLWx9k2rkvgTNvtFKRSYODehbL2y1SQNrqHbMk9a91X7fPHK8FUuWwgk7/pUOJVNhF4bONYg4ZXAG1r8yTJrOY9KbYPKqBs1xpd4FjoR0jEqFO3taaQf9V7DyPv6Z1OnFfyWsCFC+JTVD649Lm462D4L/90=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDhScWxOdldDQTRhd0lIbGNGUHJuZE9SRE9CemNPTVVjL3FBNmFMbnJNbVdv?=
 =?utf-8?B?UnJqNGNsRHRSTWwxSGVrbTU1THFEN3NzMXQvcVJMOUk3U1lvRmZVK2JRaXFn?=
 =?utf-8?B?VHVsT0thZW5uSkc4VlFQRFNIYTJReDFKL2pPVGVEOUdLR0o4K2IrN1c4cWhy?=
 =?utf-8?B?ZUtRb1ZLblVkMlNaT29hSTR5VGxpNUNoaE1ZVkN2dVFDckt6dk1qWHJFQ0dR?=
 =?utf-8?B?dEErbEdrNFV3THM3Q05kL1lQUkhMbGVDcDgwa2p3OWlrRjQvMkZVMkQreVJw?=
 =?utf-8?B?OGRWbFBKcTl1T1VISjZ4akFtaXhKZnZ5bDZRT2JMd2c5UTFDSkhlVHd0VTNS?=
 =?utf-8?B?cTZzUUpLTDZNNHl0MHRyWFNNemdRMGIyMWJJRnBFeUVVMmwyOE44aHY1czk4?=
 =?utf-8?B?N1R3S1MvTXJEemROb2hiaGIzbGQ4MU9NS2QxSFM5TmZZS0JCUzc0KzVmUDdL?=
 =?utf-8?B?dmc4K2RTUi9SVDVSM01BK0dFbW9uNm9hczJ4N2JDT0g5YURnU2lqYUFrZnVP?=
 =?utf-8?B?YW5vWmw3aFp5WVFZL09MeW5CQi9BcFFZdWpORGFITlpTRzdqM1BuU1Bldmk3?=
 =?utf-8?B?MHE4SlJ5bWFDNHhiL2ZRL2d2NFpCcXBmbnJFTXRndHlwdktWRTlYWXVndW1j?=
 =?utf-8?B?QmVFVmVFUFlqNXgrcjFDazg3K1FQK3NOUGV5a1Z2UEplMmdwcUI1TUhPVEhC?=
 =?utf-8?B?V0ZNZ01aY0dCVW1ZZ2M4NkMyazNIUkpNeS9lLy83NnFybU53WEpDenB2UnJ6?=
 =?utf-8?B?NE1BUmJXelFmVThSM2hLNnIyYXY2Mk0zbDJPRnJlNVNEUXFia2oxK1hqOXhP?=
 =?utf-8?B?S2JhVHFsa1puOWNXTUlxU2kxN3RnV3FwZ2pPbGhMWWRDK3FJcURkQ2ZqNjI4?=
 =?utf-8?B?VUJMUmIwZWFya0I2YndjS3ZYcDcxa0lRc3FsV3I5eHhtMTNvWS9wVHJWaGFn?=
 =?utf-8?B?UFJpN2U2eXVFM0F3eTA3WkU2N281NEZYOVFYblRDcU4vNTJaQXB6Ym9McitM?=
 =?utf-8?B?UEpLZXZxV2FwRVBFc3VxQzF6bFB1V1RhVTZyZUYwbE9WdCtBSEZEem1iZFhV?=
 =?utf-8?B?WlFRYytZM01aWnd6UC91SDFXcUQvdnZmNGdSQVVnY1BMb1VPZHhCWWVLbXFL?=
 =?utf-8?B?QWpCdXkwclR2eGxySjAyRU0yYlE3azBNL0h2NVZCOU9Qb1NQejh5UDVuamlG?=
 =?utf-8?B?SkpyNGI1VUpCSjV2eGtLNmxkWkRzLzlqN3hHL0h4TVpxcU44c2Nib3k1QVdk?=
 =?utf-8?B?K2UrWEQzVzR4ajh0TGlXblNOZU0xQ1B4TzFGcVhxMmZPZWRGK2VZTzZaS2NS?=
 =?utf-8?B?eGdpem0xYzFLNC9td2Yzb0lwYUFXOExCdXRyQTFzZlBkVjZmYitDQm1iSUZw?=
 =?utf-8?B?MXNsUHFDQXJ1NGF6OEtmUTluQ1Z2VG1TQWdwZFJOcWd0WklxUCt4UURwK2lh?=
 =?utf-8?B?eE1CUC9mL1JVQ1kyaUlNM1JMZnExZVZucFhlUlVCOGJiZld4RDJSU1FvK3Z2?=
 =?utf-8?B?ZzYxempMZll0V0dxQ2dJUDlVRm9taktPb2c5cWRlanBPVWF4ZVpzOTdWL1ZW?=
 =?utf-8?B?eHJwUm0vNkJaRWRkVWJjdTBSOXJGS21jUEMySmVwWVoyeENiVWRkN09oNTF4?=
 =?utf-8?B?clF5S2ZOVjZ0MHNTbElVTWhsaXNwK3BtZTF6Zm9ocEdYQ05OUzN3UU5zYzEz?=
 =?utf-8?B?dVZjRXFpVTNRTEt6U3NPRVVGMCt3dE9hN0tXUmxnZjFtczRHdFEzZzBSZFVI?=
 =?utf-8?B?dU5FUnB6K1pzQzNKM21LeUdNN0hRWHQ1dVhGRk00dDl5cnNDUlpjamJyemly?=
 =?utf-8?B?bXBjT0Jzdmo1cTVXd0ZFVmtOT3IzU1AxQ3FScjVLSkJzOWMyOTRhU0FRbEVr?=
 =?utf-8?B?aHJtMmRDcVRDZTM2R3RvbkFReEtBdW82a1oxLzdIekcrSzlVWDVBdXczMVox?=
 =?utf-8?B?ckcxeVBTby9JditYVUgwRnF4MGFON2EzNENkd1dNdm93N0tXdThHa2Q5Y1Z6?=
 =?utf-8?B?clYyNEtEYUw0TXpNVTBCVERrSEZQTUJkbjdnOXUycVpoS3F1bkN2OFRyUjR1?=
 =?utf-8?B?UDVhRWZGaVFyK0pUODR2YkxHNDVSbGY4WGdKQ0R0NmtobnNVUnh4bUpMQTJY?=
 =?utf-8?B?Z09GVGdmMStHMTh1ald5QUM3Sm02V1hNc21GdjdtcDFQUlZONE4xUDhEY2x0?=
 =?utf-8?B?M1hKNWEvdVdHeW1qb2U1VWVHMU10QkV3ZzVxZVFrVmtBaFRBOFN4bjBqS1JM?=
 =?utf-8?B?WXpJZVM5cTlib0FyNFcxeEZwck9GeWxrcjBmWVZRaDFVdHZuRm0xZjVVWFRZ?=
 =?utf-8?B?dzJaM3pNa3dUY1ltQ3MzTCs4OUNDTktGQm1VSWpPckhXT3phWWJ2cjNYbjlz?=
 =?utf-8?Q?xoR79Xj2U95E5i48=3D?=
X-Exchange-RoutingPolicyChecked: FpxRF7ZGfvy546hO7jZnm04oClLTmfBuIfYPStqO6C5YPbyZmcQWVXxdrVT4PcyIcn5gNfLRf9Z4zAU0c/rVPUFnXiPW2aJDZ+RfGVupC8T+IVaGPaPmaHG+ly2+cwjfre+8mpy8tcIyCKfBmAIKIn+k/yQ+4j5NNEnv0SoTdGLsWLBXZwpRzjoh0QLbjJLsGbceLO/3j57/B8tTk7rXTTU+lgobgpL3zpMzePje3SxHq2d1+Cs870Edpu50ouzypIwV9QChx0/wuU/nY75moIqegKdE0ZFJCsQEfZ8Om8sStm1agcEMpB+kZ/btx+0OBcLSpUUiDHg/GB0o+KH3Kg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f1d79ef6-45f4-4ff6-bb49-08df552c5f1e
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:37.5297 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OsFnVFQMIX2T3vpiD/19jgPU1fgSdcKw7Un2qsHS89yw7zpLIVhzfA50C46srFBQMLep/XkZlvaZcLiHvt7BZWzbT8oa+9WFS/yNpg75zKI=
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

tools/gputop and tools/intel_gpu_top both open PMU counters as a perf
group, read the group back, and print engine class names, and both order
engines by (class, instance). Each tool carries its own copy of this.

Move these driver-agnostic pieces into a new static library so both tools
can share one implementation: PMU group open/read/update helpers, engine
class display names, and (class, instance) ordering. The percentage bar
and footer helpers that gputop uses for rendering are included as well,
so the xe and i915 gputop backends can share them.

The read helper reports failures through its return value and does not
print anything, leaving error handling to the caller.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 lib/igt_gputop.c | 265 +++++++++++++++++++++++++++++++++++++++++++++++
 lib/igt_gputop.h |  79 ++++++++++++++
 lib/meson.build  |   9 ++
 3 files changed, 353 insertions(+)
 create mode 100644 lib/igt_gputop.c
 create mode 100644 lib/igt_gputop.h

diff --git a/lib/igt_gputop.c b/lib/igt_gputop.c
new file mode 100644
index 000000000..040138f90
--- /dev/null
+++ b/lib/igt_gputop.c
@@ -0,0 +1,265 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <assert.h>
+#include <errno.h>
+#include <math.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "drm-uapi/i915_drm.h"
+#include "drm-uapi/xe_drm.h"
+
+#include "igt_perf.h"
+#include "igt_gputop.h"
+
+static const char * const bars[] = {
+	" ", "▏", "▎", "▍", "▌", "▋", "▊", "▉", "█"
+};
+
+#define BAR_SEGMENT_WIDTH 8
+
+/**
+ * igt_gputop_counter_open - open and register a single counter within a PMU
+ * group.
+ * @type: PMU type id, as returned by igt_perf_type_id().
+ * @counter: counter to open, with ->config already filled in by the caller.
+ * @num_counters: running count of counters successfully opened in the group
+ * so far; incremented and used to assign ->idx on success.
+ * @group_fd: group leader fd; set to the fd of the first counter opened
+ * (caller must initialise it to -1 before opening the first counter of a
+ * group).
+ *
+ * Return: the counter's perf fd on success, or a negative value on failure.
+ */
+int igt_gputop_counter_open(uint64_t type, struct igt_gputop_counter *counter,
+			    unsigned int *num_counters, int *group_fd)
+{
+	int fd = igt_perf_open_group(type, counter->config, *group_fd);
+
+	if (fd < 0)
+		return fd;
+
+	if (*group_fd == -1)
+		*group_fd = fd;
+
+	counter->present = true;
+	counter->idx = (*num_counters)++;
+	counter->fd = fd;
+
+	return fd;
+}
+
+/**
+ * igt_gputop_read_multi - read a group of counters opened with
+ * igt_gputop_counter_open(), in PERF_FORMAT_GROUP layout.
+ * @fd: group leader fd.
+ * @num: number of counters in the group.
+ * @val: output array of at least @num elements. Left untouched on failure.
+ * @ts: optional output for the group read timestamp (second uint64_t in the
+ * perf read buffer); may be NULL. Left untouched on failure.
+ *
+ * Return: 0 on success, negative errno-style value on failure. Nothing is
+ * printed on failure; reporting the error is up to the caller. Callers must
+ * skip updating their samples on failure: feeding zeros into
+ * igt_gputop_counter_update() makes (cur - prev) wrap and reads as 100% busy.
+ */
+int igt_gputop_read_multi(int fd, unsigned int num, uint64_t *val,
+			  uint64_t *ts)
+{
+	const size_t buf_size = (2 + num) * sizeof(uint64_t);
+	uint64_t *buf;
+	ssize_t len;
+
+	buf = malloc(buf_size);
+	if (!buf)
+		return -ENOMEM;
+
+	memset(buf, 0, buf_size);
+	len = read(fd, buf, buf_size);
+	if (len != (ssize_t)buf_size) {
+		int err = len < 0 ? -errno : -EIO;
+
+		free(buf);
+		return err;
+	}
+
+	for (unsigned int i = 0; i < num; i++)
+		val[i] = buf[2 + i];
+
+	if (ts)
+		*ts = buf[1];
+	free(buf);
+
+	return 0;
+}
+
+/**
+ * igt_gputop_counter_update - push a freshly read raw counter value into
+ * @counter, shifting the previous "current" value into "previous".
+ * @counter: counter to update; no-op if it was never successfully opened.
+ * @val: counter value array as filled in by igt_gputop_read_multi(), indexed
+ * by @counter->idx.
+ */
+void igt_gputop_counter_update(struct igt_gputop_counter *counter,
+			       const uint64_t *val)
+{
+	if (!counter->present)
+		return;
+
+	counter->val.prev = counter->val.cur;
+	counter->val.cur = val[counter->idx];
+}
+
+/**
+ * igt_gputop_counter_delta_percent - percentage represented by the counter's
+ * delta between the last two samples, i.e. (cur - prev) / divisor * 100,
+ * clamped to [0, 100].
+ * @counter: counter to compute the delta of.
+ * @divisor: normalisation divisor (e.g. elapsed time in ns, or a "total
+ * cycles" style counter delta computed separately by the caller).
+ *
+ * Return: the percentage, or 0 if @divisor is zero or the counter went
+ * backwards (e.g. after a reset).
+ */
+double igt_gputop_counter_delta_percent(const struct igt_gputop_counter *counter,
+					double divisor)
+{
+	double delta, percent;
+
+	if (!divisor || counter->val.cur < counter->val.prev)
+		return 0.0;
+
+	delta = (double)(counter->val.cur - counter->val.prev);
+	percent = delta * 100.0 / divisor;
+
+	return percent > 100.0 ? 100.0 : percent;
+}
+
+/*
+ * i915 and Xe both number their engine classes the same way (render=0,
+ * copy=1, video=2, video-enhance=3, compute=4), so
+ * igt_gputop_class_display_name() can serve both. Assert that at build
+ * time so a future UAPI divergence fails loudly instead of silently
+ * mislabeling engines.
+ */
+static_assert(I915_ENGINE_CLASS_RENDER == DRM_XE_ENGINE_CLASS_RENDER,
+	      "i915 and Xe RENDER class values must match");
+static_assert(I915_ENGINE_CLASS_COPY == DRM_XE_ENGINE_CLASS_COPY,
+	      "i915 and Xe COPY class values must match");
+static_assert(I915_ENGINE_CLASS_VIDEO == DRM_XE_ENGINE_CLASS_VIDEO_DECODE,
+	      "i915 and Xe VIDEO class values must match");
+static_assert(I915_ENGINE_CLASS_VIDEO_ENHANCE == DRM_XE_ENGINE_CLASS_VIDEO_ENHANCE,
+	      "i915 and Xe VIDEO_ENHANCE class values must match");
+static_assert(I915_ENGINE_CLASS_COMPUTE == DRM_XE_ENGINE_CLASS_COMPUTE,
+	      "i915 and Xe COMPUTE class values must match");
+
+/**
+ * igt_gputop_class_display_name - human readable name for an engine class.
+ * @class: engine class; i915 and Xe share the same numbering.
+ *
+ * Return: a static string naming @class, or "[unknown]".
+ */
+const char *igt_gputop_class_display_name(unsigned int class)
+{
+	switch (class) {
+	case I915_ENGINE_CLASS_RENDER:
+		return "Render/3D";
+	case I915_ENGINE_CLASS_COPY:
+		return "Blitter";
+	case I915_ENGINE_CLASS_VIDEO:
+		return "Video";
+	case I915_ENGINE_CLASS_VIDEO_ENHANCE:
+		return "VideoEnhance";
+	case I915_ENGINE_CLASS_COMPUTE:
+		return "Compute";
+	default:
+		return "[unknown]";
+	}
+}
+
+/**
+ * igt_gputop_engine_id_cmp - qsort-style ordering of engines by (class,
+ * instance).
+ * @class_a: engine class of the first engine.
+ * @instance_a: engine instance of the first engine.
+ * @class_b: engine class of the second engine.
+ * @instance_b: engine instance of the second engine.
+ *
+ * Meant to be called from a caller's own qsort() comparator.
+ *
+ * Return: negative if the first engine sorts before the second, zero if
+ * they are equal, positive otherwise.
+ */
+int igt_gputop_engine_id_cmp(unsigned int class_a, unsigned int instance_a,
+			     unsigned int class_b, unsigned int instance_b)
+{
+	if (class_a != class_b)
+		return (int)class_a - (int)class_b;
+
+	return (int)instance_a - (int)instance_b;
+}
+
+/**
+ * igt_gputop_n_spaces - print @n literal space characters.
+ * @n: number of spaces to print.
+ */
+void igt_gputop_n_spaces(unsigned int n)
+{
+	unsigned int i;
+
+	for (i = 0; i < n; i++)
+		putchar(' ');
+}
+
+/**
+ * igt_gputop_print_percentage_bar - render a "|NN.N% #######  |" style
+ * utilization bar in at most @max_len columns.
+ * @percent: value in [0, 100] to render.
+ * @max_len: total width budget, including the leading/trailing '|'.
+ */
+void igt_gputop_print_percentage_bar(double percent, int max_len)
+{
+	int bar_len, i, len = max_len - 1;
+	const int w = BAR_SEGMENT_WIDTH;
+
+	len -= printf("|%5.1f%% ", percent);
+
+	/* no space left for bars, do what we can */
+	if (len < 0)
+		len = 0;
+
+	bar_len = ceil(w * percent * len / 100.0);
+	if (bar_len > w * len)
+		bar_len = w * len;
+
+	for (i = bar_len; i >= w; i -= w)
+		printf("%s", bars[w]);
+	if (i)
+		printf("%s", bars[i]);
+
+	len -= (bar_len + (w - 1)) / w;
+	igt_gputop_n_spaces(len);
+
+	putchar('|');
+}
+
+/**
+ * igt_gputop_print_engines_footer - print the trailing blank line after a
+ * per-device engine listing, honouring remaining console height.
+ * @lines: number of console lines used so far.
+ * @con_h: console height in lines.
+ *
+ * Return: the updated number of console lines used.
+ */
+int igt_gputop_print_engines_footer(int lines, int con_h)
+{
+	if (lines++ < con_h)
+		printf("\n");
+
+	return lines;
+}
diff --git a/lib/igt_gputop.h b/lib/igt_gputop.h
new file mode 100644
index 000000000..514c0c833
--- /dev/null
+++ b/lib/igt_gputop.h
@@ -0,0 +1,79 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef IGT_GPUTOP_H
+#define IGT_GPUTOP_H
+
+#include <stdbool.h>
+#include <stdint.h>
+
+/**
+ * DOC: igt_gputop
+ *
+ * Helpers shared by gputop and intel_gpu_top:
+ *
+ *  - sampling a group of perf/PMU counters opened with igt_perf_open_group()
+ *    and computing deltas between two samples,
+ *  - looking up human readable engine class names for i915 and Xe,
+ *  - ordering engines by (class, instance) for display purposes,
+ *  - rendering a textual percentage/utilization bar.
+ *
+ * The library does not model a "device" or "engine": callers keep their own
+ * per-driver structures and embed struct igt_gputop_counter in them.
+ */
+
+/**
+ * struct igt_gputop_pair - current/previous value pair used to compute deltas
+ * between two consecutive samples of a counter or group timestamp.
+ * @cur: most recent sample.
+ * @prev: sample taken before @cur.
+ */
+struct igt_gputop_pair {
+	uint64_t cur;
+	uint64_t prev;
+};
+
+/**
+ * struct igt_gputop_counter - single perf/PMU counter tracked across samples.
+ * @config: perf event config value (as found in the PMU sysfs "events" dir,
+ * or built manually by the caller for parametrized events).
+ * @idx: index of this counter within the read buffer of its group leader,
+ * assigned by igt_gputop_counter_open().
+ * @val: current/previous raw counter value, updated by
+ * igt_gputop_counter_update().
+ * @fd: perf fd for this counter (equal to the group leader fd for the first
+ * counter opened in a group).
+ * @present: whether the counter was successfully opened.
+ */
+struct igt_gputop_counter {
+	uint64_t config;
+	unsigned int idx;
+	struct igt_gputop_pair val;
+	int fd;
+	bool present;
+};
+
+int igt_gputop_counter_open(uint64_t type, struct igt_gputop_counter *counter,
+			    unsigned int *num_counters, int *group_fd);
+
+int igt_gputop_read_multi(int fd, unsigned int num, uint64_t *val,
+			  uint64_t *ts);
+
+void igt_gputop_counter_update(struct igt_gputop_counter *counter,
+			       const uint64_t *val);
+
+double igt_gputop_counter_delta_percent(const struct igt_gputop_counter *counter,
+					double divisor);
+
+const char *igt_gputop_class_display_name(unsigned int class);
+
+int igt_gputop_engine_id_cmp(unsigned int class_a, unsigned int instance_a,
+			     unsigned int class_b, unsigned int instance_b);
+
+void igt_gputop_n_spaces(unsigned int n);
+void igt_gputop_print_percentage_bar(double percent, int max_len);
+int igt_gputop_print_engines_footer(int lines, int con_h);
+
+#endif /* IGT_GPUTOP_H */
diff --git a/lib/meson.build b/lib/meson.build
index 3848db03b..78375f454 100644
--- a/lib/meson.build
+++ b/lib/meson.build
@@ -421,6 +421,15 @@ lib_igt_perf_build = static_library('igt_perf',
 lib_igt_perf = declare_dependency(link_with : lib_igt_perf_build,
 				  include_directories : inc)
 
+lib_igt_gputop_build = static_library('igt_gputop',
+	['igt_gputop.c'],
+	dependencies : [lib_igt_perf, math],
+	include_directories : inc)
+
+lib_igt_gputop = declare_dependency(link_with : lib_igt_gputop_build,
+				    dependencies : [lib_igt_perf, math],
+				    include_directories : inc)
+
 lib_igt_tools_stub_build = static_library('igt_tools_stub',
 	['igt_tools_stub.c'],
 	include_directories : inc)
-- 
2.56.1

