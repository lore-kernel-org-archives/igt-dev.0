Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06400606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SDlnOV/T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B32F310E118;
	Tue,  8 Dec 2026 13:12:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1035B10E716
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735329; x=1828271329;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=CxFgzT+15v1X8E0bWzh5Hx513hzG56oZSxUdWgW7gBA=;
 b=SDlnOV/TGDT5Phe0a1XNUwZjMd0He2Zq3bDgO/lOpvdw8KCSa/kiI3vp
 W37yaR6ab7u4pBOGi+oGkJZtKRTGcVNH3QMvJQy4MAQvIJbmWDWkRKgCL
 C2NcPeBh63rTUAW6QYDLmwa4oTvxmiurKZR984t3KNXtbQvlrsHSPn/sf
 O9XlXC0+sq+pcxWyfW/Vl21c74VnsJZrSSn+bdivM99MYB/ONj7dS4Vu3
 Syex+WQukgUw3SfLfoFH90upTUu/sXE/mRkJD4RMqA11Xzkl4PC5KM1AM
 UdRhcPrh8Q7ktP+/sYA9X7dr0M1ZMMeVuGVH0/UhXX/X1F5gFLr2RMZ9m w==;
X-CSE-ConnectionGUID: 88MA2ocgSCKcRc3CnalbaA==
X-CSE-MsgGUID: xXH7NVOlQuKDKCmmhXk6/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5679215"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5679215"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:48 -0800
X-CSE-ConnectionGUID: WxsjEXRLQ4iqwGVwtfJdLg==
X-CSE-MsgGUID: 8ltgZP55R5eIo8Rh0cREuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15455037"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:43 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:41 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:41 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.62)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MuMORpWhTJT3XHE7bBr5s1l7PxD/uC1xQ1RStg7n1Isw+CyVAGinwqiNOHJ9T5waaG6yMwFWAdIfsc6mljhucbprKhv/dQj2VaEFOdY1nTTeLClZ1JwuFlIWcnmmFaChatctt5dvoDoVETbwS5GeSIqH51aiR8FzobqOso+mla96kIvvXp7MMwB4pDT5c1LoRB754ZDOPqBni8U2YPyidlabnz9hanwyB20PSHPUcRtY4m8yYIeLhLb4QoH0CW5ScVDDcaxSNvTyuROtHKglRQIflYDyVj0dWCg7SX+0fEkXUn7Zov1tEueynktVeExKDWG6hIk3QTJ1qetvWpdK/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CxFgzT+15v1X8E0bWzh5Hx513hzG56oZSxUdWgW7gBA=;
 b=AHSKFAFaOxqLScOzLHAXeHjcr1SqEDFm/qEtdh+3UAXXdN2RWbYvb9V4Rb/D60ybraPW6USLEkbO5MJUdzokGUjKT2mrg66sV16WAMJW+vRoZdxkuJbD8JzgzgDw0OdIdzAEkrTkxNtRHlDRBpvsEfcaHpLMs1l+bhqz9Q+u+PCJeLv/8AFqU/+7jOrnMTVznobksCVSCDs0eaCxWii+hlN/4jARj4m+XR1ClrxH+LVKOZEYf8YpTQdzcyMD5QV+4QyerNBHWRd4lgoSX0rXnxdS1gT+fFaQ4Ge+B4CbRqog6/3Bcfrc1Qe3UTqY9NwEm7CtYalSxjte1BL1/tavHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:39 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:39 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 05/12] tools/gputop/xe_gputop: use the shared
 igt_gputop library
