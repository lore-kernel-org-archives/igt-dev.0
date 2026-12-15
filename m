Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1F8606A33B
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cpd5Hp9r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C718510E056;
	Tue, 15 Dec 2026 07:03:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2336010E4D3
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 07:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797318128; x=1828854128;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=1oGgACxDsJZmG7XMtLZGRNZ0Pm7AFRkCccu2P+GepnQ=;
 b=cpd5Hp9rMKZF/lc1OmY+OApllz620ikHdoG5EI0NC4dDTt6QgPihQmWn
 QjZz/U8hkm7tEgh3jK7OXwVScKidUy+S0AdsD1Xvls8YSyzsP8dXQM0G0
 BYtMmSqKoS8r8q2+zOyveypg6h8ZxcUQ5ljmAmPNBrKaXoj5HIDoijE2g
 vzAeLLmf0jdnDVEUrQfbmNBFGRudRkahuyPbzGrXJfZnzp2/KRI7hGpZk
 FBgU8ciLJz7v+oeB96L6FZJbS/OZRm+GRSfPBeW8xKfI6R4ebk3jllz74
 T+OqEs9fHcwL83D86FngJwrVsK/m/HBZJqFf/z71Z1C0Ck9AMk8yqZk7T w==;
X-CSE-ConnectionGUID: pGnsDD1rTv+GnBikBruR1A==
X-CSE-MsgGUID: 7ZRm8NVSTqeWYIe7fxOVgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6393846"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6393846"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 23:02:08 -0800
X-CSE-ConnectionGUID: Dbo06VtXTPK0GV+YQBkjrQ==
X-CSE-MsgGUID: /sBwp1EkQ0CrasSH2Ou34A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="17079250"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 23:02:08 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 23:02:06 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 23:02:06 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.24) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 23:02:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S+qLMBMcWXdlDrA48cuddAtoZTqAIiz3fSS/+GsVv72D004zCzJLrp4P11sxJzfQVCju/1VjlTe+ZtLcKnnyu7dX8aDMli0YEGmHDBk15HIA0+V2Nd8BrbvSHqfTyrmsUndWnsYUVQ9YgCQHaYlpBN/c8ERgBjdJne1R3tz/x05l5HHh4QW1Z1DCfd4q6mKKEv+6dfEdJ4/dK46rJb9q3cZLlis91di35Uk1nS90nCbgSH0rY4ftfuOgDC1Ix+gcWXcWAz8rFS11GCLggN4peJ0kZinvRuVeMCIpyk1olfunthgjaRtb8R9Ktbmgw40ojTzIywmN4trN7f54/8nhqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1oGgACxDsJZmG7XMtLZGRNZ0Pm7AFRkCccu2P+GepnQ=;
 b=MQWjtisns+d2IyLB0qi4BbowoLewR+qtTl5UIaYP7i8t7gEVm/Wdy67ynfFiYa3zwPmzz+Nfg4ibciKPhVTwPM5bJ00dotLnLm7xNOoVDrQmV+++bKQRDpHlDxHjR+v7mGcEOgwLocwEqEUxjZuPRAiNzWREQoXaOorTkd4fpfiDMRHKuSmll6X9hNGlCt61dtAVwQ/yqkpD83Hfe0pMMOa1gkp0HZCcVXUdBI5UAimVOROGPuQ7AZrX/GlabVLA7P8OeYn+auYvuS2PkmQZGFoEWbB26MyvM3/LLOzQ0m/Re36SmsMe8EwVC9fPEVUohnIJYCRRv6EPnm/xxpI6+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by LV1PR11MB8842.namprd11.prod.outlook.com
 (2603:10b6:408:2b3::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 07:01:56 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 07:01:56 +0000
Date: Tue, 15 Dec 2026 07:01:47 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 06/12] tools/intel_gpu_top: use the shared
 igt_gputop library
