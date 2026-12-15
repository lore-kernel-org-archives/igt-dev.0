Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80153606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TRAJ5pwI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B31210E6E3;
	Tue, 15 Dec 2026 08:38:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1766410E8DF
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 08:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797323805; x=1828859805;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=d8Z8JfFVVquoELXj81OH/u6o69C1JoRXfnwdW/l7vvc=;
 b=TRAJ5pwIaQJJ2OHE2Re1cNPAd7Aa3GXZU96fvgG2+kgzYYeOnOaltDMc
 MVWp5eCiku5d6TMUnp2ze3kBkS5wXszBPce60vBHbC2UHemqUx/E2vqMo
 /TojPSPGXSIAyxESd66S9aZxfCjCiiQ8zTgy/g4NQsfaghdtDCEwu7t/V
 V5NnU12GnQkKIR/e4yRb1VoCh3mlMcq2539PlOYoBwdFVMBUXnkHkOgp0
 6qlw+zrqGj7axcpzHhvUMd7XXU4swCDUOxtU2GRIZHOUOFGLe7KKE98DN
 bpJ4Mn4hcAX0ivSM2YilqqIkfqc86ZHoUrrrkQHVcjQyRLGQak9frJ851 g==;
X-CSE-ConnectionGUID: 3Xp1TRJfTz2xQL8yV57W9g==
X-CSE-MsgGUID: q+lkzFnSQGSi7u5v/CIA4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6244011"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6244011"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:36:44 -0800
X-CSE-ConnectionGUID: 6dXybcWcQqGJhGyYaM+rcg==
X-CSE-MsgGUID: MRUsUA8PR6mnO9zKP9kYww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17001020"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:36:44 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:36:43 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 00:36:43 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.59) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:36:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V5u8bs+aMg7x5RBXGXmX18i8X84u37F3T63E6ktLAIh/SdJIxEkLj/YoIw+X9iMsPNP7nNDs14PFKhGzuZPcOOV7sKzpoO/NnYwBNTmRxD7jkH8QUYdafFjGhSaLBMp1B5q0HTKsss0W/tO77kBWJhaaVBG6yyMnjby5a21t0KkQTCLZ/3ubPsOyE6saEW1exi7jmmhrlBosXmu3/QThUHDj3tDzcJkpPLFSCUR/3hXkqci7ujRMrsms1qbfz3UrSj35JcsSTTbDJq7wcEWD4awMqg5YrGgpNltFNZ5VGIvnGbBpx0bcJbxxgQTsF4KwmbOxSIDFV0382wqtPK3XNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d8Z8JfFVVquoELXj81OH/u6o69C1JoRXfnwdW/l7vvc=;
 b=eNh+AxlLRGEvw6SzqwjKtOBCjcnDC5wxlsyIO6oh7FPmTiud0uMjbY6WGfDHxOJpSMaUglxJ26gP2WLnojKfvOw9egqqdrLLvrRBHb3SylIWnKaSymVYXZgeNLxwemzIabS8tQyQxeAkOHwzpPcdg5OR87aX6cckpF54hBFBT/5zGIQLQtVGuBaimsP/yG8uypxOi7d7ukJp8Wu+v6Xko9xswZIzBxsRR7uqBqrxhAdEhy0hTzXSc2pAIuaifneGfX2oUOAwKo3z3/cLo8Vz81B+W4CEqRAPi/kI68WvMGj0LLfqW1I/rODxt+6WEzv0eFjQiKjZozqSF59KpGdmyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by LV0PR11MB9789.namprd11.prod.outlook.com
 (2603:10b6:408:385::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 08:36:41 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 08:36:41 +0000
Date: Tue, 15 Dec 2026 08:36:30 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 07/12] tools/gputop/i915_gputop: add i915 PMU
 engine monitoring
