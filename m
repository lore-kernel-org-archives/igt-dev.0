Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76172606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jhYxEEPZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2837510FAA6;
	Tue,  8 Dec 2026 13:19:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65F0A10FA0F
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735339; x=1828271339;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=AQWV8vQ4XSvuJtXuE55bHQTeL8IsgfPKO0K9ZwglCb0=;
 b=jhYxEEPZEdTLzY1CTijHesqckQCszZ1RUzHyvjK1a0RRf34YIUDeO/t6
 tH/q3yLKCPxeYauGLrFg+yXir/hlKk5qGAhrS/3A0G5A5th7Qw+UU0sDT
 4T+FAqLjlVwL/L6alJMSKyvWwBbfnXqy6PB1W85WEmmVfYzC0qMC+Xhmm
 LZKszDpVbQaXRmVTY0f5kjLDQK2IDgWBZ+CeSfEee7yq0/+h5/aVQpIUR
 AI0xuO9Gm+OIWhQ/LJ5TUTnDWDmmgYWNdp96WU1PqA+050E+aqb4OGT51
 XnKHZ6gas034witK2jsN+NB8cooL0cY8LDYYmW5UHBIu/GB3NO9gT5NKx w==;
X-CSE-ConnectionGUID: JhZr6pYZTyqhioVEgg4fZw==
X-CSE-MsgGUID: BTP1TOpFRQaHVj1zW0N16g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5679233"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5679233"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:58 -0800
X-CSE-ConnectionGUID: sTaizITbTNmVMxlO2P5XUw==
X-CSE-MsgGUID: k+l/s4gcRuOZoPBWSdOFIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15455078"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:53 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:51 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:51 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.69) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iB5j4nvFL5RJqKEwKiW3ahpD4+iCypAkV/9ny/sCwvloJv+0Z+SnO1VbW2sdQ0tljLLsABgIx3cZQ20ic6xQHRO7GXC4mH6FEgNEEI++fcOqw9m4L41ua88KkkfxNLTt84W0MEL+slCHnruMqOW5oAuk/1GSWRfh45FKEY/yD09hBSgkPiGE8VTGth5PnoROOV4y7f4ZhnvM8tvcmCnzQy+8pBOi1QcZlZqIUVyd9ttelUFoPJnKLtQi27cSXTlfeQE0HoOR+Li9gVPtl9Cp1J6GbW7Q1L6Q9p8suKyYAQxTh2BVUewBFtaGP6sf8wYyRQAbwSe5luObUrHEuDzzTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AQWV8vQ4XSvuJtXuE55bHQTeL8IsgfPKO0K9ZwglCb0=;
 b=cgytZehj1XYG1yrRW5NMM8IwkNty3axPcWEtokipx3tjJRQgHEl4Yp2iZS1kFMhXy6gBUBYt9g+0Ea+A72nLVnob7epzKBQ337xw+SvLabMRnBsRzPNJh+4gRpDrOkdFzb/1sA9BjXOUC2zE3tr9+zCpdVC+h2wfEOET7rDUO7mwDLN5OM9FwaBnH5gN8KJKa+sRNqHjZTknKr8jdOfqakmC0r3jgXrQ8tu4LLPMcjwTvStzH0a/mJL4/hDuZe1txYkEsZFsmxdH5tQXIdiVCq8wO0+drZATBusEyfLt1G4nNAsbE0wqymRRJ6oP7AScQnDjZL0DVtfJqOvXIfk7ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:43 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:43 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 07/12] tools/gputop/i915_gputop: add i915 PMU engine
 monitoring
