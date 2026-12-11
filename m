Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1776C606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 13:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rg7FsfOH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDD1C10E06D;
	Fri, 11 Dec 2026 13:09:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D6BF10E953
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 13:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796994497; x=1828530497;
 h=message-id:date:subject:to:references:from:in-reply-to:
 mime-version; bh=KXeCfOtS3QvhapzKPUAze2fVwaiQGx6Nj5yfMsqgn50=;
 b=Rg7FsfOHUAKguKGm7EssOFtBY0SZ81pITq0oEuBu79YN/xnHSg3v1LP1
 41+fCUSPk+Xpj3OlDzQqfbplDDnB8gV4NgyYvIg4glUckKrSe3HZqcdYn
 WwLvSPOeLWnpaoia4OJuOHDJyJt+SkLt9CwEV0F1KzVb1ViEfWZNcypJS
 SoInjGWV5enDxQxsJLYD1Wc6kjYFynTaiP134S9k/WOGZUeAlYHpV0eLX
 m4wY2Ncexfii+TZ57i/C26cPVi/Uw5Po38iu9BZOogjQ7J43gnIgelKPI
 bR43kdKvDsESH3q1qd77Tvv/LVh0z+gOXPe/C7XxeQ8wbE5Q55ACHQTcU Q==;
X-CSE-ConnectionGUID: 6hcECgzGSa+d2sMnrP54yQ==
X-CSE-MsgGUID: 3+WJHG9UTy2vFiFU6SMsHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6019372"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; d="scan'208,217";a="6019372"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 05:08:10 -0800
X-CSE-ConnectionGUID: AI5tvC9gSm2vk8NR1cvOng==
X-CSE-MsgGUID: rQdUVh2LRZCL44NSo10bjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; d="scan'208,217";a="17817119"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 05:08:09 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 05:08:08 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 05:08:08 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.56) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 05:08:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pi3DYQLS69HzdU1ITe2BY0JQoo3xZB3zXzX2baa1dxM0Xkfah4MPd16oH/wKrYESsMyPv/4hs86vd0H6SEO1Qdy2RilbZ+IR6+oPXv6WwibR+U0ZRoPcZajTnyNPX4Y1F0kLyZR/PfL4TO+bzfY3CTVrIP9OrSP9rlz+Lopge/AKZK7pdxmShZeT0gKCcc1bOVocshGgkHea/j6aFg6/xS7m+kq9T26AyocDIcZkjfMPsMmIu0wWIMDCm/Qc+43YBgsCnTBzL+yP7MrhgUYogOtvDOW+qlKeb8W0P1D+DPZ+Rgr5BK29StwNpZq1d58vIZ5KgeM/TiKE80YXu0O8HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KXeCfOtS3QvhapzKPUAze2fVwaiQGx6Nj5yfMsqgn50=;
 b=ZewK7bgx6RffLayqD0ulw4TUz2RAiqAgi4iCl7CBUnN+3QAgcLayfGio6H3zYNcLedfSbH+tyBrw4Dwh7kib+RHPaFO6zFhnIkETTkC/Yw8bdeJRvrIfw03wG054owOwu0nCVxRFohCPZMNGwdNcqjAhII4HGCnVtpZ+e66KyWAJ5aK39QFCymzy3w04PJSqQ/eDz3sa4fL72N9ZH3/WMn5O5BokW66LfpDrniGxzJSM9W8+RNLBIGH+oUKHKmVQvVnHZXBKegOCj13ZtHuTnLQembf0P9BVIDZxeBWL2NRVS8owuog2xZeNXXqvcdtvVtHSapRsJpGaYFu/vm+54g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW4SPRMB0066.namprd11.prod.outlook.com (2603:10b6:303:221::10)
 by MN6PR11MB8217.namprd11.prod.outlook.com (2603:10b6:208:47d::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 13:08:06 +0000
Received: from MW4SPRMB0066.namprd11.prod.outlook.com
 ([fe80::d7c4:91fc:1167:120e]) by MW4SPRMB0066.namprd11.prod.outlook.com
 ([fe80::d7c4:91fc:1167:120e%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 13:08:05 +0000
Content-Type: multipart/alternative;
 boundary="------------mt0hp5GArr7d0T0kw145I5oG"
Message-ID: <8c9a0924-2eb5-409c-bd22-0074c407da0e@intel.com>
Date: Fri, 11 Dec 2026 18:37:57 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 2/2] tests/kms_vrr: add top-down/bottom-up full range
 virtual RR subtests
To: Lee Shawn C <shawn.c.lee@intel.com>, <igt-dev@lists.freedesktop.org>
References: <20261209054821.1548023-1-shawn.c.lee@intel.com>
 <20261209054821.1548023-3-shawn.c.lee@intel.com>
Content-Language: en-US
From: "Naladala, Ramanaidu" <Ramanaidu.naladala@intel.com>
In-Reply-To: <20261209054821.1548023-3-shawn.c.lee@intel.com>
X-ClientProxiedBy: MA5P287CA0216.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ab::12) To MW4SPRMB0066.namprd11.prod.outlook.com
 (2603:10b6:303:221::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4SPRMB0066:EE_|MN6PR11MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: 16926466-73e6-43bf-91c3-08df5787cb47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|10067099003|22082099003|260925022911599003|56012099006|260925021911599003|260925021311599003|261022113327099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261021123027099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|11063799006|4143699003|5023799004|6133799003|8096899003|3023799007;
X-Microsoft-Antispam-Message-Info: 0Dm0xRWRtC/5KaVN1dHSVLe77bHWRQZk8v//8D5AL7urAj2KImpUsxmPCSbyFmlOoYrHJyL7jESqS2SQuV5gE9lA9H/5+VhqY/guMu1a51m8CJyN2b/kzBQq27LzarVRl3r0qA2X6rbUQZgIcs+lM/C+MfU4Wjj2ESdeINPqd5bVZRU2lmGyOaC0P9NdoKdsABoXVnyStRd7+DYPR4ZSerjw3/A28u2cXUDnl2Wnqgi7jwzC5w/GrusGmCXsxyVoEOrVrM+lqLGvyhA2RxHvJcyR0FcDzcMNf4EZNrKmKiGZRVg3AR/+Phwf5Som6IXlJuToCz/zA1+EZtdXSuB/v4A0eQfIVuZwM3wKjCaIUrJkyCa3MYN7EKEmH5iWeX/gasyT87IYNJfnWQi4hjHk8/klF0fQw/OjD5pn2xJfu47xYwcbcDqa5hjFGrVzQZu0p9fPtLnnppiqWqnOKcItVY5aD5vjpkZ9i79sJGC1vQkDI+HhOOdIDTe5UqQwsA2cv1Y3jGut6+taWQStpU3t5XathMqf31QgoBLB+ztJRwc4YVT74oSRQ/Xi+eYuPV6AQy3UY/rJGL7jAEVGSNgxvpXheSgifevmpvdGOOtq+/MsFrcinQt3tXEYDNoZ4U/pyx0LCarV1HDqcjenQkiPItvQ77YV6fBflHUJWXxq/Hc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4SPRMB0066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(10067099003)(22082099003)(260925022911599003)(56012099006)(260925021911599003)(260925021311599003)(261022113327099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(5023799004)(6133799003)(8096899003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TUF5bWFYUVBmcG5ZckJKRVc3N1p6MFF1d29EM2pwdENFV3k2bHY2UUsyRG1H?=
 =?utf-8?B?TG1RbUVEckFPd1I2OWgyNlJyb21FN1E3aExyS2ozWXQyYTE1ZWlqb0JUMGIx?=
 =?utf-8?B?V21mdmNFeC92Sm9KWktHT2x3RWt0NTl0MS84c2Z1ZUZZSTZOZldHL09kQ2xu?=
 =?utf-8?B?OFVKaFZKU3BhVy9aejI5WC9UeU41eXpaam55dDVhMjAwRW9jL0Z4ZHFGNVdn?=
 =?utf-8?B?VHp0WXE3V3Fnd05Lb3c5Nm5XNERHSWZXa29PYyttZ0VWTmhQVGJLL09JSTY2?=
 =?utf-8?B?Q1dldm1lWGx0a1pMOVhHYkFTekREd1FRNFNFUWY4a1VIemlpODljMUpENklp?=
 =?utf-8?B?UlhWcHdPbVNiaW5uRE1KdTJCQ2xndThhK1grQ1lueG91Q1ZoeXB6dzdoN1BK?=
 =?utf-8?B?bVo1bG9na004ZHpBOGdJM25Qa1g5RVRIS0hyeEpYUEUyRVJ4OEk1UkNiTnVF?=
 =?utf-8?B?UGV0RFFSdzFML25iOFg2WmhFcXY4L0FLbFlXdlNGK1c5MHc1SmlQV1RaQnZ1?=
 =?utf-8?B?WUlEbG1tUUZzYnlrWVhQRDFkRVduK1dlZ1BZd0hTZEoxSnJYSllpV2QxUXVx?=
 =?utf-8?B?eldPNFN5WWQwdEYwRzB2LzhKcHdEUG16bmc0WFFidjFkSDV1VnBnSUtkT0pm?=
 =?utf-8?B?cnlaNGRjV3ZlSWNQZjh1QnZrU1dJL2dWUm95VTA5dUZLTERTKzF1Z3cvYUZE?=
 =?utf-8?B?RVdXaFRCTWQzLzlRWTVmVEFFeFQyQlFyUG5iaXdFWWE3M3NPeU5BNDZIaXcv?=
 =?utf-8?B?ZXJ6d3FVY1l2RnIrY0lCV2VvaWRqTjZqTmNaUlQ1Q2dvZDZkcFdCdS9xNWJ6?=
 =?utf-8?B?RkZiSmdlOXdHNllWNjcxVExwdjJGdjdHV2crMHBQdmFVRFlpci9Sd2pKeTV5?=
 =?utf-8?B?OWRnZVR4VGRNUkR3b1pUem1kOHZTQ1M5LzdwOGhqTkpQK0FKKzQ4K0Frb1M3?=
 =?utf-8?B?LzZHelI4ZHBlUzJrSDRpd1l0dlBOcGczT2tpWUl6Qlk0R3lrN3hDdWtQVEM5?=
 =?utf-8?B?Y3YxUWVYcEZxZ0E0c2hIRWI0VC9GZzVnRUpCdURBSnd3cWd6NS8vMnVMblEx?=
 =?utf-8?B?WlU3Q2RlZmZkMDkyRG1ZVkRKUVJzZGlRbEhkN2VvYU5hK21kU0hmbDlEd0N4?=
 =?utf-8?B?L0JoS3JZNVEvYVRUNnVEZ0duOXZrRFVmWHU0MnNnVTc2NHd2WGtQZ0ZVUWpp?=
 =?utf-8?B?Z1pFY1A1QzBrMVBjeXJiaGVUSW92STA2ZlhISmRNQi9DL3BTKytpajJjRW9I?=
 =?utf-8?B?OC9uNjgxYkNJdXNuT1k2MXQ2UlkzcC8vSDNoOWR6T0cvWGhjMU1xOTQwSGMx?=
 =?utf-8?B?bTZYVjBOZHRVaGhtQ0VWTDBwSzdwb3FTcWlHWXhzaXVaZ21UMy9Jcjhtc2dk?=
 =?utf-8?B?bHRWYk5YdnR2ci95K3JOemtzcGtjVHdsbVNLSHl4RnNFMGZSeFFKT1E4VnRZ?=
 =?utf-8?B?bGlPRXREY2JNdXNWcnpvVEJMWGk3WmZueWVsRlRjM0F5QUw3RlB1N0hEQTRR?=
 =?utf-8?B?WGc1V0VoOCtDanlCdlRtTE5YekU4QWNCb2VIWU85dnlYOWFBdi9VRmJGNHI0?=
 =?utf-8?B?OG0xWWhnS0w4aGZQanFCa0RIQUg1ZnY2NmoxWWRzMnVnMjVhMVdVOC8ySS9D?=
 =?utf-8?B?NFhiSmZkSmdKQlF0R1l3dzFzQnpWNDNwR2pkcmkrbUJraTB6WnkrWWZhdURj?=
 =?utf-8?B?K3YvL3dsWTNHVjdCQlQ2NUE5c1NHUTVoU2VpaGxWQkJ3dnBkRGluWUV3Nzl0?=
 =?utf-8?B?MVN5MXd1aWdGcU5HZGJ0TnRMM05adC91MnhyNkt2V0tPQWk3VFI0MUR0N1g0?=
 =?utf-8?B?OTVpSjNEdmwrSUVyRHZYNjc3NUttWE02Y2dpSG9DV3pJTDZvQ2FnRUIzbm5V?=
 =?utf-8?B?UC9ZWDFxaExpcVBLczdQVFVkZGs5NFBTd1ZlZ2szdnQ0bXBkMmxEOHlRMGc4?=
 =?utf-8?B?ckRzT3ZGVjJHT0RYTnhVL1JjZkNxUENaVysxM1Q4cHFPMkZFS3hUWXgzZG04?=
 =?utf-8?B?T1RSZmx1Qlo1Rm1KNjFNOEMxZllaTkR5RW9Ub3hTaThHN0RZNkNOdEltQm84?=
 =?utf-8?B?Wmc0cEw4bm00WXg4THlaNVQ1dFJLWjNIcWRTUGVHS0NKbGYwZXpLYXhKZHZK?=
 =?utf-8?B?cDN1cVQwOXpkUXN6YUhzL1dhU2QwYWZwd08wL0F1WmIyRDVDaHc0ZWtyZGt5?=
 =?utf-8?B?MGhFZzNoWE9EcDJ6U0FYVTZXY3c5N2ZaUk45YWhEbEU2T3RaTUUzY2hLTTZ5?=
 =?utf-8?B?WkdjT2ZySXYyU0diNlg4RTVORmxsNlc4K1hjdFo0djA5QytYVllCS2VhWVp2?=
 =?utf-8?B?QXVqNGpUNjBPT21jM3U0WmlzaGV3Rmt4TjZySGVyMkV0V2NORFJLNW51MmlG?=
 =?utf-8?Q?6a2N7B07HvUZ15J8=3D?=
X-Exchange-RoutingPolicyChecked: SRiskLNoPN8BDfqmzrudYRArzMMnHqUgl+/vYB6e+y/zayuPnUB0vbGCnUBz8W2RRIoVQoxYmvYOC/hARo01LC3iu8WVtreAJQVU46VWArszsLvobNm2HYNlOWP/obVj4M5ufSWe68JLhzaApQY8mme8xAtKcuXDLKmzwjGWJyQ/hr6dhfMEgmMDeC1hPE9Z+R8hSot9PHB7cRfq6cbhfFjzIUygayt55aSioD2jPn4TY9uxN8miAZwZ8qXnaJEr+TZGpd9B4d01f5LS75ZlCwV0ap8XigWNTGGIZsqIFAmMnST/LCNNV8oJ4kse3J64WwefChCgc3r7XZTlvFIQIw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 16926466-73e6-43bf-91c3-08df5787cb47
X-MS-Exchange-CrossTenant-AuthSource: MW4SPRMB0066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:08:05.6499 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h7NU7FD/Y5NFZMdJwGSSclvXRDPwMLg0xIPh+8b88ZBnTyA0h4SPtTPW7fHXzzXNqN83DG7KPhZQjA5hYxM1e5ZIZE4j6VMcn/v5BumfZQE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR11MB8217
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------mt0hp5GArr7d0T0kw145I5oG
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Lee Shawn,

On 12/9/2026 11:18 AM, Lee Shawn C wrote:
> Split seamless-rr-switch-virtual into two subtests that sweep the whole
> VRR range in 10 Hz steps:
>    - seamless-rr-switch-virtual-top-down: highest -> lowest refresh rate
>    - seamless-rr-switch-virtual-bottom-up: lowest -> highest refresh rate
>
> The test always starts from the highest refresh rate mode. Virtual modes
> are derived from it, so they keep its pixel clock and every transition
> is a fastset. Allow both subtests on a single mode panel with a VRR
> range, or when all modes share one pixel clock. Allow only top-down when
> the pixel clocks differ. Skip on non-eDP panels, when there is no usable
> VRR range and when the start mode is not the highest one.
>
> Also skip virtual modes whose vtotal exceeds the 8192 hardware limit.
>
> v2: Fix build failure by adding documentation for the new subtest.
> v3: Remove unnecessary '!!' operator when assigning to bool.
> v4: Add full-range (top-down/bottom-up) subtests.
> v5: Fix build failure for the new subtest.
> v6: Revert commit 862eb176244f.
> v7: Don't run the full range test on eDP without multiple refresh rates.
> v8: Add is_pixel_clock_identical() helper.
> v9: Add ALLOW_MODESET flag to the initial commit request.
> v10: Rebase on top of latest upstream master (commit 05c13a14f7f8).
> v11: Differentiate top-down/bottom-up descriptions, use igt_skip().
> v12: Replace the helper with virtual_rr_supported(): always start from
>       the highest mode, allow both sweeps for a single mode panel or
>       identical clocks and only top-down for different clocks. Widen
>       vtotal to 32 bit, fix format specifiers and make the subtest
>       descriptions distinct.
> v13: Skip when the VRR range is empty or has a single point.
>       Sweep in 10 Hz steps and always test both ends of the range.
>
> Cc: Naladala Ramanaidu<ramanaidu.naladala@intel.com>
> Signed-off-by: Lee Shawn C<shawn.c.lee@intel.com>
> ---
>   tests/kms_vrr.c | 165 ++++++++++++++++++++++++++++++++++++++++--------
>   1 file changed, 140 insertions(+), 25 deletions(-)
>
> diff --git a/tests/kms_vrr.c b/tests/kms_vrr.c
> index 0102afe203dc..5c8b95d1fb2f 100644
> --- a/tests/kms_vrr.c
> +++ b/tests/kms_vrr.c
> @@ -64,9 +64,13 @@
>    * Description: Test to switch RR seamlessly without modeset.
>    * Mega feature: General Display Features
>    *
> - * SUBTEST: seamless-rr-switch-virtual
> - * Description: Test to create a Virtual Mode in VRR range and switch to it
> - * 		without a full modeset.
> + * SUBTEST: seamless-rr-switch-virtual-top-down
> + * Description: Vrr seamless refresh rate switch for virtual modes, traversing
> + *              the full range from the highest to the lowest refresh rate.
> + *
> + * SUBTEST: seamless-rr-switch-virtual-bottom-up
> + * Description: Vrr seamless refresh rate switch for virtual modes, traversing
> + *              the full range from the lowest to the highest refresh rate.
>    *
>    * SUBTEST: lobf
>    * Description: Test to validate link-off between active frames in non-psr
> @@ -108,6 +112,9 @@
>   
>   #define LOBF_IDLE_DURATION_NS (1000000000ull)
>   
> +/* Refresh rate step (Hz) of the virtual RR sweeps. */
> +#define VIRTUAL_RR_STEP_HZ 10
> +
>   enum {
>   	TEST_BASIC = 1 << 0,
>   	TEST_DPMS = 1 << 1,
> @@ -115,9 +122,10 @@ enum {
>   	TEST_FLIPLINE = 1 << 3,
>   	TEST_SEAMLESS_VRR = 1 << 4,
>   	TEST_SEAMLESS_DRRS = 1 << 5,
> -	TEST_SEAMLESS_VIRTUAL_RR = 1 << 6,
> -	TEST_FASTSET = 1 << 7,
> -	TEST_MAXMIN = 1 << 8,
> +	TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN = 1 << 6,
> +	TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP = 1 << 7,
> +	TEST_FASTSET = 1 << 8,
> +	TEST_MAXMIN = 1 << 9,
>   	TEST_LINK_OFF = 1 << 10,
>   	TEST_NEGATIVE = 1 << 11,
>   	TEST_FORCE_RR = 1 << 12,
> @@ -296,13 +304,82 @@ low_rr_mode_with_same_res(igt_output_t *output, unsigned int vrr_min)
>   	return mode;
>   }
>   
> -static void
> -virtual_rr_vrr_range_mode(drmModeModeInfo *mode, float virtual_refresh_rate)
> +static bool
> +virtual_rr_vrr_range_mode(data_t *data, drmModeModeInfo *mode, float virtual_refresh_rate)
>   {
>   	uint64_t clock_hz = mode->clock * 1000;
> +	uint32_t virtual_vtotal;
> +
> +	virtual_vtotal = clock_hz / (mode->htotal * virtual_refresh_rate);
> +	if (is_intel_device(data->drm_fd) && virtual_vtotal > 8192) {
> +		igt_info("VTotal (%u) exceeds 8192 at %.2f Hz, skipping\n",
> +			 virtual_vtotal, virtual_refresh_rate);
> +		return false;
> +	}
>   
> -	mode->vtotal = clock_hz / (mode->htotal * virtual_refresh_rate);
> +	mode->vsync_start = virtual_vtotal - (mode->vtotal - mode->vsync_start);
> +	mode->vsync_end   = virtual_vtotal - (mode->vtotal - mode->vsync_end);
> +	mode->vtotal = virtual_vtotal;
>   	mode->vrefresh = virtual_refresh_rate;
> +	return true;
> +}
> +
> +/*
> + * Virtual RR modes are derived from the HIGH_RR mode, so they all keep its
> + * pixel clock and every transition stays a fastset. That is only meaningful
> + * on an eDP panel when the mode we start from is the highest one. A panel
> + * with a single mode (a VRR range only) is supported too.
> + *
> + * @same_clock is cleared when another refresh rate uses a different pixel
> + * clock than the start mode.
> + */
> +static bool
> +virtual_rr_supported(data_t *data, igt_output_t *output, bool *same_clock)
> +{
> +	drmModeConnector *connector = output->config.connector;
> +	drmModeModeInfo *high = &data->switch_modes[HIGH_RR_MODE];
> +
> +	*same_clock = true;
> +
> +	if (connector->connector_type != DRM_MODE_CONNECTOR_eDP) {
> +		igt_debug("Connector %s is not eDP\n", output->name);
> +		return false;
> +	}
> +
> +	/* No usable VRR range: nothing to sweep, and 0 Hz would divide by zero. */
> +	if (!data->range.min || data->range.max <= data->range.min) {
> +		igt_debug("%s: no usable VRR range (%u-%u Hz)\n",
> +			  output->name, data->range.min, data->range.max);
> +		return false;
> +	}
> +
> +	for (int i = 0; i < connector->count_modes; i++) {
> +		drmModeModeInfo *mode = &connector->modes[i];
> +
> +		if (mode->hdisplay != high->hdisplay ||
> +		    mode->vdisplay != high->vdisplay)
> +			continue;
> +
> +		/* Starting from a lower mode is not allowed. */
> +		if (mode->vrefresh > high->vrefresh &&
> +		    mode->vrefresh <= data->range.max) {
> +			igt_debug("%s: mode %ux%u@%u is higher than the start mode\n",
> +				  output->name, mode->hdisplay, mode->vdisplay,
> +				  mode->vrefresh);
> +			return false;
> +		}
> +
> +		if (mode->vrefresh != high->vrefresh) {
> +			igt_debug("Multiple RR panel: %u kHz/%u Hz vs %u kHz/%u Hz (%s clock)\n",
> +				  high->clock, high->vrefresh,
> +				  mode->clock, mode->vrefresh,
> +				  mode->clock == high->clock ? "same" : "different");
> +			if (mode->clock != high->clock)
> +				*same_clock = false;
> +		}
> +	}
> +
> +	return true;
>   }
>   
>   /* Read min and max vrr range from the connector debugfs. */
> @@ -991,11 +1068,24 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc_t *crtc,
>   			       igt_output_t *output, uint32_t flags)
>   {
>   	uint32_t result;
> -	unsigned int vrefresh;
> +	int vrefresh;
>   	uint64_t rate[] = {0};
> -	uint32_t step_size;
> +	int start, end, step;
> +	bool same_clock, done = false;
>   	drmModeModeInfo virtual_mode;
>   
> +	igt_skip_on_f(!virtual_rr_supported(data, output, &same_clock),
> +		      "%s: Needs an eDP panel with a VRR range, starting from its highest mode.\n",
> +		      igt_output_name(output));
> +
> +	/*
> +	 * Single mode or identical clocks: both sweeps are allowed.
> +	 * Different clocks: only the top-down sweep (high to low) is allowed.
> +	 */
> +	igt_skip_on_f(!same_clock && (flags & TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP),
> +		      "%s: Panel modes use different pixel clocks, only top-down is allowed.\n",
> +		      igt_output_name(output));
> +
>   	igt_info("Use HIGH_RR Mode as default\n");
>   	kmstest_dump_mode(&data->switch_modes[HIGH_RR_MODE]);
>   
> @@ -1007,35 +1097,52 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc_t *crtc,
>   	 * switch to highest refresh rate mode.
>   	 */
>   	igt_output_override_mode(output, &data->switch_modes[HIGH_RR_MODE]);
> -	igt_assert(igt_display_try_commit_atomic(&data->display, DRM_MODE_PAGE_FLIP_EVENT, NULL) == 0);
> +	igt_assert(igt_display_try_commit_atomic(&data->display,
> +						 DRM_MODE_PAGE_FLIP_EVENT |
> +						 DRM_MODE_ATOMIC_ALLOW_MODESET,
> +						 NULL) == 0);
>   
>   	result = flip_and_measure(data, output, rate, 1, TEST_DURATION_NS);
>   	igt_assert_f(result > 75,
>   		     "Refresh rate (%u Hz) %"PRIu64"ns: Target threshold not reached, result was %u%%\n",
>   		     data->switch_modes[HIGH_RR_MODE].vrefresh, rate[0], result);
>   
> -	/*
> -	 * Calculate step size by considering the no. of steps required to
> -	 * reach Vmin to Vmax as 5.
> -	 */
> -	step_size = (data->range.max - data->range.min) / 5;
> -
>   	/* Switch to Virtual RR */
>   	virtual_mode = *igt_output_get_mode(output);
>   
> -	for (vrefresh = data->range.min + step_size; vrefresh < data->range.max; vrefresh += step_size) {
> -		virtual_rr_vrr_range_mode(&virtual_mode, vrefresh);
> +	if (flags & TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN) {
> +		start = data->range.max;
> +		end = data->range.min;
> +		step = -VIRTUAL_RR_STEP_HZ;
> +	} else {
> +		start = data->range.min;
> +		end = data->range.max;
> +		step = VIRTUAL_RR_STEP_HZ;
> +	}
> +
> +	for (vrefresh = start; !done; vrefresh += step) {
> +		/* Clamp the last step, so the end of the range is always tested. */
> +		if ((step > 0 && vrefresh >= end) ||
> +		    (step < 0 && vrefresh <= end)) {
> +			vrefresh = end;
> +			done = true;
> +		}
>   
> -		igt_info("Requesting Virtual Mode with Refresh Rate (%u Hz): \n", vrefresh);
> +		if (!virtual_rr_vrr_range_mode(data, &virtual_mode, vrefresh))
> +			continue;
> +
> +		igt_info("Requesting Virtual Mode with Refresh Rate (%d Hz): \n", vrefresh);
>   		kmstest_dump_mode(&virtual_mode);
>   
>   		igt_output_override_mode(output, &virtual_mode);
> +
> +		igt_assert(igt_display_try_commit_atomic(&data->display, DRM_MODE_ATOMIC_TEST_ONLY, NULL) == 0);
>   		igt_assert(igt_display_try_commit_atomic(&data->display, 0, NULL) == 0);
>   
>   		rate[0] = igt_kms_frame_time_from_vrefresh(vrefresh);
>   		result = flip_and_measure(data, output, rate, 1, TEST_DURATION_NS);
>   		igt_assert_f(result > 75,
> -			     "Refresh rate (%u Hz) %"PRIu64"ns: Target threshold not reached, result was %u%%\n",
> +			     "Refresh rate (%d Hz) %"PRIu64"ns: Target threshold not reached, result was %u%%\n",
>   			     vrefresh, rate[0], result);
>   	}
>   }
> @@ -1390,9 +1497,17 @@ int igt_main_args("drs:", long_opts, help_str, opt_handler, &data)
>   		igt_subtest_with_dynamic("flip-basic-fastset")
>   			run_vrr_test(&data, test_basic, TEST_FASTSET);
>   
> -		igt_describe("Test to switch to any custom virtual mode in VRR range without modeset.");
> -		igt_subtest_with_dynamic("seamless-rr-switch-virtual")
> -			run_vrr_test(&data, test_seamless_virtual_rr_basic, TEST_SEAMLESS_VIRTUAL_RR);
> +		igt_describe("Switch to every virtual mode in the VRR range, from the highest to the lowest "
> +			     "refresh rate, without modeset.");
> +		igt_subtest_with_dynamic("seamless-rr-switch-virtual-top-down")
> +			run_vrr_test(&data, test_seamless_virtual_rr_basic,
> +				     TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN);
> +
> +		igt_describe("Switch to every virtual mode in the VRR range, from the lowest to the highest "
> +			     "refresh rate, without modeset.");
> +		igt_subtest_with_dynamic("seamless-rr-switch-virtual-bottom-up")
> +			run_vrr_test(&data, test_seamless_virtual_rr_basic,
> +				     TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP);
>   
>   		igt_describe("Test to validate the link-off between active frames in "
>   			     "non-PSR operation.");

LGTM,

Reviewed-by: Naladala Ramanaidu <ramanaidu.naladala@intel.com>

--------------mt0hp5GArr7d0T0kw145I5oG
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p>Hi Lee Shawn,</p>
    <div class="moz-cite-prefix">On 12/9/2026 11:18 AM, Lee Shawn C
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261209054821.1548023-3-shawn.c.lee@intel.com">
      <pre wrap="" class="moz-quote-pre">Split seamless-rr-switch-virtual into two subtests that sweep the whole
VRR range in 10 Hz steps:
  - seamless-rr-switch-virtual-top-down: highest -&gt; lowest refresh rate
  - seamless-rr-switch-virtual-bottom-up: lowest -&gt; highest refresh rate

The test always starts from the highest refresh rate mode. Virtual modes
are derived from it, so they keep its pixel clock and every transition
is a fastset. Allow both subtests on a single mode panel with a VRR
range, or when all modes share one pixel clock. Allow only top-down when
the pixel clocks differ. Skip on non-eDP panels, when there is no usable
VRR range and when the start mode is not the highest one.

Also skip virtual modes whose vtotal exceeds the 8192 hardware limit.

v2: Fix build failure by adding documentation for the new subtest.
v3: Remove unnecessary '!!' operator when assigning to bool.
v4: Add full-range (top-down/bottom-up) subtests.
v5: Fix build failure for the new subtest.
v6: Revert commit 862eb176244f.
v7: Don't run the full range test on eDP without multiple refresh rates.
v8: Add is_pixel_clock_identical() helper.
v9: Add ALLOW_MODESET flag to the initial commit request.
v10: Rebase on top of latest upstream master (commit 05c13a14f7f8).
v11: Differentiate top-down/bottom-up descriptions, use igt_skip().
v12: Replace the helper with virtual_rr_supported(): always start from
     the highest mode, allow both sweeps for a single mode panel or
     identical clocks and only top-down for different clocks. Widen
     vtotal to 32 bit, fix format specifiers and make the subtest
     descriptions distinct.
v13: Skip when the VRR range is empty or has a single point.
     Sweep in 10 Hz steps and always test both ends of the range.

Cc: Naladala Ramanaidu <a class="moz-txt-link-rfc2396E" href="mailto:ramanaidu.naladala@intel.com">&lt;ramanaidu.naladala@intel.com&gt;</a>
Signed-off-by: Lee Shawn C <a class="moz-txt-link-rfc2396E" href="mailto:shawn.c.lee@intel.com">&lt;shawn.c.lee@intel.com&gt;</a>
---
 tests/kms_vrr.c | 165 ++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 140 insertions(+), 25 deletions(-)

diff --git a/tests/kms_vrr.c b/tests/kms_vrr.c
index 0102afe203dc..5c8b95d1fb2f 100644
--- a/tests/kms_vrr.c
+++ b/tests/kms_vrr.c
@@ -64,9 +64,13 @@
  * Description: Test to switch RR seamlessly without modeset.
  * Mega feature: General Display Features
  *
- * SUBTEST: seamless-rr-switch-virtual
- * Description: Test to create a Virtual Mode in VRR range and switch to it
- * 		without a full modeset.
+ * SUBTEST: seamless-rr-switch-virtual-top-down
+ * Description: Vrr seamless refresh rate switch for virtual modes, traversing
+ *              the full range from the highest to the lowest refresh rate.
+ *
+ * SUBTEST: seamless-rr-switch-virtual-bottom-up
+ * Description: Vrr seamless refresh rate switch for virtual modes, traversing
+ *              the full range from the lowest to the highest refresh rate.
  *
  * SUBTEST: lobf
  * Description: Test to validate link-off between active frames in non-psr
@@ -108,6 +112,9 @@
 
 #define LOBF_IDLE_DURATION_NS (1000000000ull)
 
+/* Refresh rate step (Hz) of the virtual RR sweeps. */
+#define VIRTUAL_RR_STEP_HZ 10
+
 enum {
 	TEST_BASIC = 1 &lt;&lt; 0,
 	TEST_DPMS = 1 &lt;&lt; 1,
@@ -115,9 +122,10 @@ enum {
 	TEST_FLIPLINE = 1 &lt;&lt; 3,
 	TEST_SEAMLESS_VRR = 1 &lt;&lt; 4,
 	TEST_SEAMLESS_DRRS = 1 &lt;&lt; 5,
-	TEST_SEAMLESS_VIRTUAL_RR = 1 &lt;&lt; 6,
-	TEST_FASTSET = 1 &lt;&lt; 7,
-	TEST_MAXMIN = 1 &lt;&lt; 8,
+	TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN = 1 &lt;&lt; 6,
+	TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP = 1 &lt;&lt; 7,
+	TEST_FASTSET = 1 &lt;&lt; 8,
+	TEST_MAXMIN = 1 &lt;&lt; 9,
 	TEST_LINK_OFF = 1 &lt;&lt; 10,
 	TEST_NEGATIVE = 1 &lt;&lt; 11,
 	TEST_FORCE_RR = 1 &lt;&lt; 12,
@@ -296,13 +304,82 @@ low_rr_mode_with_same_res(igt_output_t *output, unsigned int vrr_min)
 	return mode;
 }
 
-static void
-virtual_rr_vrr_range_mode(drmModeModeInfo *mode, float virtual_refresh_rate)
+static bool
+virtual_rr_vrr_range_mode(data_t *data, drmModeModeInfo *mode, float virtual_refresh_rate)
 {
 	uint64_t clock_hz = mode-&gt;clock * 1000;
+	uint32_t virtual_vtotal;
+
+	virtual_vtotal = clock_hz / (mode-&gt;htotal * virtual_refresh_rate);
+	if (is_intel_device(data-&gt;drm_fd) &amp;&amp; virtual_vtotal &gt; 8192) {
+		igt_info(&quot;VTotal (%u) exceeds 8192 at %.2f Hz, skipping\n&quot;,
+			 virtual_vtotal, virtual_refresh_rate);
+		return false;
+	}
 
-	mode-&gt;vtotal = clock_hz / (mode-&gt;htotal * virtual_refresh_rate);
+	mode-&gt;vsync_start = virtual_vtotal - (mode-&gt;vtotal - mode-&gt;vsync_start);
+	mode-&gt;vsync_end   = virtual_vtotal - (mode-&gt;vtotal - mode-&gt;vsync_end);
+	mode-&gt;vtotal = virtual_vtotal;
 	mode-&gt;vrefresh = virtual_refresh_rate;
+	return true;
+}
+
+/*
+ * Virtual RR modes are derived from the HIGH_RR mode, so they all keep its
+ * pixel clock and every transition stays a fastset. That is only meaningful
+ * on an eDP panel when the mode we start from is the highest one. A panel
+ * with a single mode (a VRR range only) is supported too.
+ *
+ * @same_clock is cleared when another refresh rate uses a different pixel
+ * clock than the start mode.
+ */
+static bool
+virtual_rr_supported(data_t *data, igt_output_t *output, bool *same_clock)
+{
+	drmModeConnector *connector = output-&gt;config.connector;
+	drmModeModeInfo *high = &amp;data-&gt;switch_modes[HIGH_RR_MODE];
+
+	*same_clock = true;
+
+	if (connector-&gt;connector_type != DRM_MODE_CONNECTOR_eDP) {
+		igt_debug(&quot;Connector %s is not eDP\n&quot;, output-&gt;name);
+		return false;
+	}
+
+	/* No usable VRR range: nothing to sweep, and 0 Hz would divide by zero. */
+	if (!data-&gt;range.min || data-&gt;range.max &lt;= data-&gt;range.min) {
+		igt_debug(&quot;%s: no usable VRR range (%u-%u Hz)\n&quot;,
+			  output-&gt;name, data-&gt;range.min, data-&gt;range.max);
+		return false;
+	}
+
+	for (int i = 0; i &lt; connector-&gt;count_modes; i++) {
+		drmModeModeInfo *mode = &amp;connector-&gt;modes[i];
+
+		if (mode-&gt;hdisplay != high-&gt;hdisplay ||
+		    mode-&gt;vdisplay != high-&gt;vdisplay)
+			continue;
+
+		/* Starting from a lower mode is not allowed. */
+		if (mode-&gt;vrefresh &gt; high-&gt;vrefresh &amp;&amp;
+		    mode-&gt;vrefresh &lt;= data-&gt;range.max) {
+			igt_debug(&quot;%s: mode %ux%u@%u is higher than the start mode\n&quot;,
+				  output-&gt;name, mode-&gt;hdisplay, mode-&gt;vdisplay,
+				  mode-&gt;vrefresh);
+			return false;
+		}
+
+		if (mode-&gt;vrefresh != high-&gt;vrefresh) {
+			igt_debug(&quot;Multiple RR panel: %u kHz/%u Hz vs %u kHz/%u Hz (%s clock)\n&quot;,
+				  high-&gt;clock, high-&gt;vrefresh,
+				  mode-&gt;clock, mode-&gt;vrefresh,
+				  mode-&gt;clock == high-&gt;clock ? &quot;same&quot; : &quot;different&quot;);
+			if (mode-&gt;clock != high-&gt;clock)
+				*same_clock = false;
+		}
+	}
+
+	return true;
 }
 
 /* Read min and max vrr range from the connector debugfs. */
@@ -991,11 +1068,24 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc_t *crtc,
 			       igt_output_t *output, uint32_t flags)
 {
 	uint32_t result;
-	unsigned int vrefresh;
+	int vrefresh;
 	uint64_t rate[] = {0};
-	uint32_t step_size;
+	int start, end, step;
+	bool same_clock, done = false;
 	drmModeModeInfo virtual_mode;
 
+	igt_skip_on_f(!virtual_rr_supported(data, output, &amp;same_clock),
+		      &quot;%s: Needs an eDP panel with a VRR range, starting from its highest mode.\n&quot;,
+		      igt_output_name(output));
+
+	/*
+	 * Single mode or identical clocks: both sweeps are allowed.
+	 * Different clocks: only the top-down sweep (high to low) is allowed.
+	 */
+	igt_skip_on_f(!same_clock &amp;&amp; (flags &amp; TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP),
+		      &quot;%s: Panel modes use different pixel clocks, only top-down is allowed.\n&quot;,
+		      igt_output_name(output));
+
 	igt_info(&quot;Use HIGH_RR Mode as default\n&quot;);
 	kmstest_dump_mode(&amp;data-&gt;switch_modes[HIGH_RR_MODE]);
 
@@ -1007,35 +1097,52 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc_t *crtc,
 	 * switch to highest refresh rate mode.
 	 */
 	igt_output_override_mode(output, &amp;data-&gt;switch_modes[HIGH_RR_MODE]);
-	igt_assert(igt_display_try_commit_atomic(&amp;data-&gt;display, DRM_MODE_PAGE_FLIP_EVENT, NULL) == 0);
+	igt_assert(igt_display_try_commit_atomic(&amp;data-&gt;display,
+						 DRM_MODE_PAGE_FLIP_EVENT |
+						 DRM_MODE_ATOMIC_ALLOW_MODESET,
+						 NULL) == 0);
 
 	result = flip_and_measure(data, output, rate, 1, TEST_DURATION_NS);
 	igt_assert_f(result &gt; 75,
 		     &quot;Refresh rate (%u Hz) %&quot;PRIu64&quot;ns: Target threshold not reached, result was %u%%\n&quot;,
 		     data-&gt;switch_modes[HIGH_RR_MODE].vrefresh, rate[0], result);
 
-	/*
-	 * Calculate step size by considering the no. of steps required to
-	 * reach Vmin to Vmax as 5.
-	 */
-	step_size = (data-&gt;range.max - data-&gt;range.min) / 5;
-
 	/* Switch to Virtual RR */
 	virtual_mode = *igt_output_get_mode(output);
 
-	for (vrefresh = data-&gt;range.min + step_size; vrefresh &lt; data-&gt;range.max; vrefresh += step_size) {
-		virtual_rr_vrr_range_mode(&amp;virtual_mode, vrefresh);
+	if (flags &amp; TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN) {
+		start = data-&gt;range.max;
+		end = data-&gt;range.min;
+		step = -VIRTUAL_RR_STEP_HZ;
+	} else {
+		start = data-&gt;range.min;
+		end = data-&gt;range.max;
+		step = VIRTUAL_RR_STEP_HZ;
+	}
+
+	for (vrefresh = start; !done; vrefresh += step) {
+		/* Clamp the last step, so the end of the range is always tested. */
+		if ((step &gt; 0 &amp;&amp; vrefresh &gt;= end) ||
+		    (step &lt; 0 &amp;&amp; vrefresh &lt;= end)) {
+			vrefresh = end;
+			done = true;
+		}
 
-		igt_info(&quot;Requesting Virtual Mode with Refresh Rate (%u Hz): \n&quot;, vrefresh);
+		if (!virtual_rr_vrr_range_mode(data, &amp;virtual_mode, vrefresh))
+			continue;
+
+		igt_info(&quot;Requesting Virtual Mode with Refresh Rate (%d Hz): \n&quot;, vrefresh);
 		kmstest_dump_mode(&amp;virtual_mode);
 
 		igt_output_override_mode(output, &amp;virtual_mode);
+
+		igt_assert(igt_display_try_commit_atomic(&amp;data-&gt;display, DRM_MODE_ATOMIC_TEST_ONLY, NULL) == 0);
 		igt_assert(igt_display_try_commit_atomic(&amp;data-&gt;display, 0, NULL) == 0);
 
 		rate[0] = igt_kms_frame_time_from_vrefresh(vrefresh);
 		result = flip_and_measure(data, output, rate, 1, TEST_DURATION_NS);
 		igt_assert_f(result &gt; 75,
-			     &quot;Refresh rate (%u Hz) %&quot;PRIu64&quot;ns: Target threshold not reached, result was %u%%\n&quot;,
+			     &quot;Refresh rate (%d Hz) %&quot;PRIu64&quot;ns: Target threshold not reached, result was %u%%\n&quot;,
 			     vrefresh, rate[0], result);
 	}
 }
@@ -1390,9 +1497,17 @@ int igt_main_args(&quot;drs:&quot;, long_opts, help_str, opt_handler, &amp;data)
 		igt_subtest_with_dynamic(&quot;flip-basic-fastset&quot;)
 			run_vrr_test(&amp;data, test_basic, TEST_FASTSET);
 
-		igt_describe(&quot;Test to switch to any custom virtual mode in VRR range without modeset.&quot;);
-		igt_subtest_with_dynamic(&quot;seamless-rr-switch-virtual&quot;)
-			run_vrr_test(&amp;data, test_seamless_virtual_rr_basic, TEST_SEAMLESS_VIRTUAL_RR);
+		igt_describe(&quot;Switch to every virtual mode in the VRR range, from the highest to the lowest &quot;
+			     &quot;refresh rate, without modeset.&quot;);
+		igt_subtest_with_dynamic(&quot;seamless-rr-switch-virtual-top-down&quot;)
+			run_vrr_test(&amp;data, test_seamless_virtual_rr_basic,
+				     TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN);
+
+		igt_describe(&quot;Switch to every virtual mode in the VRR range, from the lowest to the highest &quot;
+			     &quot;refresh rate, without modeset.&quot;);
+		igt_subtest_with_dynamic(&quot;seamless-rr-switch-virtual-bottom-up&quot;)
+			run_vrr_test(&amp;data, test_seamless_virtual_rr_basic,
+				     TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP);
 
 		igt_describe(&quot;Test to validate the link-off between active frames in &quot;
 			     &quot;non-PSR operation.&quot;);</pre>
    </blockquote>
    <p>LGTM,</p>
    <p><span class="reviewed-by" style="box-sizing: border-box;">Reviewed-by:
        Naladala Ramanaidu <a class="moz-txt-link-rfc2396E" href="mailto:ramanaidu.naladala@intel.com">&lt;ramanaidu.naladala@intel.com&gt;</a></span></p>
    <blockquote type="cite" cite="mid:20261209054821.1548023-3-shawn.c.lee@intel.com">
      <pre wrap="" class="moz-quote-pre">
</pre>
    </blockquote>
  </body>
</html>

--------------mt0hp5GArr7d0T0kw145I5oG--