Message-ID: <yijo2y2fyjkj6jzr225c2em2egksm5rkp6zswswze6wpmq3shs@pj2ugmaiz5dj>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <17e72df084d8486bb73ebbfb543f01d5a8205145.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <17e72df084d8486bb73ebbfb543f01d5a8205145.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DUZPR01CA0140.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::23) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|LV1PR11MB8842:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b886830-c4de-4d0c-4678-08df5a794ea5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2CKD5PWhafczAXdS6wuABJw7h7nS2nZ7WYjmyGAmh0vQI2sfnZautT9/h0Yvyx4V8VbJFtLiQkyMD3ncWXRh1wQgLDjiK7O7l+bM4gyYwhEGa2JJ4+Ar7RkKJpcDGRRJ3oClyZg93cf/zcOm7lUU3TJe0XIv1imewZFqWxAet9+9Wggin+wYc4X3sGlBKmDSWs6PiKMc2CxTc75J3BQ5JeLtVE2pnjEfbeXo6ceFJWPjx4W9FpgEr9t4Z78aWNlegAmTVEtSC5KAKc912MH2gqJSNiKAP4neFoFbFOnnH7XqkN7Qr/iLPcVDJiXR3EXm2LrJDdZE9sImyLoxTCcV9CpuZt4pbkWRuTNYyH/QYEUSGBCdniBH0socZCGSSGlUv3iZAf9HIBbKuOIkSf0Fz3Ykbj2qNAWTi6HM4w/6k6KfQ/nOlSwmDrhNnc35ZqaS/DVPrSCYaJ/AMstJ+iglD/iFckf227B1UifgbRiJbmRyoOg0gmBygjv95Kfit1Tfqe7lKnFupNcnHhNDL0YxMPd/IXW0EPTINcOajN05b+ubHxWmJbxNtPBaTqs9xPWITf9UXIHMfFCi46ZsKQKZ/TMfWM6a6XgZxjaqbVdHruaS3Rt7I1W0wyQ89+uBKwREXw9vhrK6WEvayVk0gj5CTvK7zqLG3JilNbfVVdMoibU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ck1rMkdRb1VKcVZ3SjRRMDVLcHgrZ2ZYOFRyVEwxdlpIQThyUTl6QWxHaE5o?=
 =?utf-8?B?enk0TFZYQXVsRzN1V3Q3T0JIdW9aWUdrMVA3STIyLytJQnZydEE0UEd0N3Fh?=
 =?utf-8?B?NWRTUlQyZzdxU3Q4cDRZeHNsa3orS1N5YWduVWFHc3lFWG8wOWpTUTd1RWY3?=
 =?utf-8?B?aGU4RUxSZTMxWHh4cGdSR0F3SWZySnRUcW9xV1VvY0xFOFVjNzNUSEVUL2hh?=
 =?utf-8?B?L0ZTY1BXNk1NdFNXL2cvSlZTZnRDb3craG14R1Rrdks1VHNwaEJTUFpIME5G?=
 =?utf-8?B?VXRQSW12SzVndmtWRjFpcmpORC9vK0RzUFl6WG5BQ0I3UnVRNXpjYkFzQVJp?=
 =?utf-8?B?NkVQN2tJU2dqQlROWEwvNTBYTjl3UVRIdm5yYWplejlKcEhEMWlaQ0ZJckZ2?=
 =?utf-8?B?VG5rd0N1MEh6bVUwZ1BDS2VQa04xK3crZHNuaUo0ZWpjbXlBTXI3VUJmNmt2?=
 =?utf-8?B?SmdUa0xhZVhwQTYyNzZvb2JnK01PUTRKU01NZzRRQXpnc2k4MS85Yk16dG5K?=
 =?utf-8?B?cjMvSkZSVWVFTUk3cmxNV0IyUjEzWGxqTHN2SzdCT05ZTTlJUVIwTnl4L2Zw?=
 =?utf-8?B?bytnWXl4SkpVRHlhSy9KZWNwN2JxeWVDek5VNGY2ejl3OG5vYU5FTms1dE9t?=
 =?utf-8?B?VmEyWCtyalRNNXpvbTkxWVhkYzNtMEdvQ3l3ZnZ2S200N0Nlb3BqOUw4bTBV?=
 =?utf-8?B?cDE5cDUvN0J0RkgvVTFUeHFxcG9yL0J0YTdkOWtBR3FpMzU4RGZPbTZVbEZH?=
 =?utf-8?B?L2owRWlDMndrWVoyd1lTdytuM1JlMGNzSytYb3dmNFZRdENZTjhSRFlFNWM4?=
 =?utf-8?B?UUE0djNYWCswTXdQejJwaGJSemhHL21iV016anBubnJTYS9nRUhIRWM5Rmxw?=
 =?utf-8?B?QjNCakZ0bm4rZm5IWG94SytOQkJ1RmhzZUVHYkQ2cy9ZWGVLSk5QRkRaRHNs?=
 =?utf-8?B?c2NsWWdBWDdOdnorMGh5cmhXd2t5QXhOWGtRMitJc0pocnNvU0NnbHBmOFNz?=
 =?utf-8?B?NFlDZjkwMVVNb2EyQUJCcW5yMVlMNVFBRjl1VWdSUFlXM0tpRTY2YlBNQ25X?=
 =?utf-8?B?a3cybDZxckhQWCt3M1dGQmhGZExhZnlzQkhkU0xIRDhnT1ViSVlEd2phYk5S?=
 =?utf-8?B?SDl3cy9kVENzWTBrVGd2WGFqWkNRTlFMcFlXdW1JZEhERW80dVBxcHB1ZEV5?=
 =?utf-8?B?S29YSDNPaVVLd05Fa3ZBeW9zNTJaQXovRmIrbjBrelhGZG9MMGVQakVMWjlM?=
 =?utf-8?B?YnE1Z2lOQTNrWUFLcUdKZW15eFNkd3piOTFZZkUwS0lsN2pUN3I4T0lNV1dR?=
 =?utf-8?B?cXlraDVyZWFZRWZBbHJ0RnBEL01OY0VwLzRhbnFibHlzYWdJbnJpSXlIK1pR?=
 =?utf-8?B?TDllWUZZeUhlSHhzc2JxR1l6QkdnS3pMWWw3S3cxSnBXRko5SFQyV1BoMGxE?=
 =?utf-8?B?ZDhpbWd2QWJpMEZ0bWorU2UzeU1FTWVpdEl2WFFXZU0wbGVHeWIzZGtJK0NK?=
 =?utf-8?B?dlozWVlLbU42VkhhNVhMUUh6NFBHcWtmMHFHZ0kxSmxrM25ZNzlibGY1bDMr?=
 =?utf-8?B?TzgyMnRLdTdqYUdKd05PNXpoWW5iV0cwRkJMTkd5TVlLd09BWnh6ZFk5dVNG?=
 =?utf-8?B?dzlSZ3JncmJGcHNQNjExYy8wb3IyOHFYS0doWm53Sys3bGZGUWNOeTVwZ09Z?=
 =?utf-8?B?anVOdG5oeUFTMFQ0ZkxOWTVGZ1VPaHc2TWRPaHBpclZvMkJYWllJdFpWK3ZC?=
 =?utf-8?B?eklOcFBzanRsdkF1SHFBRXNvd1VFSC9MeXlJOGhIcTg5cU5JT0xhdGd2SFFP?=
 =?utf-8?B?NDl4WGdNVFJsME9tdGtleGRrdFdXd1c1eGNGT1ZWSi8xTzVRTTg4SHJJdzhL?=
 =?utf-8?B?djhVY2ZTRFRsWkE4Nm5MQjdkSnkyckZLZUZ0aE53ekMzeXpPcXUvbnJEdktH?=
 =?utf-8?B?MFFKSy8yZndGOFRmTHJjRnlncnh0dlpzWGF1dmR0NnhybVdrYVZzNkU3K01F?=
 =?utf-8?B?T2E0Z29BWVJpL1dzSytnZTZDRlRhcjUrRys4Nkk1TFUrWFBOeURoRVAzL09w?=
 =?utf-8?B?VkNqMm5kNUQxaGg2bHRXRXk2WDlSYWVPMXpjQ3pQT1RRaTlEa3VqMkMzSGNK?=
 =?utf-8?B?SnBxSEdEb1lZY09sYnhSaEZRZ1pNT0plbmMvMEx2UGFGdTBkVmNnWEFLNG9F?=
 =?utf-8?B?RmwvbGp5WTJ1TCtpMkhhdkJlQkFEYk42MUtMRzJDbmo4KytvMTB6ZlRkSFNR?=
 =?utf-8?B?c2J2M2k1WWZUMFBTVWI0dzV2WHc2WWJZQ2RobUpVMWhxdW1xaGZONVUwd2RS?=
 =?utf-8?B?MG0zT09kU0piT0VZZHpiN1padjVJWC9RZnVFMlB4dUlwVWdNWjlRYkZCOVA0?=
 =?utf-8?Q?SfOtqxaU7ZyQFMFA=3D?=