Date: Tue,  8 Dec 2026 14:08:31 +0100
Message-ID: <388f9a48a849d982e211355bad7d426534cc4d40.1796734916.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 808b9e5e-ffc3-48c2-aeae-08df552c62e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261021123027099003|261022075727099003|261022105027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: NqVxds3Bjs966jlQqw6mip4RpxtYTVKWoaRz4oz5HXobe+khARTObFELxGMlt5IGIckSL77Z+69iy+Xwav2b/hzV+CBuBuYYW6o5UUQm0mB+RP7urFmnJI0Qm6SNogFZHndG1LbaiPl2WWxywVvef7aEky8Osr00PVWEQ42xXzrBkHgIl3ZUsgaxo6L9jn563F8PItSg5hlDeNUPgRJzD4/gBJPflh5Yi1sdQhjYm4HO8/ET8bfULrJHZIq234ECiGMpNtXkpCK2EW2kfjmEH4CV8mIOyVQtSxUB8gSRC7grXxS4wr75jpWY3bG2ynZI/pH0ZYE+sof39jmency1XjQ3rCHdfOnAdh28IT34EHIu56e0kW/4/XMMCWAu793coQUZ9ectlpp2Uo1Wh4pfunR7ovyHT0He7FqoUiTVvNKssO6v/Yw9xyjlwPQew7tLVSdkyhawN5OPugm0QQtnu8H4h1kZZRufftIbuB+FDJQ2cMNGEBb/rq6GAuI1EQPQfLJ7/hSWdNbVhoMUqcGbfFSrfr00y/iJ0WSrCYFkWaOHFfK0BBZjzKUkqym6eFlsCmqDkb762q6suAzk37n06xR28ppUs4ePxAcIz30bk9RJNpP63N85wVdIDVD8Y9N1A59MGzC9AV7wm9oVHNAf2naQZWXoC3zSprrz3X1eOnw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022105027099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZERtR2ZYSERaTE5hYm50WUJxN0ZxOFRXdlBSMjZNaVpwcFlYKzJIMGRoSk1T?=
 =?utf-8?B?cFBqL0I0a2toSG5ld0NjMHdYTWgwbW4vTGhzV1E0VWZ2QjEzb3F1S0ZnaEtj?=
 =?utf-8?B?OStTVnlmOVFTVyt5a2tMVDBiZ2FRVXROcW9GeWVaeEhjNGFsMDNOZmdMOUlR?=
 =?utf-8?B?alA5dDhUVWhjb1ZIeVFqdStTbWxOUGQyZlovWTNkN1RwcXVsQU1LTHo2Ulp1?=
 =?utf-8?B?QWdJZWdkR3ZRNkVsMnRlRHdGZG9XVVVieXNVTTFhSS9PSzhUSW5jcExMV1J1?=
 =?utf-8?B?MUttbW5ZRXZnNmwvZGN1L1ZnOU5jdmZHcTh6ejRYdkhpc3dYWGdqemo5QzlD?=
 =?utf-8?B?aXBGQjFvS2ZsZWZpZkxIYnVGbCtva0dCSzk0NU92Zy8wK1FUZHNvMkxDZ0Q1?=
 =?utf-8?B?b29UVGJrYUpQYlBIYjVUQTJCUmhrNGV0N3pyVkIrUXBURzBkdWVRcHFnc1RS?=
 =?utf-8?B?UkxWRlB1WTBROElVcTRVdjVOWS85RUdmVWNJVms5U25pYUlYTDJZeW5OQnda?=
 =?utf-8?B?L2FRT1VJY2kzdzhVc3ZwT3Z3OG1YMHVHOENibGMyVFNpb25KWHJWZVlqd29l?=
 =?utf-8?B?QUptOHViNTFBb0xJLzhYTVhOWmU1bXBrQmZxRk92Q2lEc04zbzlkMkgzbnVN?=
 =?utf-8?B?VEQxeXQxbXJzenVQV0ZvMUMxeWxYMVlWSjZQWVZkaHlRTHFiczFRSDRmajJ2?=
 =?utf-8?B?a3hnUUJyYmNheDZkTWJ5dTlyZTNCTG9reEZiUEx5UWNmUGtDamlRNWxHamZT?=
 =?utf-8?B?TW5TZTlvamxpT1A4azdOalkwY2QvTVQ3dk9OYllsVUhBS1VGcGZJU1c0SlJ5?=
 =?utf-8?B?TzBTaDZ5WW9RZjhmSzdhTENSZm9qaUt5d001Smtwc3ZuVk56M2xza3I0b1A4?=
 =?utf-8?B?cHZ2OS91YWpsS0pBRERkT0F3OGIrMjg0QVQvNlpmbVRnV04yZDdQWTk5T1A5?=
 =?utf-8?B?T2FWU2tZdVJPZ1Bnbi9GRmhwaGRCT09PVjVBQTJpd3ZKV3ZaU3gxSG1KUkVF?=
 =?utf-8?B?Szd4SmptWjZqZEFvaWdoWmhRVEVRRkxIZnl3NktDTWk3MUNLYWhDY0gzcXlZ?=
 =?utf-8?B?T0JHNUFrSitQT2FRN0t4cGlsK1QxaHRDOUgrM2x4WjlISlFadmdvRlRXNStN?=
 =?utf-8?B?aWh0cUx5R2ZhL0o2L2tZZGUxUEVnb3ZBeUJLMUswWkpBdEdmK0xFVlppajVS?=
 =?utf-8?B?R0lIT1JQYzJTcmx0V2lYVXNyVy91N1g1am1wOE9yVUR0aVpVUzBpT1Znb25X?=
 =?utf-8?B?ODhYS2xnL2IxMWxyOCswYnpJb3FiSTV3RjhmV0NZVmxScTNWazllOXJla3Bj?=
 =?utf-8?B?TmwvbTYrZFpGWTBwRzhhZ0FSck56Vi9HbzdnL0Qxckg0WTBGUVJEQXF0UkRU?=
 =?utf-8?B?akpqR0VjdDArNVVLc0dZalkwVnp5MFNudmFjQ2JTVnFKRkRVd215WWNMTnRs?=
 =?utf-8?B?aThTUWI5S1pPUlRBN2IwRVU4YTNlQmIxS1pORExLbGt4VUNHYkswaVBVQjAr?=
 =?utf-8?B?Mk15elpUbjJFaHRrY1VBNW5teDlIbERhOEhkazIreUY2OEl3QXpJMndCdHpP?=
 =?utf-8?B?b1RjNG5rL1Jyc1A2RERXb3c5SlZ3ckdRRGVGR3pPSlBwbzFDR2ptU3FHTjFK?=
 =?utf-8?B?QUt5R2p0N1NJTHVGRTIxbnVOaUp2VCtWaUp5MFlGUW0yTkZleVpkek5ycmkz?=
 =?utf-8?B?VW8welhrSnlXeXRReTV0eFU4U1NDUXFRTFZLaEw0WXo4R2VaQ2c1Sk81RjdZ?=
 =?utf-8?B?MEhBS1JzYW44bXgySUNoQjBSVmttckhNUk5vUG15UGI0RkhLaTZHQ2lKSEsv?=
 =?utf-8?B?b01zVFFMM0pJcTAyTjYwTExqVU8wcFZKRlk5cHBCQ05uaTdSd3ZiS0E4RXp1?=
 =?utf-8?B?N3FCQy9uSk9lQ3RrMTlrbC9aV1p2Znp1ZUx5NWdxcXNGc2RNUkIrWTFNNncw?=
 =?utf-8?B?VjUySHFkTjgzYmRDdlhjcS9mWEJ1dTdaTGdLSmZwOEtFUnBqbkJUNUNDWlRB?=
 =?utf-8?B?ek5XbHFZbFZ3T2Y2c1d1WnhEeDg0TWk0NUovQ2F4MGs4ZGxXdWlmSUxWSVJV?=
 =?utf-8?B?VG1BVFJGSko5TytpdUFNRnlBLzFSK2dYS2xXeU4yaWRDZi9vd3ZMbkFhYTdj?=
 =?utf-8?B?dEMwaytUalRrZGZZeFB0OERUNkE3cXYrOFRlYjh5NVNOa2p0bHY2L3o5ZVly?=
 =?utf-8?B?UXF1QXI4b2txUFl4c2o3ZnFlczF2N1BnWlA0Qmt3U0RLQVl2ODdmRUdHNmtY?=
 =?utf-8?B?ZVJlVTQ2TGk0eEFseGtmajcrQTR3OUxHb1VNYXI0VkxZU3FxVWhKZUFwcFF6?=
 =?utf-8?B?Njh5bzRwaDZMTmZCUm0vU01TemZ1emp1RG9yUi9JWWg3RWQ2MklCL2ZWQ2NS?=
 =?utf-8?Q?7zGvne4wxwdcEi3o=3D?=