Message-ID: <clu4z6gq54lqrv2asx7t2dehrvfkitvimywfp64cyckon3446s@guxopwyhzpwm>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <388f9a48a849d982e211355bad7d426534cc4d40.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <388f9a48a849d982e211355bad7d426534cc4d40.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DU6P191CA0038.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:53f::22) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|LV0PR11MB9789:EE_
X-MS-Office365-Filtering-Correlation-Id: 746267c1-7128-4369-319b-08df5a868acd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|4143699003|5023799004|6133799003|22082099003|18002099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261022113327099003|261009223027099003|10067099003|27256017;
X-Microsoft-Antispam-Message-Info: jJgetk/cBN9eWafUcq+hWsRBotWOEWDflr54NeGelstMQxYUewcoGN7HL7emfgQ+sGX2XuXK+roqsmab2MIZzmdU8285xcdsRvf+8uHJBqlK5tj5IfsdAotJ8odRNM0nibMR0M0Nu/BF4Fl2R5LnB6QIzL9rCsXo8VjzxNN4iZem37MXpkI14Qi4GN4n6xtXKkqb/rBaQleyDxgtXv4r5GXzGvTxJYNET47VF8mODoPmGK5YKTpsx8GJLmvvGABsHbhCpXAlj2DRS5QobV5Xzmig6c7WSxpuY0DcLMWnIlmSJNhO0LPjKkbY0+UjE7smb+t2UY8Q7XVjBBgJhwkelzOmqlH2fqEMJr7m0RzH+aocVRm/w1FKC+xv/KA0pTVXrI5V5hYHAvW2fdoEbgPY7Ymkd+V4Vi86Vb5MqVfL6M7tPGoNeGIvCDWBSmUO05aEQJSziGxPrFcoVuoq2A0O9fMaTUtVu7tFHP8io9up206L39vK65V7dpAdfebSLf5+b6edSQC+RKBQMp/zY7HLDOiVGGJAnHTyDkGgrC+8umQQLsHRSVaIUyalgHk8W8Evh0ZURigIjZKi8v/nRJEGYGI78TIhNXaSHTiI0Biy4DYbe7pQjoBBXMORb8nrNEntM8SIRnFh7aS+rNk6xuZZC4IMJtgg49txT3xzU3PaQsKq/v61nyRcgYnbTkhusXvrhHJxR/oUgszXrtVtDkSUFQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(5023799004)(6133799003)(22082099003)(18002099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261022113327099003)(261009223027099003)(10067099003)(27256017);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WHNoVEp5UFlZT25YcXRKdUlvejJ6SXh4Nk1zTm0vN0FOOFRjalpodXoreU93?=
 =?utf-8?B?bi9oV0RmVTZSVm1XcXZHZ1lTVnFtc1NSQUZtNlZPWC9Ld1FsT2trSWpTd0Ra?=
 =?utf-8?B?dUdSMm53TlBDVzhvNldnNmx4cjE2MjNqZXgwakc0a0FQdU50ODZhVzhLRUU4?=
 =?utf-8?B?VC9MOEFkY0RyRjZFa0NwNSs2SGNKWEhCK2hMVkdOeEswSENHSEN5NDc4aVhX?=
 =?utf-8?B?U0lCTDUvR2FhTVZLZjBtemJyUFl1OHg2ZmNaUFgzTWpNRnZqQ2FIMi9EVUNH?=
 =?utf-8?B?cHJucG5XRmxDNzJJZXlVelRMOWZkNUFzU2pPb0F0cWJlanhDb0NiZk9UT0xo?=
 =?utf-8?B?dzRiUzRCWFN4MEU3TzZWZUpIa045bXJtVzA2YUZvTmlEYTVUdjRhZnBDOG96?=
 =?utf-8?B?ZWJZUXpNWmI5MmNKZ2FOUjd6ZDU1Y0NIRU9SMkJQeHNYY045WVRYZFNBM2dk?=
 =?utf-8?B?SnZ1MUJFTHBBL3hITHdzL2VRcWlRSCtQRzQxV1dBbWxQOXcyMVlkZk5GWCts?=
 =?utf-8?B?dDZJUCs5THNXVnpyQ1VFZy9waVd4OWlnU0hzOFB0Y1NWc0NCRjJhZXR6SFA2?=
 =?utf-8?B?OGRIVVF5ZHlpTStPRzU1T1NZYTBYYkUvOW5mK1FWRjJTWUpxVWYydldiSVpy?=
 =?utf-8?B?YkhNSVAxQ0p5VzBxYkpwRnlKN2hLWG0yWW45OUovdVB0Nk0rZnd2VDdIaitr?=
 =?utf-8?B?bGJoRVRrQmFqMnFSSWJkOXBUZnFtNnVGR2orZHcrMmtvUExWdDNSdjl5TTFJ?=
 =?utf-8?B?MVlFU2tPS0xFcHFjdjFNNGt3SjkwTCtNMHVZSm1WVzJ5TURsRmdxNkJZbWxE?=
 =?utf-8?B?bXZHWUNNNlNsb25EcCs5ZjQ3WGJwN25tNWM0d2ZINTJ6TjZmdWJtcUVKcUc1?=
 =?utf-8?B?QnM5dUE0aGpVQ2R1bTMwaThsWmUyVVdzcXZ5RGV3dDZHSEUxNEd3YmNKb2s4?=
 =?utf-8?B?NmI4YnozTmxuN0pYQVg1ditaOTVIZE5QNng4NmVKc0IvK1ZnektyVmF4QThO?=
 =?utf-8?B?QjMvKzF3L0RVZzZReFBWVWowa0Vxd2FVKzQzNFdwYm5DdEVKYll6azdrSWxh?=
 =?utf-8?B?ekovR3g0NER5Mmo2K2VBV3RQUnRsKzB0cFU4QVMxTWx6MmVxQXhhcVViTExR?=
 =?utf-8?B?TFh1S216RlNSVEhqOVRuZFhwMmNjSVowbkJYY2xEeUNFSm5tTXVUeGZhOWNQ?=
 =?utf-8?B?TDR4NWU5c1pneFY0Uk1HNkVjeXBxRm1EbDFadUZkK2hUTW1VVHdEOXA5RWJD?=
 =?utf-8?B?RDI5ZEJNOGNiU1BQTnQ0YnVpSHdyWk5RNndvZitUcmpBUTd5YlljYTdybCtR?=
 =?utf-8?B?NGNnRkpwNURFMjczSVl0dU8xSXNqQm1sazg5ZE9hTThSb1JiSGdTVHZ2SUNY?=
 =?utf-8?B?MzBpRWpNQnRRUmFBZkl4RS9JbEJNRktrV2NuTXV6N2k3Z2hDVm9Tc2R2cTU2?=
 =?utf-8?B?VlhVTzIvaThDSFY3S3NZWDBydjdUT0UrQzBRMjI2VkFzd0VCYTQxVFI3UGNp?=
 =?utf-8?B?UHVLUloxZUVVY1B4Z3pjNGVDbFEyeHRrYmpBcmV6cSsrempUVm1KTjBMdThV?=
 =?utf-8?B?eEp4T3pJcDBQcHlyRk13Q3FDTDAvTlR1SWIwdW43Yi9GTURwaEYzc3o5MEZ1?=
 =?utf-8?B?NTBzYSt6RWNzeWRSL05FdzhFU2YrMFBTRTNHbWVWN0ZhVVhxdG0vTTB5RnNL?=
 =?utf-8?B?aGt2MEJTbzNCT080akpmSmZ3ZjQrZHoveHlsQi9ZcElLaEQ2b3Z4ZGNVQVJM?=
 =?utf-8?B?c0MzbnNoemtIaUNLYmpFayt6RExHbGcyVUYyRlNZYy9Pb0x6eHY2UG1GSUhH?=
 =?utf-8?B?RXdqZTZyS2w3M0IyQUdmZmViSW9uYVZNOE9tc2hoamFQWFkxWDRlUm10OElO?=
 =?utf-8?B?dVhNMEZUZUpWUk05akVTcEdxMWtvWTJPei9LbytQWDQ3bktsWUk3RU5qc3dp?=
 =?utf-8?B?SitCWmk1cHRjeHRHUFRSWkZtZGdHWmtRek9CaGFjUVFFVnAxVnZVQmJzMnNT?=
 =?utf-8?B?ZXdEMWFMWGdBKzg3TDFkc0dyOUJCUnh5U05DQUlPeDY3MmNtVC9YODN4YWIy?=
 =?utf-8?B?Sm90aEdlWEkzMkFWTHVGQThXK3R5WHRGMStYM0lkNXJiL0xicWltWmlkQ1hM?=
 =?utf-8?B?QUFaSmQ2YnhRVG1kQkxYN1gweFYvOTZMMGNTTkdUSzYyR2hZSEJtbUZ4ejhE?=
 =?utf-8?B?NGZ4a1UzbDJNMWU4U0VmLzFrYTVBWTBkWU5QTXVzbWZmUUVUVjNLY05sTDg5?=
 =?utf-8?B?cVE5QWhISGRhbnczSWUrU1IzMmJkQlBDMXlYaldrNzU1TEkyWVJ2TitLTTBO?=
 =?utf-8?B?NytRNTlObmpRd2Jzb1lNQjlCQmhHRjhnUHBEY29XQ3k2R2QvZldVUFA0VldZ?=
 =?utf-8?Q?+03rhJGkGUcleOXE=3D?=