Date: Tue,  8 Dec 2026 14:08:29 +0100
Message-ID: <c77d8cda5233e9d27b94e10908290d6c793e0829.1796734916.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: d1d6536c-3ebc-4cc7-9c84-08df552c6050
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: eBQ6g7CUb2iywwNv+qG5w5vzoRfmIQ5q20fzx/T6jKJ/kmAe+p3cmSXPKtUihxrfA3kz5zWu3MgqtWfhFGAhAEms7X0EKxaXgWlpmy90r3mfpl5IYValB3m6bVxkFA3RUY9rdNN+V7RgLaw6yevOsdLjk4YT8U6xmqFHzYPx1ZJiLVUWJvgg2z9Bh/uhfER8HckrsCHS1zQUfVG45juIpf11CEU7eWnSbzQ1EuqqBhQSi/Y2Ru3AP0mWemQk+7LbG+9r7MUA23FYARGy2wg7t41OiTfz6jNNzzQ6mZPel+iEpnuecZ0FzxU2TuOKn2w/Kdha9hGmO2jo4XarWIQWYCQOnLBcTL/6Y36cQT7We4J7wDTvSlVcev9l86yIPBI26i1nSQNrtxKFQSeClazSr1Jwjajg5upVp0Z0XURMHQRFIUwOwIWrlYoMrr7A20s7/wG0ozYqWFnMlIp1D63y+utyAEI1cJqXV5cr5hGTaaXo7UsFvBPzH++C83rAwiiXlmjEwU1QfsdqckDtfiAsiLoPrRVqJYR534KsbJRJYSOFWODseGSW6dqBK68zU+37lM8EGAo/tiK3XRreDG0YMCopiDD0SUF/kugEGMqh4zRahGH2Cc6bPnkYt9skw3r7fHfb1AerWZOmELMvZFmttmpEhQUzbJumU5+ZAvwglbY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dnUvdXZyYW5GazV1WUQwVjZ4ZGZsOXlNL0RvTFBpeTlFZnRUUGVac0hTV1Q4?=
 =?utf-8?B?U1laTktwMUR4dXpEdGxmekpQWlJ6ZE1CQnNNMlU2V2Ewd0Vva1hKWDkzN1dM?=
 =?utf-8?B?MWNiWlFKc3NOWmZ5N2RndVU0d3BXbmxBN0dGT3I4UEt0Y1FvUkZZNFBrcG05?=
 =?utf-8?B?cVhUYVMreml1ZHRyc0VCMlVQQ2NLZERtcE53ZXk1eDVsM3IxdHNub1VpVjBV?=
 =?utf-8?B?ZTdJUGNjbHZ3NDBsbWhXNWI1dkN6YlExMkJNdDl0MEJocDRWOXdZY2tGQjZ4?=
 =?utf-8?B?TmN2bXZkMmdvNVdMUktQK3Uva2dLWEg1bW5jUjZRVTVhZ0tEUVJaTGl3VWRz?=
 =?utf-8?B?bGNvYS8wMGxMeTNQL1l2aWhFY0hPZjBRTGtJUUlNcThUSUdMTHpWNEMzaVZm?=
 =?utf-8?B?VVZSZEtLM0pBVjZsUFU3NjRQQ0Rza2hTVGJnRyt6WVBKbFJNd0tkenBQZnhX?=
 =?utf-8?B?Tm9IU2E0UE5vNUplZjQyajhqLzVzTVIxODc5dVNxR1ZxTzJjeWV6ZjBUK0lI?=
 =?utf-8?B?SlZPdE5HR01IeklnSm5sM09XTnRGb1EwQmhlbm4zb0ptN0w3TnJxZ1NHS2pi?=
 =?utf-8?B?MmwyVzV5Z1Bsa2cvYUpwWTVuK0JZTUtpSS9yem1WOG04SDdTVUl2NkpQM21X?=
 =?utf-8?B?aGNzOVhMQ0pINnVjYkdpUUZpdzhxNlZTZFNRMEtUV29OenYwdmtaeXdKOGVX?=
 =?utf-8?B?VGVDSXBRSTk3V3hIOTAyMmtMWlNrdG5CL3VCdHZVK0VjUkVFNzJQUVhwT003?=
 =?utf-8?B?UTJsaURKaTRVUlBUNy94NFhqdTNrenJpdHpYdVUyR2RNSVhpUWd2aXdFZCs3?=
 =?utf-8?B?Rys4SUlPb1d3SjlDQmtxK2IrdU1URkx5YzU1WUo2T3d2KzVPVzZwVzk5RW1U?=
 =?utf-8?B?Kzhzd3dQbTF2WlIreG9iZFpxVDBzZ2JTTUhOdldKRXNGWXZRelo5L2dzaWE1?=
 =?utf-8?B?ckw2UFlxaWJrUFpDc2pwQUpJWEFudHhKdjQ3S2ozcTErd05KaTFydHFFREg0?=
 =?utf-8?B?TDdDeis0cmZrTnhWL0RmVk9sTnpSSmdzRWs1V1NZZGdkMnprODkza0JvZ0Nq?=
 =?utf-8?B?MUVHUHp6SnZmcld1QllxRWpNTVVzWUR3Z2pwTjlQWDlqY1lBMkZvUWpIN090?=
 =?utf-8?B?ajZKMGdQTzA4N3lmN3hZL2pJaUV4ODRSS2JPd21lcWZJNUs0VGRlVTFZOXFq?=
 =?utf-8?B?cW1lY3VHZW1MR1FLbEtFRGdSWlE4M2Rta2k5bW1qV3lKVXpTNWdkNlh2eTNr?=
 =?utf-8?B?VWMzclpUcmhpYkJwbEZKbGEvVXNmNW04ekdEd1F4cjZuTHNMWFM1RENnK1Nr?=
 =?utf-8?B?RmR3U0FvaTVhMUh4TXlXOFNYYlZZSGRyUmpTOU1IalluWlp1U0lJSGx1U2FI?=
 =?utf-8?B?cWY3aENVKzNZTVR6UjUrWHl5TmQzS1Q0R0lWbkJMK09jZ2V5K1BrVHEvVGRZ?=
 =?utf-8?B?bkw2UU5kMTY1UEdaWUhOd2JaOU9ia2VRMHd0T1VpanJTVE90eVBpUFpoYmpn?=
 =?utf-8?B?MDVTV2trWHl6ZXZqVFpBQVQ2TDFSMk1UUGNSOVZPMFRyR1hOS1BIb295Yld3?=
 =?utf-8?B?VnBHdjRmRUpNTjFjREh1ZCtoaUR0emt3cGFRazlRTWdiZ0xmVlRHOUJFeVJS?=
 =?utf-8?B?cmVGeUJWb0t0MTN5clFaWjMzUGtPdkk1akJjSGNIbENxTm5kMC9TUlZYZ2dL?=
 =?utf-8?B?QzRTcHhjVXQrbXEzUUVFRm9jSmtPN3VjdHA0b1Yvdlg1VzBya2FMRU5zSndl?=
 =?utf-8?B?YzlCT053RjdwNFJlT3Y4TDlDOXloemFOUk5HSjF2MW5vcC8wVlhScmYxUVYx?=
 =?utf-8?B?YkJNcXI3a3RpbDNpblIzdHpBNVEyTC9uY0VPTERGQVNnKzROWmFBMkp3a29z?=
 =?utf-8?B?MjUrVlhuMG11MS9mRWFJQk5ndm5DVCtPbCs1TTYzR3FJeVRyZWJxTU5mVEtP?=
 =?utf-8?B?dVRGKzFaQzBFVitEdTJhZEd6WkdnZ3Z2QkU1NmlrOUhzZkxuNmxUZVErL25x?=
 =?utf-8?B?dEJlN2tHTWtGejIrZ3diMG8ySnJITmIvS0RKTENVUHlNOUhvMnM4UG9Hc29o?=
 =?utf-8?B?RjVUT1pZUitPd1d6TGxCdHNHR1d2eEZLa0dMbHNENXBzb0haRDc2NytMRkg5?=
 =?utf-8?B?SUM2aC9DT0d5K2VCMG9xMmRwU0dFWWFuLzRKUDhSckErSWczcjVad2ZsYS9k?=
 =?utf-8?B?QUxDeTNsKzZaR0ZQODN1NVZ5cTR4RUx3ZkUwZnEyc2VGTXhXazU3QjE4ckJr?=
 =?utf-8?B?N004S2FURUUvU0JlKzNBY2szSEtrL09mT2NxNTV0YkRZQnJKdnhoVXR4akcr?=
 =?utf-8?B?cDk1Q2N1NTFmQ1lVRmFJaW44V21qaGMzWDJtL2pPSU9vWHlnLzlMV1VZTWta?=
 =?utf-8?Q?ohx7DyLjXF6m+c6w=3D?=