X-Exchange-RoutingPolicyChecked: ReOCQuM+Ozpa/fqrQsPiYH2cYhiZj7Y+YLjrIucGIGeAxN8WDGJ3OwkF0EDfTd5E025oIFx8FxthU7butpHq8Qe01gDJrjMIHXhgsWx/7G3HIDOc1Z5VshZic8URrPvO3y86Z2tiXAQ3bKdWN+Ja8PGTqZjzFSshfjcJKpS3VX+6204edvmfrnJNKJbT74yE17dMbpyXfWpiOjwQ5KNqJUeKTtNEcwm8qSRHVJZH2wTj59r2h2aFNi6KRg/bLn0MFLanOpdxXjiKEh3kHODN+Kv+eSKO8RXKy2Ca9L97Q88lXSlNmlfbTSN2mqVZuqe3mRps99BxBtVICUHYdiFq8Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 808b9e5e-ffc3-48c2-aeae-08df552c62e3
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:43.6856 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xGDuKKnW2b/KXEQ7HG3pui9QQtJHicoySGFOvki/xXz+BJbbW9ha2ghnJeIyU2QNUVOLshbI3yzCEXGV2dnfUlV0ajht4KCik6D3UGnBErc=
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

Add an i915 backend for gputop's PMU-based engine monitoring,
implementing the device_operations interface from utils.h and built on
lib/igt_gputop.

