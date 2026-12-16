Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C30B606A321
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 21:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YEwjC66E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EFF810E28F;
	Wed, 16 Dec 2026 21:32:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4135510E28F
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 21:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797456709; x=1828992709;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:mime-version;
 bh=5r0aBBdTY1lzhiVlgxNCncPq5uMNkcEGi6C9w02X7gE=;
 b=YEwjC66Ej+u2AEwWiD8dzpE0DWQdRT9DEm+yel9MuYGXKr2qHUVsmkUe
 dlHsr7kgh8ZJDfTYMs5kXXQq246vuUPn8nxiWZpmq/Unp2l4gEzzEKNm3
 xsgZtzSIPgfFiQHymGVmMpW+jvsl6lA648uYQSMPMuWFXv5buXske17lE
 CYIS/lR5jliP2+0QHqrTSaujXiGuW6DK2bjDrK9M//7JkKIAKdftGCbjx
 ifnvjs3wMYOH3e0jg/xXtBsY4454+tlMruCjn42qw6FQdNG+MlCk5Ju8G
 evpVL8zln52A+yl3JB0FLhsbJDtUfAilGJ+7z45a7hyZ1sSO6pYu5m2LF w==;
X-CSE-ConnectionGUID: vyOGjLnpS+qPR6aEkHy7qQ==
X-CSE-MsgGUID: 34DDUJOWSFSRuGQ4MDyAYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6589940"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208,217";a="6589940"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:31:26 -0800
X-CSE-ConnectionGUID: fe4ozUj+TVaAC7qDT3aeZw==
X-CSE-MsgGUID: fD+F30sQTzqZ3S7ofsQe7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208,217";a="17724940"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:31:26 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 13:31:25 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 13:31:25 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.39) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 13:31:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nLKS4hROd9/goqBQRaBUkl1P0jdhI0EAyVqViuPF9y7HgGauMZjUcd2ZNdrMY8gfKjiyE7UUlkuj1Acq0op7Dy5kyeB64ob8OohLtj6Sd/RhzftNMXXeI5Vl6POeqY7llk7pg59n2YFCP/Gp732CsC87uJ19T1QZjDwfa8ZmGDmREYhTWG05zzsodmYTKYKyXiV2cXVy+b6RFkADU3cVBgTNEC28dB5qQklMKlPlz///QpzLhwyexgNcO1adfYxpgqTFWzlc7CkVR0P6c5vQ+i9zqIzOfMTdMkAoYdYUWf4WKhXsLa0izpoDL4lGHsjvvPmEfAXpjEuRi79Ss+e1jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5r0aBBdTY1lzhiVlgxNCncPq5uMNkcEGi6C9w02X7gE=;
 b=BgqAJn8OsjrWTEcUlK7Z2/v6FF/HxHgWd72/6nWGUpemhA009xNIREObtkRZyU1fjlto88zpaaZovKTys4S4WUFFu+f0aKETRF5GfKTSCUFbyka/L/K2aWPIFdSG6UG3fooFcv8Cul9o2DnC1w+Su6T2E8HW9KOs7RtL7BO68Bf8v12153LC4rV2GMoqt5uz29B/2Amxbn4GfiB202z8Y4UM4f0huCIsmzMkgXrL9hR/K7ykUZuNDd3Z2aP1q6OWZnLhQIdMgoKhwOY+McM6OX8PBYkhvzU5uznBYbiGALHzL20Zue1CIFmxjKElBtF7rKqwmwpjZRTrRnm4+xPJRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9304.namprd11.prod.outlook.com (2603:10b6:208:57d::5)
 by DS4PPFBF67129C1.namprd11.prod.outlook.com (2603:10b6:f:fc02::49)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 21:31:23 +0000
Received: from IA3PR11MB9304.namprd11.prod.outlook.com
 ([fe80::6349:cd26:d23c:4ece]) by IA3PR11MB9304.namprd11.prod.outlook.com
 ([fe80::6349:cd26:d23c:4ece%6]) with mapi id 15.21.0688.011; Wed, 16 Dec 2026
 21:31:22 +0000
Content-Type: multipart/alternative;
 boundary="------------5ZcWXU5JKLCjwKAWNPMT3Vn9"