X-Exchange-RoutingPolicyChecked: lXku947i+bPzSO26wmOiJsawqhPZx79gTXuXiN90InS7TkQjuZbQR3lsoili72UQK45b67+B/bnbT0BvpnwCl4S9l6inVBNwjNRXAsZRMzdY2PeyECH6yAbWisE9rf2zqS8z3rF7ThUtXC2Ye1cCwwH/QdwKU2d4S59txoq0jhdNIVB2KKd9B+O6WpMiWyH39J5e8nGHRs+NsEG6VbFuz9jzy/S/xUj6Fx5tSZPPYOTBzCN6tMWQeEn/YJFHYRwrlu0nccbypzf/TmI1fI/K9+/UYD0UpD/X6+xnNI1dcQPMoODKueG0NSLSOHxvAAgWXKE1dpk1MijGaxWLdhqxyQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d1d6536c-3ebc-4cc7-9c84-08df552c6050
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:39.4396 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i4OKjX1WPQiwZONm5dcEX7J89GI7abdQrRAvSi1Vyogfswlx+gJvWbQ4jr9YGRPA5B6PgJianh3hBWPR6Xi7hJiD9/h1em6H8sGGSAKJfSQ=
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

Switch xe_gputop.c to lib/igt_gputop for counter opening, group reads,
sample updates, class names, engine ordering and the busy percentage,
replacing the local copies. utils.c only held the bar-drawing helpers
now provided by the library, so remove it.