X-Exchange-RoutingPolicyChecked: YIjdMZ0fHJBz/qXSRrUzioOSaeG9sqmWdl8p7zbs/ziEeqWWh+MC2cgeIfGEfqpnDR8pfdY/HzVPEyPH+a+lpIZOUawFaQ5OD1WUcopoEiUHCcY8iTwEX93N9+ywa2uaibfAOZK7yNrImnq7zmAGj3J4n3k6GfmRfM2SKAynFf7bRfo33cj5tWz9mGjLk2UCK2PG1oQuyBCS2OPUlDzWys7cSANWIQw28bDv1GF/KicVmwyVDRRuB7HXHOropNZOCqIISZ+eA2/5jahhvMKJ9zMA7MKfyQpmpRgy3b8d0L6E5d4olFxAoGsg68XECLYd8SexFMVN8cl+mK6ygHZ5cQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 746267c1-7128-4369-319b-08df5a868acd
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:36:41.2690 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zsj8uQO6V1M77wNApf6mcD9E8T+266szi7WonyyEY2Cxsrbad7Y1w+yhxT5CguUc5pqPy4SNMcRdFh0+aF3DT/R1VBtCmtL10uFARO3g+ck=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB9789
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-08 at 14:08:31 +0100, Sebastian Brzezinka wrote:
> Add an i915 backend for gputop's PMU-based engine monitoring,
> implementing the device_operations interface from utils.h and built on
> lib/igt_gputop.
> 
> i915_populate_engines() opens the render node (no DRM master needed),
> scans /sys/bus/event_source/devices/<dev>/events/ for "*-busy" entries,
> and decodes engine class/instance from the PMU config value.
> 
> i915_pmu_init() opens a perf event group (requires CAP_PERFMON or root)
> and closes the already opened FDs on partial failure.
> 
> i915_pmu_sample() reads all counters atomically from the group leader
> fd; a failed or short read leaves counters and timestamps unchanged.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tools/gputop/i915_gputop.c | 400 +++++++++++++++++++++++++++++++++++++
>  tools/gputop/i915_gputop.h |  44 ++++
>  2 files changed, 444 insertions(+)
>  create mode 100644 tools/gputop/i915_gputop.c
>  create mode 100644 tools/gputop/i915_gputop.h
> 
> diff --git a/tools/gputop/i915_gputop.c b/tools/gputop/i915_gputop.c
> new file mode 100644
> index 000000000..e44581294
> --- /dev/null
> +++ b/tools/gputop/i915_gputop.c
> @@ -0,0 +1,400 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <dirent.h>
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <inttypes.h>
> +#include <stdbool.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
> +
> +#include "drm-uapi/i915_drm.h"
> +#include "i915_gputop.h"
> +
> +/* Minimum chars before the "-busy" suffix (e.g. "rcs0") */
> +#define MIN_ENGINE_PREFIX_LEN 4
> +
> +#define engine_ptr(pmu_device, n) (&(pmu_device)->engine[(n)])
> +
> +static int engine_cmp(const void *__a, const void *__b)
> +{
> +	const struct i915_engine *a = (const struct i915_engine *)__a;
> +	const struct i915_engine *b = (const struct i915_engine *)__b;
> +
> +	return igt_gputop_engine_id_cmp(a->class, a->instance,
> +					b->class, b->instance);
> +}
> +
> +void i915_gputop_init(void *ptr, int index, struct igt_device_card *card)
> +{
> +	struct i915_gputop *obj = ((struct i915_gputop *)ptr) + index;
> +
> +	obj->card = card;
> +}
> +
> +/*
> + * Read a single uint64 value from a sysfs file relative to a directory fd.
> + * Returns the value on success, or (uint64_t)-1 on failure.
> + */
> +static uint64_t read_sysfs_u64(int dirfd, const char *name)
> +{
> +	char buf[64];
> +	uint64_t val;
> +	ssize_t n;
> +	int fd;
> +
> +	fd = openat(dirfd, name, O_RDONLY);
> +	if (fd < 0)
> +		return (uint64_t)-1;
> +
> +	n = read(fd, buf, sizeof(buf) - 1);
> +	close(fd);
> +	if (n <= 0)
> +		return (uint64_t)-1;
> +
> +	buf[n] = '\0';
> +
> +	/* i915 PMU event files contain e.g. "config=0x1000" */
> +	if (sscanf(buf, "config=0x%" SCNx64, &val) != 1)
> +		return (uint64_t)-1;
> +
> +	return val;
> +}
> +
> +void *i915_populate_engines(const void *obj, int index)
> +{
> +	struct i915_gputop *ptr = ((struct i915_gputop *)obj) + index;
> +	struct igt_device_card *card = ptr->card;
> +	struct i915_pmu_device *engines = NULL;
> +	char sysfs_path[PATH_MAX];
> +	char device[80];
> +	struct dirent *dent;
> +	DIR *d;
> +	int render_fd = -1;
> +	int ret = 0;
> +
> +	if (!card || (!strlen(card->render) && !strlen(card->card))) {
> +		errno = ENODEV;
> +		return NULL;
> +	}
> +
> +	/*
> +	 * Open render node to determine i915 PMU device name.
> +	 * Render nodes do not require DRM master privileges.
> +	 */
> +	if (strlen(card->render))
> +		render_fd = igt_open_render(card);
> +	else
> +		render_fd = igt_open_card(card);
> +
> +	if (render_fd < 0) {
> +		fprintf(stderr, "i915: Failed to open device: %s\n",
> +			strerror(errno));
> +		return NULL;
> +	}
> +
> +	i915_perf_device(render_fd, device, sizeof(device));
> +	close(render_fd);
> +
> +	snprintf(sysfs_path, sizeof(sysfs_path),
> +		 "/sys/bus/event_source/devices/%s/events", device);
> +
> +	d = opendir(sysfs_path);
> +	if (!d) {
> +		fprintf(stderr, "i915: Cannot open %s: %s\n",
> +			sysfs_path, strerror(errno));
> +		return NULL;
> +	}
> +
> +	engines = malloc(sizeof(struct i915_pmu_device));
> +	if (!engines) {
> +		closedir(d);
> +		return NULL;
> +	}
> +	memset(engines, 0, sizeof(*engines));
> +	engines->device = strdup(device);
> +	if (!engines->device) {
> +		free(engines);
> +		closedir(d);
> +		return NULL;
> +	}
> +	engines->fd = -1;
> +
> +	/* Scan for engine-busy events: entries named like "rcs0-busy" */
> +	while ((dent = readdir(d)) != NULL) {
> +		const char *endswith = "-busy";
> +		const size_t endlen = strlen(endswith);
> +		struct i915_pmu_device *engines_tmp;
> +		struct i915_engine *engine;
> +		uint64_t config;
> +		size_t namelen;
> +
> +		if (dent->d_type != DT_REG && dent->d_type != DT_UNKNOWN)
> +			continue;
> +
> +		namelen = strlen(dent->d_name);
> +		if (namelen < endlen + MIN_ENGINE_PREFIX_LEN)
> +			continue;
> +		if (strcmp(&dent->d_name[namelen - endlen], endswith))
> +			continue;
> +
> +		config = read_sysfs_u64(dirfd(d), dent->d_name);
> +		if (config == (uint64_t)-1)
> +			continue;
> +
> +		/* Only accept engine (non-other) configs */
> +		if (config >= __I915_PMU_OTHER(0))
> +			continue;
> +
> +		engines_tmp = realloc(engines,
> +				      sizeof(struct i915_pmu_device) +
> +				      (engines->num_engines + 1) *
> +				      sizeof(struct i915_engine));
> +		if (!engines_tmp) {
> +			ret = errno;
> +			break;
> +		}
> +		engines = engines_tmp;
> +
> +		engine = engine_ptr(engines, engines->num_engines);
> +		memset(engine, 0, sizeof(*engine));
> +
> +		/* Strip "-busy" suffix to get engine name */
> +		engine->name = strndup(dent->d_name, namelen - endlen);
> +		if (!engine->name) {
> +			ret = errno;
> +			break;
> +		}
> +
> +		engine->busy.config = config;
> +		engine->class = (config & (__I915_PMU_OTHER(0) - 1)) >>
> +				I915_PMU_CLASS_SHIFT;
> +		engine->instance = (config >> I915_PMU_SAMPLE_BITS) &
> +				   ((1 << I915_PMU_SAMPLE_INSTANCE_BITS) - 1);
> +
> +		ret = asprintf(&engine->display_name, "%s/%u",
> +			       igt_gputop_class_display_name(engine->class),
> +			       engine->instance);
> +		if (ret <= 0) {
> +			ret = errno;
> +			free((void *)engine->name);
> +			break;
> +		}
> +		ret = 0;
> +
> +		engines->num_engines++;
> +	}
> +
> +	closedir(d);
> +
> +	if (ret) {
> +		errno = ret;
> +		goto err;
> +	}
> +
> +	if (!engines->num_engines) {
> +		fprintf(stderr, "i915: No engines found for device '%s'\n",
> +			device);
> +		errno = ENODEV;
> +		goto err;
> +	}
> +
> +	qsort(engine_ptr(engines, 0), engines->num_engines,
> +	      sizeof(struct i915_engine), engine_cmp);
> +
> +	ptr->pmu_device_obj = engines;
> +	return engines;
> +
> +err:
> +	for (unsigned int i = 0; i < engines->num_engines; i++) {
> +		struct i915_engine *engine = engine_ptr(engines, i);
> +
> +		free((void *)engine->name);
> +		free(engine->display_name);
> +	}
> +	free(engines->device);
> +	free(engines);
> +	return NULL;
> +}
> +
> +int i915_pmu_init(const void *obj, int index)
> +{
> +	struct i915_gputop *ptr = ((struct i915_gputop *)obj) + index;
> +	struct i915_pmu_device *engines = ptr->pmu_device_obj;
> +	uint64_t type;
> +
> +	type = igt_perf_type_id(engines->device);
> +	if (!type)
> +		return -1;
> +
> +	engines->fd = -1;
> +	engines->num_counters = 0;
> +
> +	for (unsigned int i = 0; i < engines->num_engines; i++) {
> +		struct i915_engine *engine = engine_ptr(engines, i);
> +
> +		if (igt_gputop_counter_open(type, &engine->busy,
> +					    &engines->num_counters,
> +					    &engines->fd) < 0) {
> +			/* Close FDs opened in earlier iterations */
> +			for (unsigned int j = 0; j < i; j++) {
> +				struct i915_engine *prev = engine_ptr(engines, j);
> +
> +				if (prev->busy.present) {
> +					close(prev->busy.fd);
> +					prev->busy.present = false;
> +				}
> +			}
> +			engines->fd = -1;
> +			engines->num_counters = 0;
> +			return -1;
> +		}
> +
> +		engine->num_counters++;
> +	}
> +
> +	return 0;
> +}
> +
> +void i915_pmu_sample(const void *obj, int index)
> +{
> +	struct i915_gputop *ptr = ((struct i915_gputop *)obj) + index;
> +	struct i915_pmu_device *engines = ptr->pmu_device_obj;
> +	const unsigned int num_val = engines->num_counters;
> +	uint64_t *val;
> +	uint64_t ts;
> +
> +	val = calloc(num_val, sizeof(*val));
> +	if (!val)
> +		return;
> +
> +	if (igt_gputop_read_multi(engines->fd, num_val, val, &ts)) {
> +		/* keep the previous sample rather than faking one */
I do not understand this comment. By "faking one" do you mean
that otherwise you'd have to create a sample with arbitrary
values?

> +		free(val);
> +		return;
> +	}
> +
> +	engines->ts.prev = engines->ts.cur;
> +	engines->ts.cur = ts;
> +
> +	for (unsigned int i = 0; i < engines->num_engines; i++) {
> +		struct i915_engine *engine = engine_ptr(engines, i);
> +
> +		igt_gputop_counter_update(&engine->busy, val);
> +	}
> +
> +	free(val);
> +}
> +
> +void i915_clean_up(void *obj, int len)
> +{
> +	struct i915_gputop *gputop_dev = (struct i915_gputop *)obj;
> +
> +	for (int i = 0; i < len; i++) {
> +		if (gputop_dev[i].card)
> +			free(gputop_dev[i].card);
> +
> +		if (!gputop_dev[i].pmu_device_obj)
> +			continue;
> +
> +		for (unsigned int j = 0;
> +		     j < gputop_dev[i].pmu_device_obj->num_engines; j++) {
> +			struct i915_engine *eng =
> +				engine_ptr(gputop_dev[i].pmu_device_obj, j);
> +
> +			free((void *)eng->name);
> +			free(eng->display_name);
> +
> +			if (eng->busy.present)
> +				close(eng->busy.fd);
> +		}
> +
> +		free(gputop_dev[i].pmu_device_obj->device);
> +		free(gputop_dev[i].pmu_device_obj);
> +	}
> +}
> +
> +static double pmu_busy_percentage(struct i915_engine *engine,
> +				  uint64_t elapsed_ns)
> +{
> +	return igt_gputop_counter_delta_percent(&engine->busy, elapsed_ns);
> +}
> +
> +static int
> +print_device_description(const void *obj, int lines, int w, int h)
> +{
> +	const struct i915_gputop *gputop = (const struct i915_gputop *)obj;
> +	char *desc;
> +	int len;
> +
> +	len = asprintf(&desc, "DRIVER: %s || BDF: %s",
> +		       gputop->card->driver,
> +		       gputop->card->pci_slot_name);
> +	if (len < 0)
> +		return lines;
> +
> +	printf(ANSI_HEADER "%s%*s" ANSI_RESET "\n",
> +	       desc, (int)(w - len), " ");
> +	free(desc);
> +
> +	return ++lines;
> +}
> +
> +static int
> +print_engines_header(struct i915_pmu_device *engines, int lines,
> +		     int con_w, int con_h)
What does the "con" prefix mean?