X-Exchange-RoutingPolicyChecked: U7clduK32MDI0GxuCj45CoDeK5phEkwCwsLRUWt5weshwUcpCgPc3VgIeYGMOT9/Ak974SZB+Y85zqg8oS2BeDXJ0apdPq6+ZYNYyD4t1cJ78tNXDfL3ctIuzMJ0IBiYiNHgiIitEa49bMNpPxvhFKxtN2K4aZDEX9VMPdTyH5Li0TFWKf3owd6XzJFFhJw56pAf3vE7+DrdGNddNEnG7vlm6sIJ6Klm27UfYbX/9adMKg/4IkE+dM3Lrc4HdG4GPm3z13WMbJ2vmKutjEtc/Gw+Q74ypaZO4sargOZ7DoOeXTqBLmEW1ngyrMqKR5HccrfLfug4hCg2z8tUdonmrQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b886830-c4de-4d0c-4678-08df5a794ea5
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:01:56.7661 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 868runxElf9XosOmRKxjt1I1r9iiFdhQ5nEZIjyYqjNYLi8otRR4oCDzx25o4f7k+wy+pkkd9e+SCSULSExpr0ds4ef+Z5cVl7gLJpY23TM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB8842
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

Hi Sebastian,

On 2026-12-08 at 14:08:30 +0100, Sebastian Brzezinka wrote:
> Switch class_display_name(), engine_cmp()'s ordering, and the PMU group
> read helper to lib/igt_gputop.
> 
> struct pmu_counter here also tracks type/scale/units for frequency, RAPL
> and IMC counters, which the library does not model, so the counter struct,
> _open_pmu() and update_sample() are left untouched.  Fully unifying
> those is left as a follow-up.
> 
> A failed or short perf read now drops the sample instead of asserting
> and aborting the process. The library helper does not print on failure,
> so the sample is skipped silently.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tools/intel_gpu_top.c | 71 ++++++++++++++-----------------------------
>  tools/meson.build     |  3 +-
>  2 files changed, 24 insertions(+), 50 deletions(-)
> 
> diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
> index 027041684..778ca2681 100644
> --- a/tools/intel_gpu_top.c
> +++ b/tools/intel_gpu_top.c
> @@ -47,6 +47,7 @@
>  #include <sys/sysmacros.h>
>  
>  #include "igt_perf.h"
> +#include "igt_gputop.h"
>  #include "igt_drm_clients.h"
>  #include "igt_drm_fdinfo.h"
>  
> @@ -299,24 +300,6 @@ get_pmu_config(int dirfd, const char *name, const char *counter)
>  
>  #define engine_ptr(engines, n) (&engines->engine + (n))
>  
> -static const char *class_display_name(unsigned int class)
> -{
> -	switch (class) {
> -	case I915_ENGINE_CLASS_RENDER:
> -		return "Render/3D";
> -	case I915_ENGINE_CLASS_COPY:
> -		return "Blitter";
> -	case I915_ENGINE_CLASS_VIDEO:
> -		return "Video";
> -	case I915_ENGINE_CLASS_VIDEO_ENHANCE:
> -		return "VideoEnhance";
> -	case I915_ENGINE_CLASS_COMPUTE:
> -		return "Compute";
> -	default:
> -		return "[unknown]";
> -	}
> -}
> -
>  static const char *class_short_name(unsigned int class)
>  {
>  	switch (class) {
> @@ -340,10 +323,8 @@ static int engine_cmp(const void *__a, const void *__b)
>  	const struct engine *a = (struct engine *)__a;
>  	const struct engine *b = (struct engine *)__b;
>  
> -	if (a->class != b->class)
> -		return a->class - b->class;
> -	else
> -		return a->instance - b->instance;
> +	return igt_gputop_engine_id_cmp(a->class, a->instance,
> +					b->class, b->instance);
This is never mentioned in the commit message.

Apart from that, LGTM:
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

>  }
>  
>  #define IGPU_PCI "0000:00:02.0"
> @@ -430,7 +411,7 @@ static struct engines *discover_engines(char *device)
>  				    ((1 << I915_PMU_SAMPLE_INSTANCE_BITS) - 1);
>  
>  		ret = asprintf(&engine->display_name, "%s/%u",
> -			       class_display_name(engine->class),
> +			       igt_gputop_class_display_name(engine->class),
>  			       engine->instance);
>  		if (ret <= 0) {
>  			ret = errno;
> @@ -666,23 +647,6 @@ static int pmu_init(struct engines *engines)
>  	return 0;
>  }
>  
> -static uint64_t pmu_read_multi(int fd, unsigned int num, uint64_t *val)
> -{
> -	uint64_t buf[2 + num];
> -	unsigned int i;
> -	ssize_t len;
> -
> -	memset(buf, 0, sizeof(buf));
> -
> -	len = read(fd, buf, sizeof(buf));
> -	assert(len == sizeof(buf));
> -
> -	for (i = 0; i < num; i++)
> -		val[i] = buf[2 + i];
> -
> -	return buf[1];
> -}
> -
>  static double pmu_calc(struct pmu_pair *p, double d, double t, double s)
>  {
>  	double v;
> @@ -724,10 +688,15 @@ static void pmu_sample(struct engines *engines)
>  {
>  	const int num_val = engines->num_counters;
>  	uint64_t val[2 + num_val];
> +	uint64_t ts;
>  	unsigned int i;
>  
> +	/* PMU read failed: drop this sample and keep the previous one */
> +	if (igt_gputop_read_multi(engines->fd, num_val, val, &ts))
> +		return;
> +
>  	engines->ts.prev = engines->ts.cur;
> -	engines->ts.cur = pmu_read_multi(engines->fd, num_val, val);
> +	engines->ts.cur = ts;
>  
>  	engines->freq_req.val.cur = engines->freq_req.val.prev = 0;
>  	engines->freq_act.val.cur = engines->freq_act.val.prev = 0;
> @@ -767,15 +736,19 @@ static void pmu_sample(struct engines *engines)
>  	}
>  
>  	if (engines->num_rapl) {
> -		pmu_read_multi(engines->rapl_fd, engines->num_rapl, val);
> -		update_sample(&engines->r_gpu, val);
> -		update_sample(&engines->r_pkg, val);
> +		if (!igt_gputop_read_multi(engines->rapl_fd, engines->num_rapl,
> +					   val, NULL)) {
> +			update_sample(&engines->r_gpu, val);
> +			update_sample(&engines->r_pkg, val);
> +		}
>  	}
>  
>  	if (engines->num_imc) {
> -		pmu_read_multi(engines->imc_fd, engines->num_imc, val);
> -		update_sample(&engines->imc_reads, val);
> -		update_sample(&engines->imc_writes, val);
> +		if (!igt_gputop_read_multi(engines->imc_fd, engines->num_imc,
> +					   val, NULL)) {
> +			update_sample(&engines->imc_reads, val);
> +			update_sample(&engines->imc_writes, val);
> +		}
>  	}
>  }
>  
> @@ -1904,7 +1877,7 @@ static void init_engine_classes(struct engines *engines)
>  
>  	for (i = 0; i < num; i++) {
>  		classes[i].engine_class = i;
> -		classes[i].name = class_display_name(i);
> +		classes[i].name = igt_gputop_class_display_name(i);
>  	}
>  
>  	qsort(classes, num, sizeof(*classes), class_cmp);
> @@ -1960,7 +1933,7 @@ static struct engines *init_class_engines(struct engines *engines)
>  		engine->class = i;
>  		engine->instance = -1;
>  
> -		engine->display_name = strdup(class_display_name(i));
> +		engine->display_name = strdup(igt_gputop_class_display_name(i));
>  		assert(engine->display_name);
>  		engine->short_name = strdup(class_short_name(i));
>  		assert(engine->short_name);
> diff --git a/tools/meson.build b/tools/meson.build
> index 68c31da92..2a6492517 100644
> --- a/tools/meson.build
> +++ b/tools/meson.build
> @@ -180,7 +180,8 @@ executable('lsgpu', 'lsgpu.c',
>  executable('intel_gpu_top', 'intel_gpu_top.c',
>  	   install : true,
>  	   install_rpath : bindir_rpathdir,
> -	   dependencies : [lib_igt_perf,lib_igt_device_scan,lib_igt_drm_clients,lib_igt_drm_fdinfo,
> +	   dependencies : [lib_igt_perf,lib_igt_gputop,lib_igt_device_scan,
> +	                   lib_igt_drm_clients,lib_igt_drm_fdinfo,
>  	                   lib_igt_drm_stub, lib_igt_tools_stub, math])
>  
>  executable('igt_hdmi_compliance', 'igt_hdmi_compliance.c',
> -- 
> 2.56.1
> 

-- 
Best Regards,
Krzysztof