The PMU read path changes accordingly: the VLA and assert() based
read is gone, a failed or short read keeps the previous sample instead
of aborting or feeding zeros into the deltas, and a zero total tick
delta yields 0% instead of dividing by zero.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tools/gputop/utils.c     |  51 -----------------
 tools/gputop/utils.h     |   7 ---
 tools/gputop/xe_gputop.c | 117 +++++++++++----------------------------
 tools/gputop/xe_gputop.h |  19 +------
 4 files changed, 35 insertions(+), 159 deletions(-)
 delete mode 100644 tools/gputop/utils.c

diff --git a/tools/gputop/utils.c b/tools/gputop/utils.c
deleted file mode 100644
index 7f260dc05..000000000
--- a/tools/gputop/utils.c
+++ /dev/null
@@ -1,51 +0,0 @@
-// SPDX-License-Identifier: MIT
-/*
- * Copyright © 2025 Intel Corporation
- */
-#include <assert.h>
-
-#include "utils.h"
-
-static const char * const bars[] = { " ", "▏", "▎", "▍", "▌", "▋", "▊", "▉", "█" };
-
-void n_spaces(const unsigned int n)
-{
-	unsigned int i;
-
-	for (i = 0; i < n; i++)
-		putchar(' ');
-}
-
-void print_percentage_bar(double percent, int max_len)
-{
-	int bar_len, i, len = max_len - 1;
-	const int w = PERCLIENT_ENGINE_WIDTH;
-
-	len -= printf("|%5.1f%% ", percent);
-
-	/* no space left for bars, do what we can */
-	if (len < 0)
-		len = 0;
-
-	bar_len = ceil(w * percent * len / 100.0);
-	if (bar_len > w * len)
-		bar_len = w * len;
-
-	for (i = bar_len; i >= w; i -= w)
-		printf("%s", bars[w]);
-	if (i)
-		printf("%s", bars[i]);
-
-	len -= (bar_len + (w - 1)) / w;
-	n_spaces(len);
-
-	putchar('|');
-}
-
-int print_engines_footer(int lines, int con_w, int con_h)
-{
-	if (lines++ < con_h)
-		printf("\n");
-
-	return lines;
-}
diff --git a/tools/gputop/utils.h b/tools/gputop/utils.h
index 00befed56..eb0a740f3 100644
--- a/tools/gputop/utils.h
+++ b/tools/gputop/utils.h
@@ -7,7 +7,6 @@
 #define COMMON_GPUTOP_H
 
 #include <glib.h>
-#include <math.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <stdlib.h>
@@ -17,8 +16,6 @@
 #define ANSI_HEADER "\033[7m"
 #define ANSI_RESET "\033[0m"
 
-#define PERCLIENT_ENGINE_WIDTH 8
-
 /**
  * struct gputop_driver
  *
@@ -56,8 +53,4 @@ struct device_operations {
 	void (*clean_up)(void *obj, int len);
 };
 
-void print_percentage_bar(double percent, int max_len);
-int print_engines_footer(int lines, int con_w, int con_h);
-void n_spaces(const unsigned int n);
-
 #endif  /* COMMON_GPUTOP_H */
