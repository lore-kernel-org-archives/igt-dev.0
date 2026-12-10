Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B21B606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 17:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=It/8UdgK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E62B310E294;
	Thu, 10 Dec 2026 17:21:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C974210E294
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 17:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796923221; x=1828459221;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=hOsqkjgUSmdI9bn3RRrXBcvNEkkT4Qx8FM4Kuki4FEw=;
 b=It/8UdgKcYJLyRWYQqwh/WOFh7gQ5GfkKeB9/xO25G9BZJ+bYmutwfLU
 5KFVrJsBIAhCgZWXAErYhTPvuuKbcLZ/bN7BFSa7IMYouRuDAjhugObtt
 TasjYqvRO3Pofm4O+lNYSWRFfk6HZgrmg7vOeQYwYcQZBmCXTmi511VA+
 cP4EWPPaj/KPHsN3qRyEI0k+tboqrwhkFLFQuR9jYs4bl48lfOj0QR0aD
 k3AzghOyayJMRDP3a1HbegkkMxTUgyhIJZXPXLUVhTF4c9gcp4PH/H/hZ
 vfXYzTy3f+HIDatFCjfUIe8lSiqHue14EWl7x1imYxrL++LYLvc/OOcZ+ Q==;
X-CSE-ConnectionGUID: YtLzHSrfQIO9epGLF7VqQg==
X-CSE-MsgGUID: Bu17Nlb3QQOZdhazBejZCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5943966"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5943966"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 09:19:43 -0800
X-CSE-ConnectionGUID: JLpHrOhPQI6xW9vCAZ5vGQ==
X-CSE-MsgGUID: Z0S+s/8bQIiP24+tCVqJ4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15529284"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 09:19:42 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:19:41 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 09:19:41 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.38) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:19:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EgaLHOFJo8ZBUClMHjRqEZb0o5UFgekJgQBeit+6tce+B7KDblrl3R+jU26m0ZrH15i9T4tthmkqERtRyfKYp/LuNxUNZCepe4/FpnF7yVSrtGCbU/dQl7w2uTi9WlUIBc5W9AyP9ctbCno8K3T3QnqYsyAKo6XteY7eDEhzzBbNYq+aCaf+BDk/MpeTgq2sw+dzATMJBsIU1qpKatyb2Xo0HQKFZA2x38pilvLf0JO0EG13LIg2WLLdGa1uM4gfSj4xF4jGgN4NofXkNWWNfTi/lkMJHoVwREU3SeQ2IHxHFMGbASvMAi8XPFxHMolQ3w2WWdfKbOGAxS0K6MrpTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hOsqkjgUSmdI9bn3RRrXBcvNEkkT4Qx8FM4Kuki4FEw=;
 b=BdZg+e0UP8j5bOThfYoo8siicwhr+zyzHEA5RQzbOIlmIeaoQaGYJ7dQUW9XyUXfa0EcdyW1UMMQq7zxPctAlfLASS0jWw/NpLqNB3f7If6c2bYhCMnM7oprl4yM3zWanUUFvg2fSDEZveIkMT++ya+5xbo8tLA4FgfY+Md+j5DxPmKnlxD2Dz8vHAHVfUVlnq0eIy+WAQF5ABuudAmbeOXS9PlfRj23Bnz8GDjoWIg3kseEisOCtFy0PGnbdSpXguSEvWo9iwxSa2Ws1XUXOhG+OlM86is4kqWme5VV8ba1tSbIoRwzj7d/3iuPX/hRpnquZZyTEsmaYw9FfMW2EA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6403.namprd11.prod.outlook.com (2603:10b6:510:1f9::9)
 by SJ0PR11MB5215.namprd11.prod.outlook.com (2603:10b6:a03:2d9::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 17:19:38 +0000
Received: from PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7]) by PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 17:19:37 +0000
Message-ID: <76d0e513-fab4-4eac-b7a5-3a81f9b48419@intel.com>
Date: Thu, 10 Dec 2026 22:49:30 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tests/intel/xe_err_injection: Ignore correctable error
 threshold crossed warning
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <kamil.konieczny@linux.intel.com>
References: <20261210121636.2514467-1-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261210121636.2514467-1-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0184.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ac::10) To PH7PR11MB6403.namprd11.prod.outlook.com
 (2603:10b6:510:1f9::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR11MB6403:EE_|SJ0PR11MB5215:EE_
X-MS-Office365-Filtering-Correlation-Id: b1fdab46-e74a-49ee-ee32-08df56e1c4a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|56012099006|261026140227099003|261022105027099003|261021121427099003|261028144727099003|261021123027099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: M/gHlt+J8wAE9NY7iCuE2FPZrj45gSrWVD776JOGXWPM8TWH3QVnHHZDaNNeqnPK2i8wtEa9K0YhbDkNckeVSWYrufg7cln5i+QROo1D9DXa89N7kLVLs1Ko4LJq+3EDkowX9O3jhJidz63061ujCDl6tfCZIDQaNnYfaQi6BHry9kXjjLfLjsMGHvzkB9dRm7PDF1Q5RDqzjC7Vj1hY3Cwo5/DpaYKdkh/cyzllnGFjJ/8MfwhRTK6YeHSbgklbDWKcG7mVBWbjbuNGVSQD8l+JEx+Sj1mGV1ZcJEFXvAubLid18MyE3iUT/xHq2l6gM1l6u/yjBc0pgpwpCpFiSL+TFE6QONcHmYAIpoOA+t8bVH9w+tVfHfzuGw0z6Ujpo8ieKkm//amxWzJMTjhmN9chdGxnfvvryF3BitOCcLMUvQExRTq+w1uGZXpR1VBoxFCCIrmDcXwnRT5F0zWReNG79L/Cs967VMZcEXGefwqV5JuDhV47zyU5HwGvWI5bQpr6P7BX3AqG2cr006iwP14nOLgUl7vOzf5OIos22fHG2ieWvZdHXrd0VQveEenET27D44UQz/rzD4pJXHPLqg3IRqWxUs/pG5QuWcsKR/XDx94tAGzhZDzZFaOF49DAQpVoSsSsH5qfXkZKIGD5bpOJcogzoIdx4mE9aCRoowU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6403.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q2s0WG9VOG4xUUhKc1AwTWtNeTJIRnVNN0NFdXVWdVF4TmE2UXI3YWR4QVkw?=
 =?utf-8?B?R0g3R0s1VWxYOC9GTXpNd0hxMGhiYWFLZ3V4M2xzV05LWlBYMmRYOUFCZ00w?=
 =?utf-8?B?R1lnUld6bWlKN3o5T3djSnA1VzQvcHI0bFVkd1c3dFFkQk9jYlFtOEN2TTdG?=
 =?utf-8?B?NnV1aE4rSTZFNmx2UnloMk9CS1FmMjRid2VZR1pqblFDRGo1bFU4UnUxSnRm?=
 =?utf-8?B?ellIOER1L3pobVVVUFFBQVZmUldkTjgzRFF4Kys2Y0JWYTBMM0ZiWlpMUURt?=
 =?utf-8?B?MS9Sa3NiNWllMXNWRGlRd0ttcSs3VWx1VVl0ZmdveGFweFVXWm1uSVJ6WlFL?=
 =?utf-8?B?OWhkQmkyMG5jTGJZNGRXa1BOQ3lEaDIvTXNadXBlVHRHRWZkQTlPYXE0N0ta?=
 =?utf-8?B?K1hjZDl2SkZiSWRYWDBaVVpVc3FDM2xkVXlCejlEU3ZpK2lUNzdNcjlPOGZp?=
 =?utf-8?B?Y2hIZ3h6RHh1M1VSeHVOTHdSS3ltMWI2R1QremRnK004S0ZNMEwrcnZuWmZU?=
 =?utf-8?B?ZWtTK096RFJVSU9nTW5nTFZ2YUR6ZHNNRlk4cU5kc29MakpwRGk0M1FqcE1h?=
 =?utf-8?B?WlF1S05zUEtGbm9NVzV2S2dIdTNYRjh3NElVNVFkUXE0OGIzQ2hORGQxQXAw?=
 =?utf-8?B?ajVlNTEvY3JMZ1d4QWdiaUd5RTlhY041d29iZyt1MEhSUkN3a25PTWxvQXVJ?=
 =?utf-8?B?M1dHeE9aaHNBejF1Y1VuREdFS1d1dHU0c0JPR2xUK1cvNHl3N2NTT2lOeGl2?=
 =?utf-8?B?ZURDVmFrbjNKbXpqenBJUnBpdzc3NFI2THdiaE53TDRMb3U0Y1F0MjNzMnNY?=
 =?utf-8?B?OUs5bTNUUUVxNW8vaFhhTDdQVXdzYXAreFJzdExvRDRta0xwUUVHcDJMc3JO?=
 =?utf-8?B?S05HWVVobzR2azUxTnpqTW5hK3YzblIzZDE4V2xtekRTZjN2em91T3I3a0tU?=
 =?utf-8?B?Nk95VTlUTEZkSGNrV1VGV090b2FvYnpvRHRnS09sQ25jTmQ4bE1rdjdWWmJq?=
 =?utf-8?B?RHV0RG1QQnVYbGtnNUpYTWsrOXFVbXZNNzAreWVibXRnQkdVV084c3JOOTRo?=
 =?utf-8?B?Q1NJaVhjN2tnbUxnRm51L1ZkTUJMYWMwc00zWENUZ1EwdXZUZFE4RExkb1dz?=
 =?utf-8?B?UzNCL3MzUUE3dFRwcFduUWdqWXFpanVpS1FxL1dtYVpaMy8yUTBqNTlMMklT?=
 =?utf-8?B?TW81Y0dFd1IzMEZ0UnlWMi91OUU4ME93eUI0M2JFUm02UjUvSzFJOTQ0SytE?=
 =?utf-8?B?RUUxMlRRY09GQUZmd05BdE1aS1JFVm4rMTlLaGVWcHVEaVMycGVNWU0rLzlW?=
 =?utf-8?B?ZUhjUXl3S082WDA0akNlQ1J5enZJMDNGNGNKWThZbFZBRTBDNXFJaVQ2ZkU5?=
 =?utf-8?B?ckZBdkZLU3pVelY2V1NyOEFBVVRIUVA4TldKNkt0SUdiY1hmZDhwTVlhRi81?=
 =?utf-8?B?Yi9lR1N1Y1hNT2ZJTHdUQnQ5WXdXbVk0amFEZ0tBa3dQd2RhVzNDMGpCdE9m?=
 =?utf-8?B?QUdWaS9ocjhSdHl5VkwxSktkTytPckRtbUlkMzlDZGlmMkxncUVDT3d3b1ZX?=
 =?utf-8?B?UVBhT2psZWh4YStjNmZDdWZEdm4yMmxWVnl1ZWt3SUQxZHJBUENVbEZtNVlE?=
 =?utf-8?B?OGgxLzhuSmlpU252VFJFTTk5RlRvUjFtV0o1R0VQLzFhVThVN3dRWGkyQXpq?=
 =?utf-8?B?T0w3b2krSnlRREl2cGVMN3JwalNSZ2lrb1FrS2dlelRVUytEYzVqdVFTOFRr?=
 =?utf-8?B?RTVmVnVkYkJweVdwS3dkK3ZkY0xuaWVSTERmaEhHYjdMbmptZS9XN1B3T25y?=
 =?utf-8?B?MjBXK1lDdmd3MWNNMXJJU3BpZEZQTVdoVVBZVE9LY0E5QWo3NEVZQkVrRFJn?=
 =?utf-8?B?S3dWdU13b01NQ0JEbHFGTm1wMWNJSmVNRmpEY0t4dkcrU296T3p3YjkwK0JM?=
 =?utf-8?B?dUpXTDFUandNR0dudndCUkdRKzdpSDFPU0R6UVV2a2R0VUxZL3hTNEhGKzNK?=
 =?utf-8?B?aThQSXd2eTVHMEI3VHpXUWcyMGI4cW9GeVBlYUY2Sm9HczBKeXN4b2N4MElv?=
 =?utf-8?B?RXA0S3pPZEdtVzFweWYrVzlhZlJxalhCbkRvN2dyN3V2NUJTdkhNeWo3VE90?=
 =?utf-8?B?c1czbGl5OVVCUXV3c3o5UGppZFZTVHJhTVltUTZONWV4YWtjV01vWG5QclpY?=
 =?utf-8?B?enExcXprS1k2cjg1WFFFSmNZbzVJOXpLU0pkOXo5S3NNam02R3RXcjZhcGlE?=
 =?utf-8?B?YTJkMk9Zb0xCSUUyMHVpS1BTVldWSkVnbHYzN2E0SVdDMlZNdkxOSkFxTU1X?=
 =?utf-8?B?RFhZNlNWTVhxcUdOZGlUcGxaeWJGSk1YN0NsTXFiREVURCtnbEwyUT09?=
X-Exchange-RoutingPolicyChecked: eABqlUB+N4B0Kyq0wnqJ6WD2JLcfrn3MJSjq1rAS5KhMbEA+/vauezaD8WtiJyC3nplPsZL45Zb9HFQ8EO9+6Wkx8WSJEbQ/2SdqhyeYRLUKbJS0OglTLva9futOu5HffmGHX3tafXchCP6tV8WjtLLqmgT29OmUBb5f1CTJC3JfBC7aKzA1gKgbUI8RTytcGpA/PFnWAihDzMqs49ZfJtEoV50y0GRhfi3W4xhXWCtFUGfWlQtqyBDFAc8bu/Vk87ZGh0wnWtImjFUcKNp/ZZ0hdybg3ude6ZVs9nisEzRLVrYUxQN+tDRXD+Dy70QrHJSVxuilVK+2GWaKbeBV/g==
X-MS-Exchange-CrossTenant-Network-Message-Id: b1fdab46-e74a-49ee-ee32-08df56e1c4a9
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6403.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:19:37.8420 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wTegubrB7tHht8miCATA4zPO5ic3XtR8rYkwV3OU1h7m6epuuYAayBiq69rtcgSHRXB6nYHTABnL8u8WnsaT9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5215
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 10-12-2026 17:46, Ravi Kishore Koppuravuri wrote:
> Injecting correctable errors can cross the error counter threshold, and
> the driver then logs:
>
>    [drm] [RAS]: counter threshold crossed, 1 new errors
>
> This warning is expected, so add it to the dmesg ignore regex used for
> the correctable error subtests.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
>   tests/intel/xe_err_injection.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> index 78974ee3c..eaf5db7aa 100644
> --- a/tests/intel/xe_err_injection.c
> +++ b/tests/intel/xe_err_injection.c
> @@ -289,7 +289,9 @@ static void ignore_aer_in_dmesg(void)
>   /* Dmesg regex to inform igt_runner not to treat the expected correctable error messages as failures */
>   static void ignore_corr_err_in_dmesg(void)
>   {
> -	igt_emit_ignore_dmesg_regex("SIGID=203 CORRECTED");
> +	const char *corr_msg = "SIGID=203 CORRECTED"
> +			       "|counter threshold crossed";
Almost similar xe_err is available in case of sysctrl
'xe_err(xe, "sysctrl: unexpected counter threshold crossed %u\n", 
ncounters);'
better to use "[RAS]" in the string.

with this change
Reviewed-by: Sk Anirban <sk.anirban@intel.com>

> +	igt_emit_ignore_dmesg_regex(corr_msg);
>   }
>   
>   static bool uncorr_error_recovered;