> +{
> +	const char *a;
> +
> +	for (unsigned int i = 0;
> +	     i < engines->num_engines && lines < con_h;
> +	     i++) {
> +		if (!engine_ptr(engines, i)->num_counters)
> +			continue;
> +
> +		a = "            ENGINES   ACTIVITY  ";
> +		printf(ANSI_HEADER "%s%*s" ANSI_RESET "\n",
> +		       a, (int)(con_w - (int)strlen(a)), " ");
> +		lines++;
> +		break;
> +	}
> +
> +	return lines;
> +}
> +
> +static int
> +print_engine(struct i915_pmu_device *engines, unsigned int i,
> +	     uint64_t elapsed_ns, int lines, int con_w, int con_h)
> +{
> +	struct i915_engine *engine = engine_ptr(engines, i);
> +	double percentage = pmu_busy_percentage(engine, elapsed_ns);
> +
> +	printf("%*s", (int)strlen("            ENGINES"), engine->display_name);
> +	igt_gputop_print_percentage_bar(percentage, con_w -
> +					(int)strlen("            ENGINES"));
You repeat "<spaces> ENGINES" string a few times, you could put
it into its own definition.

> +	printf("\n");
> +
> +	return ++lines;
> +}
> +
> +int i915_print_engines(const void *obj, int index, int lines, int w, int h)
> +{
> +	struct i915_gputop *ptr = ((struct i915_gputop *)obj) + index;
> +	struct i915_pmu_device *show = ptr->pmu_device_obj;
> +	uint64_t elapsed_ns = show->ts.cur - show->ts.prev;
> +
> +	lines = print_device_description(ptr, lines, w, h);
> +	lines = print_engines_header(show, lines, w, h);
> +
> +	for (unsigned int i = 0; i < show->num_engines && lines < h; i++)
> +		lines = print_engine(show, i, elapsed_ns, lines, w, h);
> +
> +	lines = igt_gputop_print_engines_footer(lines, h);
> +
> +	return lines;
> +}
> diff --git a/tools/gputop/i915_gputop.h b/tools/gputop/i915_gputop.h
> new file mode 100644
> index 000000000..add105eb7
> --- /dev/null
> +++ b/tools/gputop/i915_gputop.h
> @@ -0,0 +1,44 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef __I915_GPUTOP_H__
> +#define __I915_GPUTOP_H__
> +
> +#include "igt_device_scan.h"
> +#include "igt_gputop.h"
> +#include "igt_perf.h"
> +#include "utils.h"
> +
> +struct i915_engine {
> +	const char *name;
> +	char *display_name;
> +	unsigned int class;
> +	unsigned int instance;
> +	unsigned int num_counters;
> +	struct igt_gputop_counter busy;
> +};
> +
> +struct i915_pmu_device {
> +	unsigned int num_engines;
> +	unsigned int num_counters;
> +	int fd;
> +	char *device;
> +	struct igt_gputop_pair ts; /* group timestamps from read_multi */
> +	struct i915_engine engine[]; /* grown via realloc */
> +};
> +
> +struct i915_gputop {
> +	struct igt_device_card *card;
> +	struct i915_pmu_device *pmu_device_obj;
> +};
> +
> +void i915_gputop_init(void *ptr, int index, struct igt_device_card *card);
> +void *i915_populate_engines(const void *obj, int index);
> +int i915_pmu_init(const void *obj, int index);
> +void i915_pmu_sample(const void *obj, int index);
> +int i915_print_engines(const void *obj, int index, int lines, int w, int h);
> +void i915_clean_up(void *obj, int len);
> +
> +#endif /* __I915_GPUTOP_H__ */
> -- 
> 2.56.1
> 

-- 
Best Regards,
Krzysztof