diff --git a/tools/gputop/xe_gputop.c b/tools/gputop/xe_gputop.c
index 20d1a5a8f..f0d729311 100644
--- a/tools/gputop/xe_gputop.c
+++ b/tools/gputop/xe_gputop.c
@@ -7,40 +7,10 @@
 
 #define engine_ptr(pmu_device, n) (&(pmu_device)->engine[(n)])
 
-static void __update_sample(struct xe_pmu_counter *counter, uint64_t val)
-{
-	counter->val.prev = counter->val.cur;
-	counter->val.cur = val;
-}
-
-static void update_sample(struct xe_pmu_counter *counter, uint64_t *val)
-{
-	if (counter->present)
-		__update_sample(counter, val[counter->idx]);
-}
-
-static const char *class_display_name(unsigned int class)
-{
-	switch (class) {
-	case DRM_XE_ENGINE_CLASS_RENDER:
-		return "Render/3D";
-	case DRM_XE_ENGINE_CLASS_COPY:
-		return "Blitter";
-	case DRM_XE_ENGINE_CLASS_VIDEO_DECODE:
-		return "Video";
-	case DRM_XE_ENGINE_CLASS_VIDEO_ENHANCE:
-		return "VideoEnhance";
-	case DRM_XE_ENGINE_CLASS_COMPUTE:
-		return "Compute";
-	default:
-		return "[unknown]";
-	}
-}
-
 void xe_clean_up(void *obj, int len)
 {
 	struct xe_gputop *gputop_dev = (struct xe_gputop *)obj;
-	struct xe_pmu_counter pmu_counter;
+	struct igt_gputop_counter pmu_counter;
 	struct xe_engine *eng;
 
 	for (int i = 0; i < len; i++) {
@@ -70,21 +40,6 @@ void xe_clean_up(void *obj, int len)
 	}
 }
 
-static int _open_pmu(uint64_t type, unsigned int *cnt, struct xe_pmu_counter *pmu, int *fd)
-{
-	int fd__ = igt_perf_open_group(type, pmu->config, *fd);
-
-	if (fd__ >= 0) {
-		if (*fd == -1)
-			*fd = fd__;
-		pmu->present = true;
-		pmu->idx = (*cnt)++;
-		pmu->fd = fd__;
-	}
-
-	return fd__;
-}
-
 void xe_gputop_init(void *ptr, int index,
 		    struct igt_device_card *card)
 {
@@ -115,10 +70,11 @@ static int engine_cmp(const void *__a, const void *__b)
 
 	if (a->drm_xe_engine.gt_id != b->drm_xe_engine.gt_id)
 		return a->drm_xe_engine.gt_id - b->drm_xe_engine.gt_id;
-	else if (a->drm_xe_engine.engine_class != b->drm_xe_engine.engine_class)
-		return a->drm_xe_engine.engine_class - b->drm_xe_engine.engine_class;
-	else
-		return a->drm_xe_engine.engine_instance - b->drm_xe_engine.engine_instance;
+
+	return igt_gputop_engine_id_cmp(a->drm_xe_engine.engine_class,
+					a->drm_xe_engine.engine_instance,
+					b->drm_xe_engine.engine_class,
+					b->drm_xe_engine.engine_instance);
 }
 
 void *xe_populate_engines(const void *obj, int index)
