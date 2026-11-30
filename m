Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB514606A335
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 13:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ce/uc3Sa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92E6110E368;
	Mon, 30 Nov 2026 13:17:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12DB810E541
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 13:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796044556; x=1827580556;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=qfNa2tV0WOXZsrCGsum/TMgHCeHJe6Pqt/w7PQEwc3Q=;
 b=ce/uc3SalVmc1YRxQbBGVct3Zz9TQ510xLTdvp7kbdXAk0V6DdpSclgB
 q7AF57yOo9TBipmrmb007P0jglJq21WVANBV5K8/u0D8KZbTLRKTD2mwz
 aF2ffTH3MtbuINTlWP3G8Sl9ywqN++6nVoyUxiRr6BhZbHzBId3TEmBxP
 gKi/rZzUhtq2CQHjGL+PfA7GM3uRjxjx0v7RWEYwqhussWqTzUHVO02Lr
 VXat+JzRMYDlfqmkfeWLDp2nVqtil7CIZBmxH5U1RLhkSKkm+OgdYKVoz
 aiV7wwqGsVBhdvdRcIXD5qhgO5gh3R4ghaAdH4lJStHTa0byfJO04Mf1o w==;
X-CSE-ConnectionGUID: 21/XsJgMR665wUslFJ9xvQ==
X-CSE-MsgGUID: TFF5rwuLTBCahilmPl9xOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4836560"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4836560"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:15:55 -0800
X-CSE-ConnectionGUID: vw0P96WlTmymTh97kjo3Jg==
X-CSE-MsgGUID: LcxZnAxlS2C/RAtFR8Q+5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13341577"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:15:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:15:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 05:15:55 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.62)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:15:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vXo3m+G1Wad0a+OlLo7O1r0EjSau6nl0L8LmVOFG2TXPwsPBFqN5Q1x40/6FhAKgaKhWNDSaXYBL58TRHIGBSibGLwm/A1no+OT+iQMTSe4j8wdI+vFKaYuoCfUeuhP9rpaAeh/sWQ23CCs48/m8hW8SYEvElYSOLB8VWeFmy0CqNaxLBoVP0R8qpJY8/LYpy8mFUuHQZtFJ+Zl2ynr/GUiCeeVijX0NzbahfMRxeRLCFrK+mfxRiJO1nPX7G56aTQZc/3317D9cXp+lDwcrpeiNSvmF8rXD6uKjkpmmfFysLvZppRZNMvl3pr2dCbywfiT81rmvZNUBpPM4Fmi72Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qfNa2tV0WOXZsrCGsum/TMgHCeHJe6Pqt/w7PQEwc3Q=;
 b=aG294xLFE5VI0vBNu/YHHMaZRxWsTpqGb61o5O3RU0fs2pQxDOLd7fF2Vbrnphom8o8cyzAZ1F1+5uuMkdIFwdQ6bcOGBPziKJGDkidKqbl9xV1LXTycqA2EOlZW8USiBx+eagbreAHivrYBisz6/pPHbuhjkwfQsU4vOF5zdYdSIQDGc2lMzQ3gqjQ2EtZjxcZa7dLx66VxjnLKZjI336WZWwcRSKHgLN9VLnlZ5TNRPJpqBGqHjzBgFnFl6eVr2nGtmj646fgxfla5BL3szSdeP6GuKLXobYe194YkLagfCIFL4CQfKBcmDf3QFFF8xlf64LhtG4ws5sQ6AFpWdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7651.namprd11.prod.outlook.com (2603:10b6:8:149::8) by
 SA2PR11MB4889.namprd11.prod.outlook.com (2603:10b6:806:110::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 13:15:53 +0000
Received: from DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f]) by DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 13:15:53 +0000
Message-ID: <1fa90a93-e411-4493-844b-b1b04296c05c@intel.com>
Date: Mon, 30 Nov 2026 18:45:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t] drm-uapi/drm: sync with kernel a1b6cf8e5e7e
To: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: David Francis <David.Francis@amd.com>
References: <20261127120012.79600-1-kamil.konieczny@linux.intel.com>
Content-Language: en-US
From: "Koppuravuri, Ravi Kishore" <ravi.kishore.koppuravuri@intel.com>
In-Reply-To: <20261127120012.79600-1-kamil.konieczny@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0237.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f4::13) To DS0PR11MB7651.namprd11.prod.outlook.com
 (2603:10b6:8:149::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7651:EE_|SA2PR11MB4889:EE_
X-MS-Office365-Filtering-Correlation-Id: 84e8f970-40e9-4421-a189-08df4ee40f6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261022115727099003|261022113327099003|261021123027099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 9OeGSRZ4TDRdVPMrbuuXDPk74/KV+42VjQIKMnxtx1AkyNQsGus8n0DW0PZ333UrRrP9y/1pMtcBo7VrJGe7Xc2FgoLhnRtJfI0qu7+KPYYmYnB0L/MpDUHdE81Acj6mCch7k00GtSK9TFmkHqhE9PMCPadObDIq4MjU0sM/OFbLn61RMvZrrx7FlAkeNmiF4sXoRC9+LGvtoh0ahm5q2gfXBjHlKPhvuFkBdMz8tChp0u8rZyEvPWj6oEldsocGRR5T63jsv4WxmepCjeSNSIBJnfqQx2KLVjUMtvJ/NbKDJZHBPZ53fax3xRgUddlXwJAFC2z+usyqX68RkTcF8x3Ir29sdwUBWShNZujpBBI7ySLHxD4jb2xQPRL3/lpxYDePPAtSNGnd9OPFG57w+plD6g8/3WTOJTUkxYs7rrz98x0y3ky465ofKdUzI0gwO0WzT4YcxZehby6hXVM/kobkcLWBRsyzmc6WsqnXf39eVBC7lYG8t63iCrF05G5eLUIcgoO6RkEonAdMmvrZvhW8Qb5GmG5fFbmXi9DSUD9hXcIgoAiEn1EJNnVkuSN8bL1SECj/aBcYkYRceageU9/4hdnFbf4ZwBMv+9fJ0I4kb5QRdpyNB82HfIcRpPrINPPc8x0DAUa8tHVqnyJCyo1KXeRV9jTW5K8c1FVOVbU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7651.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261022115727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TDBIcFRTU2hmMGtzU0dpWW5tcUZBek0zNitGSW5ldEhUQWpBRXU0Tnk3R0ZQ?=
 =?utf-8?B?NnVTcEVlaHc5cnFsczRPcTQwZ2FtcmFicVdYVWVycmdaWXBWSW84ZXB0dEdL?=
 =?utf-8?B?NXAzcCtzTWhkdUx1N3ZtbUhPVGZjbGZTMDY4SExVMmQ1bXFVdEovZE1DNFdq?=
 =?utf-8?B?NzhNYTVRYWRJYWo5eGNUd2E4akZnckozMTVLektXZW81QWxnTllFd3NsaGZ4?=
 =?utf-8?B?QWFpR05Cak1OTVRnVnBKNXlIVmJwSkpNTDdtRkhDUTRuUWtzdmYwL3k4K25h?=
 =?utf-8?B?UWpiemhaVEd1ejRWNUF6c1RXc012RlZCbHdueFZHazZkSUtmalZiM0NUaDVV?=
 =?utf-8?B?N09oZzdtdjZ6Q2lpL29FeGJXSnRxVGJmbHhwOGhDdkZzU3VNZ3JXZDdaY1lJ?=
 =?utf-8?B?QmVIaGdmRjJjejFuMjQ4QTNYY2dEOEFxTTU5M3hHakJwcS9SdllBTWF4c0h4?=
 =?utf-8?B?WGtMdUJqMk9FdjFLUlhlN2lYNWltQ0djM0M5S2hFK1U3ZmpsblBTTkVuUGZ1?=
 =?utf-8?B?YzY4dGUrWkFybkVpYk9uczJ1Q2VGUnA1UHRPWnljMDVzaWZVbmFseTZXNzk0?=
 =?utf-8?B?UHA4eFdNSGZQeUYrcHNrZ1kveVNKeGhSdUo4RERPM0EyWE9RN2JUMkhHQ1dT?=
 =?utf-8?B?MEc5RVk2emowUlg1QVVlZ05iQk1pRENHUFpzOENyb2x6c0dwNEFUUDRseFZn?=
 =?utf-8?B?cDhBbGhFbzR6NFQ5dStHazVRY1JVeXJoVHBQNEJYUnpsTHVIanBZMXVta016?=
 =?utf-8?B?cHhPVjdqZEJOaGgxcWVCUlpFdDlwemxGRGdlVDdFRGtLL2kyZ0hKSUhScXc5?=
 =?utf-8?B?QWZhY3VyelBEVGxmZUQ4RFJzODNDWDFvOEpPYWFKbDFMcjRLZmQ0L1lyZC9H?=
 =?utf-8?B?OFBwbnZDMGxmQUdkUGpsdjdaNThNT0p4TFc5NDlpZVhhWEUxdnZ6Z2FlaFVl?=
 =?utf-8?B?VVpZZk5FeHljV2UwRjhtZXN4d0cxVXR3bUsxbXhNT0RJSXBNcGpIcndrV1RJ?=
 =?utf-8?B?Y1dKU3NJR0M4WmRCdEFYQ1JEWHQwaEZ2VE9EZzB2eUwzTFJaNDhsT0NGRUFN?=
 =?utf-8?B?ckVHalRJVnJzbkUrRFFJeW1HeUY1Q0sxVHV4Z2wwNExrUjBod1NGWXdzQUtR?=
 =?utf-8?B?WjE1eXU0dElNc2xUMFFXbC81TkxwY3dQZTBMMThaRE9QQnFFTFg2QWxuL21D?=
 =?utf-8?B?dERySzBhdnZTS1B0UCttZ0luSk5KSjhBR2J6WFBpaEFxeUdiTm81Qlh4ejV0?=
 =?utf-8?B?cjd4RnNmckxFbkFoZkp5ODJINEZHc05LREhMby9OUXV6K05oZ1kxQXp6L3V6?=
 =?utf-8?B?M0loM1p0aWtCZ1RNY2d6Z2JEaEtMQWM3MkFnQUZ6d0pRWituWm9nYmpPbGIv?=
 =?utf-8?B?OVZlRzBNNkc0RGtIc08zZmxDMC82alZwNzIyWmpKanp6YmpHWUpGcEljNHdY?=
 =?utf-8?B?bm85dWJLMUVXQk1sRHVNaTNHb092ZlI2ZHhkYkx6Rnl5eHpxSkszWkE5SjBz?=
 =?utf-8?B?djBYcWlQc0VCRmVFbnRVdStCclp1YUdMZ0U0bnFPQnpaZlJvSWhyRU9FSXNN?=
 =?utf-8?B?c0M1Uk5OWG1jRzR2SXpvOUFLd2lxUDBBcm5DeE5nWDVJb09XSkFZZzE3UTQr?=
 =?utf-8?B?RC9QakxvN1hPV3hGdnJpREppclJmSXc3MHJLd1hKRzRneEhRTnhYZ1A4Yzhr?=
 =?utf-8?B?QnM3OHI2Q2FQQUo5b3FxNW45WjZweUFLZyt6Z2kvMHdQQW9vQTFEU0dEMS9t?=
 =?utf-8?B?ZXM0WkZwV3FkWkM4bjZodlltU2wvamNtMDFkeFNlNGN2VS9Ba1ZibVJDTkE0?=
 =?utf-8?B?SkdwamJySGVrQksxSDlYTlhFOFZjeEtVVDd5YkVsS1FHK256ZXJuL0E1dTlr?=
 =?utf-8?B?YytOUGQxeTNuejlPNldYU2JyWHZSbjJBZzIvNU9oU0N4bUt1cGRBcWY0M3Ux?=
 =?utf-8?B?bXp0SHBuT2llRFZtMVhiTElyS1VWbi9hQVRUZzdtQ2JROTFFRFBYV3F5S1Y3?=
 =?utf-8?B?Ry9McFdGUm43bm5Fd05TMmZaWWl3TEVpcjRkKzFvOGRGR1ZqYU5KUXYwNytI?=
 =?utf-8?B?Y2NxMHJkaXlsS2NlSjFJZ1RWUmdjdlBQei9jczlhb2UzMFhTaHR6VWdEZEVS?=
 =?utf-8?B?RVhuRGxPY2dZdHdSZFFuQmovMnBUa0NaN2V4eExMV1FjR1hKQmI4d1JDa0VE?=
 =?utf-8?B?MGFMS3J2aUlmcDFuYjN5aTRHZkI5NW1XdWpZMW0rRWR2YmVCSC8xUHZWdGV3?=
 =?utf-8?B?dnROOHVoVy9yMlhYWWdRaW54M1M4Z0xQcEpkUlZsb1YzLy9jTFBCc0dYTk1Y?=
 =?utf-8?B?QXUwWXV4WXBYMGdsYkNFL3piZ1dnc2xxcHRXMmZORkpsWDFwRTJ3NFZqY1Nq?=
 =?utf-8?Q?JY7YXmT7dD/ArrtYTJC3OuE27Yi4FKwPZie2Q?=
X-Exchange-RoutingPolicyChecked: o/4Az6fq3hglBu3YoNTZH/tSKCsPVVkD31E0aP6LS/jFbNuvNOIVCPxN3PfmjHYwucEgqmRQXGmAltlvM6/KacSpeU/cLKXL+KJVyitlV2yP1UTv3RhZ3ZisdlqoW+JadaoR5Y9PtYd8ZW0lxnHATGiBK6jxcbGc6GeL1g16dvktiqAlLNyn5LpqLOWbbyc0wHQY1FDiVJ0ffgB4b5MHMnJg7uwaqtiDkUEFIt07qKtywP3ewEVm47IJc8PicHusCX2uIg/tlrquTAwW9gXg9livuxrO3syfUmqHQ77YL0jcZiNa/zTnF4pisLPWMXt1FzVswm7cDLRdkfnekHnfaw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 84e8f970-40e9-4421-a189-08df4ee40f6c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7651.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:15:52.9743 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CJK2DgsJFlTu98jOYuMK31HrGgx9xQn79t6OPumkv+2eENfb8JbIVB+tNkwcsSxT5auU1adXN30HEnLdd29d9BzZVq7SACqxVsmr6DjIQaSLv54iBYHMZ9z8trA5P6Pd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4889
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kamil,

On 27-11-2026 17:30, Kamil Konieczny wrote:
> Sync drm.h with drm-next kernel, this will bring following
> changes:
>
> a1b6cf8e5e7e ("drm: uapi: Use SPDX in DRM core uAPI headers")
> dc2d30e7db83 ("drm/doc: document DRM_IOCTL_SYNCOBJ_EVENTFD")
>
> Cc: David Francis <David.Francis@amd.com>
> Cc: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
LGTM
Reviewed-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>

Regards,
Kamil
> ---
>   include/drm-uapi/drm.h | 124 +++++++++++++++++++++++++++++------------
>   1 file changed, 87 insertions(+), 37 deletions(-)
>
> diff --git a/include/drm-uapi/drm.h b/include/drm-uapi/drm.h
> index baa620e3f..b051d2da4 100644
> --- a/include/drm-uapi/drm.h
> +++ b/include/drm-uapi/drm.h
> @@ -1,3 +1,4 @@
> +/* SPDX-License-Identifier: MIT */
>   /*
>    * Header for the Direct Rendering Manager
>    *
> @@ -11,25 +12,6 @@
>    * Copyright 1999 Precision Insight, Inc., Cedar Park, Texas.
>    * Copyright 2000 VA Linux Systems, Inc., Sunnyvale, California.
>    * All rights reserved.
> - *
> - * Permission is hereby granted, free of charge, to any person obtaining a
> - * copy of this software and associated documentation files (the "Software"),
> - * to deal in the Software without restriction, including without limitation
> - * the rights to use, copy, modify, merge, publish, distribute, sublicense,
> - * and/or sell copies of the Software, and to permit persons to whom the
> - * Software is furnished to do so, subject to the following conditions:
> - *
> - * The above copyright notice and this permission notice (including the next
> - * paragraph) shall be included in all copies or substantial portions of the
> - * Software.
> - *
> - * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
> - * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
> - * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
> - * VA LINUX SYSTEMS AND/OR ITS SUPPLIERS BE LIABLE FOR ANY CLAIM, DAMAGES OR
> - * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
> - * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
> - * OTHER DEALINGS IN THE SOFTWARE.
>    */
>   
>   #ifndef _DRM_H_
> @@ -591,34 +573,65 @@ struct drm_set_version {
>   	int drm_dd_minor;
>   };
>   
> -/* DRM_IOCTL_GEM_CLOSE ioctl argument type */
> +/**
> + * struct drm_gem_close - Argument for &DRM_IOCTL_GEM_CLOSE ioctl.
> + * @handle: Handle of the object to be closed.
> + * @pad: Padding.
> + *
> + * Releases the handle to an mm object.
> + */
>   struct drm_gem_close {
> -	/** Handle of the object to be closed. */
>   	__u32 handle;
>   	__u32 pad;
>   };
>   
> -/* DRM_IOCTL_GEM_FLINK ioctl argument type */
> +/**
> + * struct drm_gem_flink - Argument for &DRM_IOCTL_GEM_FLINK ioctl.
> + * @handle: Handle for the object being named.
> + * @name: Returned global name.
> + *
> + * Create a global name for an object, returning the name.
> + *
> + * Note that the name does not hold a reference; when the object
> + * is freed, the name goes away.
> + */
>   struct drm_gem_flink {
> -	/** Handle for the object being named */
>   	__u32 handle;
> -
> -	/** Returned global name */
>   	__u32 name;
>   };
>   
> -/* DRM_IOCTL_GEM_OPEN ioctl argument type */
> +/**
> + * struct drm_gem_open - Argument for &DRM_IOCTL_GEM_OPEN ioctl.
> + * @name: Name of object being opened.
> + * @handle: Returned handle for the object.
> + * @size: Returned size of the object
> + *
> + * Open an object using the global name, returning a handle and the size.
> + *
> + * This handle (of course) holds a reference to the object, so the object
> + * will not go away until the handle is deleted.
> + */
>   struct drm_gem_open {
> -	/** Name of object being opened */
>   	__u32 name;
> -
> -	/** Returned handle for the object */
>   	__u32 handle;
> -
> -	/** Returned size of the object */
>   	__u64 size;
>   };
>   
> +/**
> + * struct drm_gem_change_handle - Argument for &DRM_IOCTL_GEM_CHANGE_HANDLE ioctl.
> + * @handle: The handle of a gem object.
> + * @new_handle: An available gem handle.
> + *
> + * This ioctl changes the handle of a GEM object to the specified one.
> + * The new handle must be unused. On success the old handle is closed
> + * and all further IOCTL should refer to the new handle only.
> + * Calls to DRM_IOCTL_PRIME_FD_TO_HANDLE will return the new handle.
> + */
> +struct drm_gem_change_handle {
> +	__u32 handle;
> +	__u32 new_handle;
> +};
> +
>   /**
>    * DRM_CAP_DUMB_BUFFER
>    *
> @@ -872,14 +885,15 @@ struct drm_get_cap {
>   /**
>    * DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE
>    *
> - * If set to 1, the DRM core will
> - * - expose plane COLOR_PIPELINE properties for pre-blending color management.
> - * - reject setting of these plane properties:
> - *   - COLOR_ENCODING
> - *   - COLOR_RANGE
> + * If set to 1 the DRM core will allow setting the COLOR_PIPELINE
> + * property on a &drm_plane, as well as drm_colorop properties.
>    *
> - * The client must enable &DRM_CLIENT_CAP_ATOMIC first.
> + * Setting of these plane properties will be rejected when this client
> + * cap is set:
> + * - COLOR_ENCODING
> + * - COLOR_RANGE
>    *
> + * The client must enable &DRM_CLIENT_CAP_ATOMIC first.
>    */
>   #define DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE	7
>   
> @@ -913,13 +927,17 @@ struct drm_syncobj_destroy {
>   };
>   
>   #define DRM_SYNCOBJ_FD_TO_HANDLE_FLAGS_IMPORT_SYNC_FILE (1 << 0)
> +#define DRM_SYNCOBJ_FD_TO_HANDLE_FLAGS_TIMELINE         (1 << 1)
>   #define DRM_SYNCOBJ_HANDLE_TO_FD_FLAGS_EXPORT_SYNC_FILE (1 << 0)
> +#define DRM_SYNCOBJ_HANDLE_TO_FD_FLAGS_TIMELINE         (1 << 1)
>   struct drm_syncobj_handle {
>   	__u32 handle;
>   	__u32 flags;
>   
>   	__s32 fd;
>   	__u32 pad;
> +
> +	__u64 point;
>   };
>   
>   struct drm_syncobj_transfer {
> @@ -1032,6 +1050,13 @@ struct drm_crtc_queue_sequence {
>   	__u64 user_data;	/* user data passed to event */
>   };
>   
> +#define DRM_CLIENT_NAME_MAX_LEN		64
> +struct drm_set_client_name {
> +	__u64 name_len;
> +	__u64 name;
> +};
> +
> +
>   #if defined(__cplusplus)
>   }
>   #endif
> @@ -1274,6 +1299,13 @@ extern "C" {
>    */
>   #define DRM_IOCTL_MODE_GETFB2		DRM_IOWR(0xCE, struct drm_mode_fb_cmd2)
>   
> +/**
> + * DRM_IOCTL_SYNCOBJ_EVENTFD - Register an eventfd to be signalled by a syncobj.
> + *
> + * This can be used to integrate a syncobj in an event loop.
> + *
> + * The IOCTL argument is a struct drm_syncobj_eventfd.
> + */
>   #define DRM_IOCTL_SYNCOBJ_EVENTFD	DRM_IOWR(0xCF, struct drm_syncobj_eventfd)
>   
>   /**
> @@ -1296,6 +1328,24 @@ extern "C" {
>    */
>   #define DRM_IOCTL_MODE_CLOSEFB		DRM_IOWR(0xD0, struct drm_mode_closefb)
>   
> +/**
> + * DRM_IOCTL_SET_CLIENT_NAME - Attach a name to a drm_file
> + *
> + * Having a name allows for easier tracking and debugging.
> + * The length of the name (without null ending char) must be
> + * <= DRM_CLIENT_NAME_MAX_LEN.
> + * The call will fail if the name contains whitespaces or non-printable chars.
> + */
> +#define DRM_IOCTL_SET_CLIENT_NAME	DRM_IOWR(0xD1, struct drm_set_client_name)
> +
> +/**
> + * DRM_IOCTL_GEM_CHANGE_HANDLE - Move an object to a different handle
> + *
> + * Some applications (notably CRIU) need objects to have specific gem handles.
> + * This ioctl changes the object at one gem handle to use a new gem handle.
> + */
> +#define DRM_IOCTL_GEM_CHANGE_HANDLE    DRM_IOWR(0xD2, struct drm_gem_change_handle)
> +
>   /*
>    * Device specific ioctls should only be in their respective headers
>    * The device specific ioctl range is from 0x40 to 0x9f.