i915_populate_engines() opens the render node (no DRM master needed),
scans /sys/bus/event_source/devices/<dev>/events/ for "*-busy" entries,
and decodes engine class/instance from the PMU config value.

i915_pmu_init() opens a perf event group (requires CAP_PERFMON or root)
and closes the already opened FDs on partial failure.

i915_pmu_sample() reads all counters atomically from the group leader
fd; a failed or short read leaves counters and timestamps unchanged.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tools/gputop/i915_gputop.c | 400 +++++++++++++++++++++++++++++++++++++
 tools/gputop/i915_gputop.h |  44 ++++
 2 files changed, 444 insertions(+)
 create mode 100644 tools/gputop/i915_gputop.c
 create mode 100644 tools/gputop/i915_gputop.h

diff --git a/tools/gputop/i915_gputop.c b/tools/gputop/i915_gputop.c
new file mode 100644
index 000000000..e44581294
--- /dev/null
+++ b/tools/gputop/i915_gputop.c
@@ -0,0 +1,400 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <dirent.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <inttypes.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "drm-uapi/i915_drm.h"
+#include "i915_gputop.h"
+
+/* Minimum chars before the "-busy" suffix (e.g. "rcs0") */
+#define MIN_ENGINE_PREFIX_LEN 4
+
+#define engine_ptr(pmu_device, n) (&(pmu_device)->engine[(n)])
+
+static int engine_cmp(const void *__a, const void *__b)
+{
+	const struct i915_engine *a = (const struct i915_engine *)__a;
+	const struct i915_engine *b = (const struct i915_engine *)__b;
+
+	return igt_gputop_engine_id_cmp(a->class, a->instance,
+					b->class, b->instance);
+}
+
+void i915_gputop_init(void *ptr, int index, struct igt_device_card *card)
+{
+	struct i915_gputop *obj = ((struct i915_gputop *)ptr) + index;
+
+	obj->card = card;
+}
+
+/*
+ * Read a single uint64 value from a sysfs file relative to a directory fd.
+ * Returns the value on success, or (uint64_t)-1 on failure.
+ */
+static uint64_t read_sysfs_u64(int dirfd, const char *name)
+{
+	char buf[64];
+	uint64_t val;
+	ssize_t n;
+	int fd;
+
+	fd = openat(dirfd, name, O_RDONLY);
+	if (fd < 0)
+		return (uint64_t)-1;
+
+	n = read(fd, buf, sizeof(buf) - 1);
+	close(fd);
+	if (n <= 0)
+		return (uint64_t)-1;
+
+	buf[n] = '\0';
+
+	/* i915 PMU event files contain e.g. "config=0x1000" */
+	if (sscanf(buf, "config=0x%" SCNx64, &val) != 1)
+		return (uint64_t)-1;
+
+	return val;
+}
+
+void *i915_populate_engines(const void *obj, int index)
+{
+	struct i915_gputop *ptr = ((struct i915_gputop *)obj) + index;
+	struct igt_device_card *card = ptr->card;
+	struct i915_pmu_device *engines = NULL;
+	char sysfs_path[PATH_MAX];
+	char device[80];
+	struct dirent *dent;
+	DIR *d;
+	int render_fd = -1;
+	int ret = 0;
+
+	if (!card || (!strlen(card->render) && !strlen(card->card))) {
+		errno = ENODEV;
+		return NULL;
+	}
+
+	/*
+	 * Open render node to determine i915 PMU device name.
+	 * Render nodes do not require DRM master privileges.
+	 */
+	if (strlen(card->render))
+		render_fd = igt_open_render(card);
+	else
+		render_fd = igt_open_card(card);
+
+	if (render_fd < 0) {
+		fprintf(stderr, "i915: Failed to open device: %s\n",
+			strerror(errno));
+		return NULL;
+	}
+
+	i915_perf_device(render_fd, device, sizeof(device));
+	close(render_fd);
+
+	snprintf(sysfs_path, sizeof(sysfs_path),
+		 "/sys/bus/event_source/devices/%s/events", device);
+
+	d = opendir(sysfs_path);
+	if (!d) {
+		fprintf(stderr, "i915: Cannot open %s: %s\n",
+			sysfs_path, strerror(errno));
+		return NULL;
+	}
+
+	engines = malloc(sizeof(struct i915_pmu_device));
+	if (!engines) {
+		closedir(d);
+		return NULL;
+	}
+	memset(engines, 0, sizeof(*engines));
+	engines->device = strdup(device);
+	if (!engines->device) {
+		free(engines);
+		closedir(d);
+		return NULL;
+	}
+	engines->fd = -1;
+
+	/* Scan for engine-busy events: entries named like "rcs0-busy" */
+	while ((dent = readdir(d)) != NULL) {
+		const char *endswith = "-busy";
+		const size_t endlen = strlen(endswith);
+		struct i915_pmu_device *engines_tmp;
+		struct i915_engine *engine;
+		uint64_t config;
+		size_t namelen;
+
+		if (dent->d_type != DT_REG && dent->d_type != DT_UNKNOWN)
+			continue;
+
+		namelen = strlen(dent->d_name);
+		if (namelen < endlen + MIN_ENGINE_PREFIX_LEN)
+			continue;
+		if (strcmp(&dent->d_name[namelen - endlen], endswith))
+			continue;
+
+		config = read_sysfs_u64(dirfd(d), dent->d_name);
+		if (config == (uint64_t)-1)
+			continue;
+
+		/* Only accept engine (non-other) configs */
+		if (config >= __I915_PMU_OTHER(0))
+			continue;
+
+		engines_tmp = realloc(engines,
+				      sizeof(struct i915_pmu_device) +
+				      (engines->num_engines + 1) *
+				      sizeof(struct i915_engine));
+		if (!engines_tmp) {
+			ret = errno;
+			break;
+		}
+		engines = engines_tmp;
+
+		engine = engine_ptr(engines, engines->num_engines);
+		memset(engine, 0, sizeof(*engine));
+
+		/* Strip "-busy" suffix to get engine name */
+		engine->name = strndup(dent->d_name, namelen - endlen);
+		if (!engine->name) {
+			ret = errno;
+			break;
+		}
+
+		engine->busy.config = config;
+		engine->class = (config & (__I915_PMU_OTHER(0) - 1)) >>
+				I915_PMU_CLASS_SHIFT;
+		engine->instance = (config >> I915_PMU_SAMPLE_BITS) &
+				   ((1 << I915_PMU_SAMPLE_INSTANCE_BITS) - 1);
+
+		ret = asprintf(&engine->display_name, "%s/%u",
+			       igt_gputop_class_display_name(engine->class),
+			       engine->instance);
+		if (ret <= 0) {
+			ret = errno;
+			free((void *)engine->name);
+			break;
+		}
+		ret = 0;
+
+		engines->num_engines++;
+	}
+
+	closedir(d);
+
+	if (ret) {
+		errno = ret;
+		goto err;
+	}
+
+	if (!engines->num_engines) {
+		fprintf(stderr, "i915: No engines found for device '%s'\n",
+			device);
+		errno = ENODEV;
+		goto err;
+	}
+
+	qsort(engine_ptr(engines, 0), engines->num_engines,
+	      sizeof(struct i915_engine), engine_cmp);
+
+	ptr->pmu_device_obj = engines;
+	return engines;
+
+err:
+	for (unsigned int i = 0; i < engines->num_engines; i++) {
+		struct i915_engine *engine = engine_ptr(engines, i);
+
+		free((void *)engine->name);
+		free(engine->display_name);
+	}
+	free(engines->device);
+	free(engines);
+	return NULL;
+}
+
+int i915_pmu_init(const void *obj, int index)
+{
+	struct i915_gputop *ptr = ((struct i915_gputop *)obj) + index;
+	struct i915_pmu_device *engines = ptr->pmu_device_obj;
+	uint64_t type;
+
+	type = igt_perf_type_id(engines->device);
+	if (!type)
+		return -1;
+
+	engines->fd = -1;
+	engines->num_counters = 0;
+
+	for (unsigned int i = 0; i < engines->num_engines; i++) {
+		struct i915_engine *engine = engine_ptr(engines, i);
+
+		if (igt_gputop_counter_open(type, &engine->busy,
+					    &engines->num_counters,
+					    &engines->fd) < 0) {
+			/* Close FDs opened in earlier iterations */
+			for (unsigned int j = 0; j < i; j++) {
+				struct i915_engine *prev = engine_ptr(engines, j);
+
+				if (prev->busy.present) {
+					close(prev->busy.fd);
+					prev->busy.present = false;
+				}
+			}
+			engines->fd = -1;
+			engines->num_counters = 0;
+			return -1;
+		}
+
+		engine->num_counters++;
+	}
+
+	return 0;
+}
+
+void i915_pmu_sample(const void *obj, int index)
+{
+	struct i915_gputop *ptr = ((struct i915_gputop *)obj) + index;
+	struct i915_pmu_device *engines = ptr->pmu_device_obj;
+	const unsigned int num_val = engines->num_counters;
+	uint64_t *val;
+	uint64_t ts;
+
+	val = calloc(num_val, sizeof(*val));
+	if (!val)
+		return;
+
+	if (igt_gputop_read_multi(engines->fd, num_val, val, &ts)) {
+		/* keep the previous sample rather than faking one */
+		free(val);
+		return;
+	}
+
+	engines->ts.prev = engines->ts.cur;
+	engines->ts.cur = ts;
+
+	for (unsigned int i = 0; i < engines->num_engines; i++) {
+		struct i915_engine *engine = engine_ptr(engines, i);
+
+		igt_gputop_counter_update(&engine->busy, val);
+	}
+
+	free(val);
+}
+
+void i915_clean_up(void *obj, int len)
+{
+	struct i915_gputop *gputop_dev = (struct i915_gputop *)obj;
+
+	for (int i = 0; i < len; i++) {
+		if (gputop_dev[i].card)
+			free(gputop_dev[i].card);
+
+		if (!gputop_dev[i].pmu_device_obj)
+			continue;
+
+		for (unsigned int j = 0;
+		     j < gputop_dev[i].pmu_device_obj->num_engines; j++) {
+			struct i915_engine *eng =
+				engine_ptr(gputop_dev[i].pmu_device_obj, j);
+
+			free((void *)eng->name);
+			free(eng->display_name);
+
+			if (eng->busy.present)
+				close(eng->busy.fd);
+		}
+
+		free(gputop_dev[i].pmu_device_obj->device);
+		free(gputop_dev[i].pmu_device_obj);
+	}
+}
+
+static double pmu_busy_percentage(struct i915_engine *engine,
+				  uint64_t elapsed_ns)
+{
+	return igt_gputop_counter_delta_percent(&engine->busy, elapsed_ns);
+}
+
+static int
+print_device_description(const void *obj, int lines, int w, int h)
+{
+	const struct i915_gputop *gputop = (const struct i915_gputop *)obj;
+	char *desc;
+	int len;
+
+	len = asprintf(&desc, "DRIVER: %s || BDF: %s",
+		       gputop->card->driver,
+		       gputop->card->pci_slot_name);
+	if (len < 0)
+		return lines;
+
+	printf(ANSI_HEADER "%s%*s" ANSI_RESET "\n",
+	       desc, (int)(w - len), " ");
+	free(desc);
+
+	return ++lines;
+}
+
+static int
+print_engines_header(struct i915_pmu_device *engines, int lines,
+		     int con_w, int con_h)
+{
+	const char *a;
+
+	for (unsigned int i = 0;
+	     i < engines->num_engines && lines < con_h;
+	     i++) {
+		if (!engine_ptr(engines, i)->num_counters)
+			continue;
+
+		a = "            ENGINES   ACTIVITY  ";
+		printf(ANSI_HEADER "%s%*s" ANSI_RESET "\n",
+		       a, (int)(con_w - (int)strlen(a)), " ");
+		lines++;
+		break;
+	}
+
+	return lines;
+}
+
+static int
+print_engine(struct i915_pmu_device *engines, unsigned int i,
+	     uint64_t elapsed_ns, int lines, int con_w, int con_h)
+{
+	struct i915_engine *engine = engine_ptr(engines, i);
+	double percentage = pmu_busy_percentage(engine, elapsed_ns);
+
+	printf("%*s", (int)strlen("            ENGINES"), engine->display_name);
+	igt_gputop_print_percentage_bar(percentage, con_w -
+					(int)strlen("            ENGINES"));
+	printf("\n");
+
+	return ++lines;
+}
+
+int i915_print_engines(const void *obj, int index, int lines, int w, int h)
+{
+	struct i915_gputop *ptr = ((struct i915_gputop *)obj) + index;
+	struct i915_pmu_device *show = ptr->pmu_device_obj;
+	uint64_t elapsed_ns = show->ts.cur - show->ts.prev;
+
+	lines = print_device_description(ptr, lines, w, h);
+	lines = print_engines_header(show, lines, w, h);
+
+	for (unsigned int i = 0; i < show->num_engines && lines < h; i++)
+		lines = print_engine(show, i, elapsed_ns, lines, w, h);
+
+	lines = igt_gputop_print_engines_footer(lines, h);
+
+	return lines;
+}
diff --git a/tools/gputop/i915_gputop.h b/tools/gputop/i915_gputop.h
new file mode 100644
index 000000000..add105eb7
--- /dev/null
+++ b/tools/gputop/i915_gputop.h
@@ -0,0 +1,44 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef __I915_GPUTOP_H__
+#define __I915_GPUTOP_H__
+
+#include "igt_device_scan.h"
+#include "igt_gputop.h"
+#include "igt_perf.h"
+#include "utils.h"
+
+struct i915_engine {
+	const char *name;
+	char *display_name;
+	unsigned int class;
+	unsigned int instance;
+	unsigned int num_counters;
+	struct igt_gputop_counter busy;
+};
+
+struct i915_pmu_device {
+	unsigned int num_engines;
+	unsigned int num_counters;
+	int fd;
+	char *device;
+	struct igt_gputop_pair ts; /* group timestamps from read_multi */
+	struct i915_engine engine[]; /* grown via realloc */
+};
+
+struct i915_gputop {
+	struct igt_device_card *card;
+	struct i915_pmu_device *pmu_device_obj;
+};
+
+void i915_gputop_init(void *ptr, int index, struct igt_device_card *card);
+void *i915_populate_engines(const void *obj, int index);
+int i915_pmu_init(const void *obj, int index);
+void i915_pmu_sample(const void *obj, int index);
+int i915_print_engines(const void *obj, int index, int lines, int w, int h);
+void i915_clean_up(void *obj, int len);
+
+#endif /* __I915_GPUTOP_H__ */
-- 
2.56.1