@@ -203,7 +159,7 @@ void *xe_populate_engines(const void *obj, int index)
 
 		ret = asprintf(&engine->display_name, "GT:%u %s/%u",
 			       hwe->gt_id,
-			       class_display_name(engine->drm_xe_engine.engine_class),
+			       igt_gputop_class_display_name(engine->drm_xe_engine.engine_class),
 			       engine->drm_xe_engine.engine_instance);
 
 		if (ret < 0) {
@@ -243,39 +199,31 @@ out:
 	return engines;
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
 void xe_pmu_sample(const void *obj, int index)
 {
 	struct xe_gputop *ptr = ((struct xe_gputop *)obj) + index;
 	struct xe_pmu_device *engines = ptr->pmu_device_obj;
-	const int num_val = engines->num_counters;
-	uint64_t val[2 + num_val];
+	const unsigned int num_val = engines->num_counters;
+	uint64_t *val;
 	unsigned int i;
 
-	pmu_read_multi(engines->fd, num_val, val);
+	val = calloc(num_val, sizeof(*val));
+	if (!val)
+		return;
+
+	if (igt_gputop_read_multi(engines->fd, num_val, val, NULL)) {
+		free(val);
+		return;
+	}
 
 	for (i = 0; i < engines->num_engines; i++) {
 		struct xe_engine *engine = engine_ptr(engines, i);
 
-		update_sample(&engine->engine_active_ticks, val);
-		update_sample(&engine->engine_total_ticks, val);
+		igt_gputop_counter_update(&engine->engine_active_ticks, val);
+		igt_gputop_counter_update(&engine->engine_total_ticks, val);
 	}
+
+	free(val);
 }
 
 int xe_pmu_init(const void *obj, int index)
@@ -296,12 +244,14 @@ int xe_pmu_init(const void *obj, int index)
 
 	for (i = 0; i < engines->num_engines; i++) {
 		engine = engine_ptr(engines, i);
-		fd = _open_pmu(type, &engines->num_counters, &engine->engine_active_ticks,
-			       &engines->fd);
+		fd = igt_gputop_counter_open(type, &engine->engine_active_ticks,
+					     &engines->num_counters,
+					     &engines->fd);
 		if (fd < 0)
 			return -1;
-		fd = _open_pmu(type, &engines->num_counters, &engine->engine_total_ticks,
-			       &engines->fd);
+		fd = igt_gputop_counter_open(type, &engine->engine_total_ticks,
+					     &engines->num_counters,
+					     &engines->fd);
 		if (fd < 0)
 			return -1;
 
@@ -312,15 +262,11 @@ int xe_pmu_init(const void *obj, int index)
 
 static double pmu_active_percentage(struct xe_engine *engine)
 {
-	double pmu_active_ticks = engine->engine_active_ticks.val.cur -
-				  engine->engine_active_ticks.val.prev;
 	double pmu_total_ticks = engine->engine_total_ticks.val.cur -
 				 engine->engine_total_ticks.val.prev;
-	double percentage;
-
-	percentage = (pmu_active_ticks * 100) / pmu_total_ticks;
 
-	return clamp(percentage, 0., 100.);
+	return igt_gputop_counter_delta_percent(&engine->engine_active_ticks,
+						pmu_total_ticks);
 }
 
 static int
@@ -376,7 +322,8 @@ print_engine(struct xe_pmu_device *engines, unsigned int i,
 	double percentage = pmu_active_percentage(engine);
 
 	printf("%*s", (int)(strlen("            ENGINES")), engine->display_name);
-	print_percentage_bar(percentage, con_w - strlen("            ENGINES"));
+	igt_gputop_print_percentage_bar(percentage,
+					con_w - strlen("            ENGINES"));
 	printf("\n");
 
 	return ++lines;
@@ -393,7 +340,7 @@ int xe_print_engines(const void *obj, int index, int lines, int w, int h)
 	for (unsigned int i = 0; i < show->num_engines && lines < h; i++)
 		lines = print_engine(show, i, lines, w, h);
 
-	lines = print_engines_footer(lines, w, h);
+	lines = igt_gputop_print_engines_footer(lines, h);
 
 	return lines;
 }
diff --git a/tools/gputop/xe_gputop.h b/tools/gputop/xe_gputop.h
index c26db0e7e..c29412afc 100644
--- a/tools/gputop/xe_gputop.h
+++ b/tools/gputop/xe_gputop.h
@@ -9,31 +9,18 @@
 #include <dirent.h>
 
 #include "igt_device_scan.h"
+#include "igt_gputop.h"
 #include "igt_perf.h"
 #include "utils.h"
 #include "xe/xe_query.h"
 
-struct xe_pmu_pair {
-	uint64_t cur;
-	uint64_t prev;
-};
-
-struct xe_pmu_counter {
-	uint64_t type;
-	uint64_t config;
-	unsigned int idx;
-	struct xe_pmu_pair val;
-	int fd;
-	bool present;
-};
-
 struct xe_engine {
 	const char *name;
 	char *display_name;
 	struct drm_xe_engine_class_instance drm_xe_engine;
 	unsigned int num_counters;
-	struct xe_pmu_counter engine_active_ticks;
-	struct xe_pmu_counter engine_total_ticks;
+	struct igt_gputop_counter engine_active_ticks;
+	struct igt_gputop_counter engine_total_ticks;
 };
 
 struct xe_pmu_device {
-- 
2.56.1