Message-ID: <a6709cf7-fa49-429d-b901-7740ad3f52db@intel.com>
Date: Wed, 16 Dec 2026 22:31:17 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t v2] intel-ci: Update VF and VM blocklists
To: Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <ramadevi.gandi@intel.com>, <himanshu.girotra@intel.com>
References: <20261216163554.190749-1-venkateswara.rao.muppidi@intel.com>
Content-Language: pl
From: "Kolakowski, Jakub1" <jakub1.kolakowski@intel.com>
In-Reply-To: <20261216163554.190749-1-venkateswara.rao.muppidi@intel.com>
X-ClientProxiedBy: WA2PEPF00000FBC.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::6cc) To IA3PR11MB9304.namprd11.prod.outlook.com
 (2603:10b6:208:57d::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9304:EE_|DS4PPFBF67129C1:EE_
X-MS-Office365-Filtering-Correlation-Id: e9fab41b-5f0b-4413-b348-08df5bbbee48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|18002099003|22082099003|10067099003|261021123027099003|261026121527099003|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261022105027099003|261102123227099003|6133799003|11063799006|56012099006|8096899003;
X-Microsoft-Antispam-Message-Info: eAdXPNQHgPP/xCkXjau34Tpnq95Jrwh6bsQnjQEmQHIS4mVVwEzSKeZ3QDZMldzXRPjIRjl8eKDkDfyCPsqYtlKZVceQRhoLo+e2qZQ7XSjZuxtaV7JImZ4c8x78jYI6V3XYyyQi6fzY+O2V9GFCHW9nX5QQnr+LfLk6ENVB0574CN8pqEsAl6xLUXXS/WtKR2ISvCwwNOULSsoREd7m0gvzcXOM0I5ikRNlKnQjTxRRwQHlHju4Ss4R58eSv8yJ9d0AmbWBIGJp4xEu1dYrot7RoyrqoLpkGgJo+Fi/irTxojvMfNWSPU1Ouqv7/Nom0QGEuBzwp7jSIOfBbWNm6vcdBgY5SjkYC5MWWyxdOK7/l4nP2BpzpmWcX57zd3hebhVUV0ff6+3Jz9US5KGDS3FPQsWFmFjr6H+ZUquqPpniDHupNoP6h5pxGrYqWWwsMKX8p1tIAtNVpgmpR3tN9QMl3EEE52TMC5W++TbfVD8JJzPjpdsabdsfZmzMX6i1eg0eQOuApRAPydv+xtZfDs36zfEzSfiOumL6AyoDoQTqI1BIoz8Fu+Us7BmRDe90Ks0Vlmplaq9KpECGdx/hj8VR4w6qyqV62D8az+ExXzpgNCi3TISAxFxkm7MSmm7kpOnlQHOqeC6WMxrRqup7JB6Fhn+4cMU/AisSM9jtCvw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9304.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(10067099003)(261021123027099003)(261026121527099003)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NkxhbmZDQTBCeGN5N2tMcW5oRjgrWlNjbmI1ODVBdklnT3FMdCtwYnlqNlVK?=
 =?utf-8?B?Snc5d0ZlL3VIRUVrNVNiZkkvZDBubmFYMEs5SVk1ZFU1emZPRUg5aCtoQ0wx?=
 =?utf-8?B?ZzA5b1pacW1sYnN0WkxJYkw0VTdjczJVckR4MkhZNHVkYUhmQ0xpM3ZiTEdP?=
 =?utf-8?B?SmYwWHpocE9XVVRrN1ZJSUxodDVnMDkzS0hMRjh2SDlSMnNadHA4eEkwQVNN?=
 =?utf-8?B?Z3ZpWkVJZUhPV3RoTHRQTGpsQlEzc255WUlmVXQ5RzBJYTZFYi9pdVdmK3Bq?=
 =?utf-8?B?T3FicnlIZVhCM3R3UktYRThneFJ0dkV0NnlUQ1duQ0ZIUkRnRzFvUWN4L2Fp?=
 =?utf-8?B?KzhXZlk0SzZBcDMxekdvQXZpSzllVytvRU1IY0pJbkxDd1dTQkk1cWVLODFG?=
 =?utf-8?B?MW1qaFBudnVnZ0xhNU52RXhTOXFCc01HMDEvUE51SE96QVZEZlJIS1ZkQXNY?=
 =?utf-8?B?R2RzY09PSHIxNjJxVk8yNTJrejdmS0krc3pXeWdSWVpQNFZFUytrL1pqUVpz?=
 =?utf-8?B?cnYrak8vL0pzVDJXaTVHaEVWeCtxR2dhbzVFLzFabHNDL3dBbzlXVXpza2o4?=
 =?utf-8?B?VXc5Y211a3ZraXU4aFROdkQ1L2lpdnRqRm9XR1p4aTFuVUtHYXhreFltQVkr?=
 =?utf-8?B?QW9pREthMHErb3JoOHREMURYL2UyTDVmWTJyakxHanNQWDJPT0NDUEZ4Uk82?=
 =?utf-8?B?eWFCNHRDNTd4Z21pU1ZlMFN6eU8xOVV2dGxFaUtybnpPNTI3MGRaenlnRzJH?=
 =?utf-8?B?S1N5VUNUZ3ZkazArL21WbGJPUE9XUytVWmlMZkh1ck0rZlhIbmZUSnJ6ZkdL?=
 =?utf-8?B?eCtaTkJ4WlU1ZHdiSi92ai9xbFZYeDYwOWMxVHVBMm1EelBlYWIyVEY5K0gw?=
 =?utf-8?B?U3pLenRtYWVIWi9Za3F6QWQrRld1QWZoWEZZNjB3MDkvSCtaTm5ZVHhrQ0M2?=
 =?utf-8?B?SG1kVHlXVkcrcWxoVEJ3VUlWbHNyNFhJV3V1bnQ0dCtPbFBuZ3o1VHJJNSts?=
 =?utf-8?B?VmdCS3Jud2U2ZHFvR09QTzRPY2RUM2NZRDhOWGkxcnBGUE5PaWgxVk1qRFRG?=
 =?utf-8?B?REVEWWlZL2oybyt5eWc0Yk90MHFXNDEybklJZEhEeWo3U0Jlb2JSTGpTVzNI?=
 =?utf-8?B?VmduY3lLaExmZUwrR0FvTzgyMm1LZHJZMlliY0FCb2FST0pPQnozUnRPcE1N?=
 =?utf-8?B?cHlDTVhjVmc5R2tMeHBvTy9wK1dlQWFkMVVVQzkvaWRlYkhydzAzcTM0cUYz?=
 =?utf-8?B?T3hjOG00VlExdGc4LzFOdFZyTmR1Rk83cUFkeTkwRWtaUk01aXlERjJRcXJI?=
 =?utf-8?B?NTdZZGpVakFDNUxEQm9IRUU5Z0szLzR5UVBGNXlPdmc0RE1oTWpYNDRNeU1O?=
 =?utf-8?B?UVBwdVNXaExBNlBHbStmZ09EMnBlMURSZ2c3a2VzaGZHSy9ydHd0RC9YeHZV?=
 =?utf-8?B?Z0xLaEM4Q0llUm9ROU1RcHY2MmdEK2loeVpxdkd5Z1pTemRkek9SeHlXNTRa?=
 =?utf-8?B?NWE3aXVvSTUvZW1qYmNQd1JQWjRGa2hnWldrckRpbTluMEt1elFNK1djVDBF?=
 =?utf-8?B?Yk9pam1UdmxiZy9nUUQwYnFESXJTL1JEdW5IaW0yOVBRbG5WZlhlL2d3NVQv?=
 =?utf-8?B?VTFwTVhKdW9RMHBiUHBJTEZtK3ZJVmNhMWpVeXZ5VkZJRFowRVBoQUVxZEpy?=
 =?utf-8?B?RUltMEFpeGpmZ2RuQzVaQWRiYXNXalQyRDR6eEZ0eUhCdGRxNFdVU2syelFG?=
 =?utf-8?B?Y05rMEE3QU9VbjM2UXZlSGMxSE03RDlnaXAzbHhBQlI5Yzh0b1VKN0wrN1ZZ?=
 =?utf-8?B?YlZzL0hsOVB4elBjcXh3NytVQjlhUjVXRDFyME5Vc0wwTUJReUFOMUxpSUdH?=
 =?utf-8?B?bkNEQ3llMHhUVENmbUtlMklSODhLN3l1Sm1EVGZVMXRTRVlTejV0bE1WSndM?=
 =?utf-8?B?TmlpdjBKdzVFSVNROTdJdmM2ZnQ0ZmhmMFFPU0tVTkpLbVBzQ0JkLzBIa0Fx?=
 =?utf-8?B?clFRaFVkV2RGWFlYZzd5WGtEbUdjSW1QV0t4R0RwZHhFVHhxVlpOeVBsaUFN?=
 =?utf-8?B?aUUwUGRObWxhSk13RUpQMFdOcndlZnJoWFN1aXFPMGVseU5mL2o1OE5iZ3Fv?=
 =?utf-8?B?bEJkbk1FY1p0eTZLdndTam8wRVdDNS9KVXB1K1Fhc1o1V0VSUGpIL3hvUVRo?=
 =?utf-8?B?dGVxa2dKclFHVWc1SVZwUFh2cU9OWHRUR0FiREJsblROd3hPTFpRSUxETm9x?=
 =?utf-8?B?aFpVMzVvK25CTTJvRmtOWGxoZTRhbzhTVGxkWFVJR1VtN3F2RUM1eFhDWVps?=
 =?utf-8?B?VzRoYWlTbnkzcDZIUWFpWTk4UzlWRXZOT0RST2dleWFSVXpXQzUwcCtRd0d2?=
 =?utf-8?Q?n7Jag8OrNUdIHwhc=3D?=
X-Exchange-RoutingPolicyChecked: n7slnzcK+4cSYUpRmgEFyYgcRtJ0LiC60cxT8vgHlmHCvwufEgcqhUhtgf2kii4UNcbQFB7svKKh++pFxJIvtTExH3Hb/seNGpqMdhcmClvtg2TPgzzM0nuqzm3DtcRuF0A86pADoVpT+L3IXWR1GD+SjcCbuaRAid24uWOG+ifc6buT/LpFmk7qAib/UMN3ilwo8mx9EFQeL+wyIHsOjDJ30gKUgy2WFCO86lB3xYre44Q/2rpBXqTQrROdz/6WxPJzobjWBuz644eTmWpISg/uoCHdAK7YknzOwAOJGArN5lAEBEvjQH+WKjI+7LbtK4jcUX6awLJspTjb0olU+g==
X-MS-Exchange-CrossTenant-Network-Message-Id: e9fab41b-5f0b-4413-b348-08df5bbbee48
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9304.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:31:22.7079 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YG9LpWJNbSEWSN+viUxbhZYuqE2DDtK5qo9E50D2ZOe3vtEybzS1SdVb6pguzbcXFmzISELCwfTOAlKIBqVTCdgF/R+wJ0XPEEvyxFX9gCY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFBF67129C1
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------5ZcWXU5JKLCjwKAWNPMT3Vn9
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Venkateswar,

just 2 minor nitpicks described below, with those corrected:

Reviewed-by: Jakub Kolakowski <jakub1.kolakowski@intel.com>

thanks,

Jakub

On 12/16/2026 5:35 PM, Venkateswara Rao Muppidi wrote:
> Add enteries to the xe.sriov-vf.blocklist xe.sriov-vm.blocklist
> for tests that are expected to skip in SR-IOV VF and VM environments
>
> - xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?: context restore
>    is not supported on VF/VM.
> - xe_ras@gpu-health: gpu health sysfs is not available on VF/VM.
> - xe_pm@d3cold*, d3hot*, vram-d3cold-threshold,
>    s3-d3(hot|cold)-basic-exec*, s4-d3(hot|cold)-basic-exec*: runtime
>    PM (D3hot/D3cold) is not supported on VF/VM.
> v2:
> - Instead of adding five new xe_pm d3 entries, fix the existing
>    'igt@xe_pm@.*d3' regex to'igt@xe_pm@.*d3.*' and update its comment
>    to "PCI and runtime power management capability not present in VF
>    mode" (jakub)
>
> Signed-off-by: Venkateswara Rao Muppidi<venkateswara.rao.muppidi@intel.com>
> ---
>   tests/intel-ci/xe.sriov-vf.blocklist.txt | 11 +++++++++--
>   tests/intel-ci/xe.sriov-vm.blocklist.txt | 11 +++++++++--
>   2 files changed, 18 insertions(+), 4 deletions(-)
>
> diff --git a/tests/intel-ci/xe.sriov-vf.blocklist.txt b/tests/intel-ci/xe.sriov-vf.blocklist.txt
> index a1d4b4e7c..0d7c6c81a 100644
> --- a/tests/intel-ci/xe.sriov-vf.blocklist.txt
> +++ b/tests/intel-ci/xe.sriov-vf.blocklist.txt
> @@ -47,9 +47,9 @@ igt@xe_exec_reset@gt-mocs-reset
>   igt@xe_live_ktest@xe_mocs
>   igt@xe_pm@.*-mocs
>   #
> -# PCI power management capability not present in VF mode
> +# PCI and runtime power management capability not present in VF mode
>   #
> -igt@xe_pm@.*d3
> +igt@xe_pm@.*d3.*
>   #
>   # freq0 node not available for VF
>   #
> @@ -84,3 +84,10 @@igt@xe_pat@pat-sw-hw.*
>   # VF does not expose intel_vsec crashlog and telemetry in sysfs
>   #
>   igt@xe_pmt@.*
between line with 'igt@xe_pmt@.*' and '#context restore is not supported 
on VF' add a line with just '#' to keep formatting consistent
> +#context restore is not supported on VF
> +#
> +igt@xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?
> +#
> +# valid Skip: gpu health sysfs not supported for VF
remove 'valid Skip: ' (no need for that, other comments don't have it)
> +#
> +igt@xe_ras@gpu-health
> diff --git a/tests/intel-ci/xe.sriov-vm.blocklist.txt b/tests/intel-ci/xe.sriov-vm.blocklist.txt
> index 788adf5c6..2beb01ce0 100644
> --- a/tests/intel-ci/xe.sriov-vm.blocklist.txt
> +++ b/tests/intel-ci/xe.sriov-vm.blocklist.txt
> @@ -48,9 +48,9 @@ igt@xe_exec_reset@gt-mocs-reset
>   igt@xe_live_ktest@xe_mocs
>   igt@xe_pm@.*-mocs
>   #
> -# PCI power management capability not present in VF mode
> +# PCI and runtime power management capability not present in VF mode
>   #
> -igt@xe_pm@.*d3
> +igt@xe_pm@.*d3.*
>   #
>   # freq0 node not available for VF
>   #
> @@ -81,3 +81,10 @@igt@xe_pat@pat-sw-hw.*
>   # VF does not expose intel_vsec crashlog and telemetry in sysfs
>   #
>   igt@xe_pmt@.*
ditto
> +#context restore is not supported on VM
> +#
> +igt@xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?
> +#
> +# valid Skip: gpu health sysfs not supported for VM
ditto
> +#
> +igt@xe_ras@gpu-health
--------------5ZcWXU5JKLCjwKAWNPMT3Vn9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p>Hi&nbsp;Venkateswar,</p>
    <p>just 2 minor nitpicks described below, with those corrected:</p>
    <p>Reviewed-by:&nbsp;<span class="ws-pre-wrap extended-commit-description-container pb-2 text-mono wb-break-word prc-Text-Text-9mHv3" data-component="Text">Jakub Kolakowski
        <a class="moz-txt-link-rfc2396E" href="mailto:jakub1.kolakowski@intel.com">&lt;jakub1.kolakowski@intel.com&gt;</a></span></p>
    <p>thanks,</p>
    <p>Jakub</p>
    <div class="moz-cite-prefix">On 12/16/2026 5:35 PM, Venkateswara Rao
      Muppidi wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261216163554.190749-1-venkateswara.rao.muppidi@intel.com">
      <pre wrap="" class="moz-quote-pre">Add enteries to the xe.sriov-vf.blocklist xe.sriov-vm.blocklist
for tests that are expected to skip in SR-IOV VF and VM environments

- xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?: context restore
  is not supported on VF/VM.
- xe_ras@gpu-health: gpu health sysfs is not available on VF/VM.
- xe_pm@d3cold*, d3hot*, vram-d3cold-threshold,
  s3-d3(hot|cold)-basic-exec*, s4-d3(hot|cold)-basic-exec*: runtime
  PM (D3hot/D3cold) is not supported on VF/VM.
v2:
- Instead of adding five new xe_pm d3 entries, fix the existing
  '<a class="moz-txt-link-abbreviated" href="mailto:igt@xe_pm@.*d3">igt@xe_pm@.*d3</a>' regex to '<a class="moz-txt-link-abbreviated" href="mailto:igt@xe_pm@.*d3.*">igt@xe_pm@.*d3.*</a>' and update its comment
  to &quot;PCI and runtime power management capability not present in VF
  mode&quot; (jakub)

Signed-off-by: Venkateswara Rao Muppidi <a class="moz-txt-link-rfc2396E" href="mailto:venkateswara.rao.muppidi@intel.com">&lt;venkateswara.rao.muppidi@intel.com&gt;</a>
---
 tests/intel-ci/xe.sriov-vf.blocklist.txt | 11 +++++++++--
 tests/intel-ci/xe.sriov-vm.blocklist.txt | 11 +++++++++--
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/tests/intel-ci/xe.sriov-vf.blocklist.txt b/tests/intel-ci/xe.sriov-vf.blocklist.txt
index a1d4b4e7c..0d7c6c81a 100644
--- a/tests/intel-ci/xe.sriov-vf.blocklist.txt
+++ b/tests/intel-ci/xe.sriov-vf.blocklist.txt
@@ -47,9 +47,9 @@ igt@xe_exec_reset@gt-mocs-reset
 igt@xe_live_ktest@xe_mocs
 <a class="moz-txt-link-abbreviated" href="mailto:igt@xe_pm@.*-mocs">igt@xe_pm@.*-mocs</a>
 #
-# PCI power management capability not present in VF mode
+# PCI and runtime power management capability not present in VF mode
 #
-igt@xe_pm@.*d3
+igt@xe_pm@.*d3.*
 #
 # freq0 node not available for VF
 #
@@ -84,3 +84,10 @@ <a class="moz-txt-link-abbreviated" href="mailto:igt@xe_pat@pat-sw-hw.*">igt@xe_pat@pat-sw-hw.*</a>
 # VF does not expose intel_vsec crashlog and telemetry in sysfs
 #
 <a class="moz-txt-link-abbreviated" href="mailto:igt@xe_pmt@.*">igt@xe_pmt@.*</a></pre>
    </blockquote>
    between line with '<a class="moz-txt-link-abbreviated" href="mailto:igt@xe_pmt@.*">igt@xe_pmt@.*</a>' and '#context restore is not
    supported on VF' add a line with just '#' to keep formatting
    consistent
    <blockquote type="cite" cite="mid:20261216163554.190749-1-venkateswara.rao.muppidi@intel.com">
      <pre wrap="" class="moz-quote-pre">
+#context restore is not supported on VF
+#
+igt@xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?
+#
+# valid Skip: gpu health sysfs not supported for VF</pre>
    </blockquote>
    remove 'valid Skip: ' (no need for that, other comments don't have
    it)
    <blockquote type="cite" cite="mid:20261216163554.190749-1-venkateswara.rao.muppidi@intel.com">
      <pre wrap="" class="moz-quote-pre">
+#
+igt@xe_ras@gpu-health
diff --git a/tests/intel-ci/xe.sriov-vm.blocklist.txt b/tests/intel-ci/xe.sriov-vm.blocklist.txt
index 788adf5c6..2beb01ce0 100644
--- a/tests/intel-ci/xe.sriov-vm.blocklist.txt
+++ b/tests/intel-ci/xe.sriov-vm.blocklist.txt
@@ -48,9 +48,9 @@ igt@xe_exec_reset@gt-mocs-reset
 igt@xe_live_ktest@xe_mocs
 <a class="moz-txt-link-abbreviated" href="mailto:igt@xe_pm@.*-mocs">igt@xe_pm@.*-mocs</a>
 #
-# PCI power management capability not present in VF mode
+# PCI and runtime power management capability not present in VF mode
 #
-igt@xe_pm@.*d3
+igt@xe_pm@.*d3.*
 #
 # freq0 node not available for VF
 #
@@ -81,3 +81,10 @@ <a class="moz-txt-link-abbreviated" href="mailto:igt@xe_pat@pat-sw-hw.*">igt@xe_pat@pat-sw-hw.*</a>
 # VF does not expose intel_vsec crashlog and telemetry in sysfs
 #
 <a class="moz-txt-link-abbreviated" href="mailto:igt@xe_pmt@.*">igt@xe_pmt@.*</a></pre>
    </blockquote>
    ditto
    <blockquote type="cite" cite="mid:20261216163554.190749-1-venkateswara.rao.muppidi@intel.com">
      <pre wrap="" class="moz-quote-pre">
+#context restore is not supported on VM
+#
+igt@xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?
+#
+# valid Skip: gpu health sysfs not supported for VM</pre>
    </blockquote>
    ditto
    <blockquote type="cite" cite="mid:20261216163554.190749-1-venkateswara.rao.muppidi@intel.com">
      <pre wrap="" class="moz-quote-pre">
+#
+igt@xe_ras@gpu-health
</pre>
    </blockquote>
  </body>
</html>

--------------5ZcWXU5JKLCjwKAWNPMT3Vn9--
