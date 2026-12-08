Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF13F606A68A
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 14:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVf373R9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 915BA10FA7D;
	Tue,  8 Dec 2026 14:05:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43C4710FA8A;
 Tue,  8 Dec 2026 14:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796738682; x=1828274682;
 h=content-transfer-encoding:date:message-id:cc:subject:
 from:to:references:in-reply-to:mime-version;
 bh=2vo8jYBHR/A5UCgwUgKb/Mjb1KayEo1RS642aMCt0SM=;
 b=LVf373R9lOrrvbnCuoJNLEcP9ATipZbjWG2FWvCb6VWhFoR3UJNnQ+QN
 7zm+LFCrSYGYJEenFap655kY+CmBBqOwNVOcziqbTT7yXZTv846t3xgw6
 PbrNDortVjUmJ7PUEHCImvH8ZzNcG1N2Fiip3n+SoIZGFb/y6jtEKBXrR
 h3rgGqWvSfOxqIAyfuE0lyOWvmfH87u5OBx/BLGZ9FW0L41jVBoDe15nq
 RfXub2+mobZqeGyqIdWi9jpXMKDFAcH0leu9f7gNJcjgu8RnJJtQPK1KC
 NiwjQz9MhBxpzJr0HR339RQSo/vJHtKrTIyrytIFeZfDzjk9W2YwUCW5Y A==;
X-CSE-ConnectionGUID: KMGZOxzNR52udd2t93cZHw==
X-CSE-MsgGUID: 5cUaCUO6Tm6Bb/zV/uiZTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5688586"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5688586"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:04:36 -0800
X-CSE-ConnectionGUID: T53Y73ZlR2qQkDeHRaeuEQ==
X-CSE-MsgGUID: jkkgyT02TWGKn9dqP5FGOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15590458"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:03:37 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:03:35 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 06:03:35 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.62) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:03:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZVdvtgAusn9zEl519bWSyoqinHjOt2/TXxaxVs9jaZuERpiOyJGbFXKYx7wStGDhaTQXKclqhQPZR3vqDqnexYxlTSrP0flXDtgyOqRFpgdR+Z5AQfz8PyXnVQstrABpg9KD0H44qZMbvKNfW7pT4+gCIVk+XceNDTx/1Rnk813RjhmMxtsRFl5Gu+tr9O+q0uxfd7wUsP2Lj+taM0TB9EXTItcTGenuJ4U7RHH2GTnN7Fx0+H6i125i0O55m3yT0XHrgRyly2Z8ECcz8EPGtDmvuEHu4itiH2uDYCXiLfQUpYkBStK8zXd8FkjXpJ14Z6w+iF9nrIlvgNlosxv72g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2vo8jYBHR/A5UCgwUgKb/Mjb1KayEo1RS642aMCt0SM=;
 b=R/HVJ2xUCwh5Pu9wMYPhQlMItiSBbLkMzpvVMzdI2qaDMQJiuMMTnTxg98FI3meHh40bSBsROVfndhwQYHmp0IJtpY/iZ258teOVn4StXQ4xxl0CFJN1amizcti4Qc+S9mnOI5lzaN/dJ9rfXGp7rJNDSLP510I0GuhXlxl//ZtWOWbL2kGntzVlcdF9Q2h2uJIquByKGLmVMvEP5DJfRm22MymHzv7SWn1Ysb4sj2VwZwB8Q9BwNU/yAYMwcpym2BMYqVk1slPyYkqo0Py5HcDmGk5Z9k6L9uT67BpGm7OOszExrAs6ySPKlF7w3loWvvedu6WpWyinSOpxpRHA+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH0PR11MB4920.namprd11.prod.outlook.com (2603:10b6:510:41::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:03:31 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:03:31 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 15:03:41 +0100
Message-Id: <DNFEONZ0DJ3U.3K99SXDFI5IN5@intel.com>
CC: =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 igt-dev <igt-dev-bounces@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t v2] tools/intel_gpu_top: Create fall through for
 VMs with passthrough
From: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
To: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 <igt-dev@lists.freedesktop.org>
X-Mailer: aerc 0.22.0
References: <20261208123134.84126-1-kamil.konieczny@linux.intel.com>
In-Reply-To: <20261208123134.84126-1-kamil.konieczny@linux.intel.com>
X-ClientProxiedBy: VIUP296CA0045.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34b::17) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|PH0PR11MB4920:EE_
X-MS-Office365-Filtering-Correlation-Id: d78e3afd-4cb0-4190-6b19-08df55340a97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|261021121427099003|261021123027099003|261009223027099003|261102123227099003|11063799006|56012099006|10067099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: OIH78EEyOJq24bQPgvrFXzT73nYJHqERXRxNSyK3j9FviA8eBQjHKEFnrsWxTDNIK6HhGutfjGmIoYGTZfobb1jzao8TsD6voR4lCEiArmDYt16perAbAh+tyMf0rSoXBz+XCv3tl51Vq4rxYyvEvsPiMCDo3nMZ3ULEA8m8zMFbTbftv1euQIHP5KLfjorpnZXkm5VSIHOg0teRk6bukeC0azwqMADGdt78lc3U0BYB3aCA3qoAN2FsI9cIoZMqj4ol58Q2s95gZiF2G/k/HquMSsI3VxKO8tDdm7HX7iNIk2/HXF8OIiFAeFSUGZnnsNL7wio+uomjVEEOEuXdws204Fv72dR0EMPila73s+fg37ry6ohxvpZsb9g0SENwWlgkJ4u/2cJxkdD+etJFJURxQSSKJ8ChKTSep6e+WGAv2E6Bkdy+t26QHFum3oHHp4w6/lUI/VrRP2e6y2GGee3f0+mYM+2+Kd71nTBRU5dtJJhshqB4P/r6nYiDfc1FTlMeryYkmFw1VGRdeKtHDHiMXzYpPJsvI6lvoE9/odC8d12VdCbVAz+zleUX9KKv7D6SAyFzEibwWVQlKYWQFX9tCSig2bJjtINtlkAhpN0RXoZOP+dk8dp11JYyuZA4
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006)(10067099003)(22082099003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dnJocHNUcnFNM0g0TmZ6Q1RFTnlGb3lRV2F1d2Y1WnBZaGdCMGwyWlFIOU9Q?=
 =?utf-8?B?Y2VBTHhmZzNTZ2p3QS9TNGRUVG5HTkxFNjNrSldCTkZNY1dvdG0zbE5RRzFH?=
 =?utf-8?B?cU9qUzlwSWtzeXlDZHUxKzBVeFMrek1Sd1J1bHR5eFJ5blBIelhRRkQ1VWRl?=
 =?utf-8?B?eUdSV2YwVVZ0RE4xdXRzVk9FSEczdU9jZTRoVERaTFYwM1owNXFjK3c2UXpH?=
 =?utf-8?B?QXdBWlVKQnZCNUQvLy8rTW14ZVVrVzFHUGw3Z05wN0NnZ1VHMGIrMHdEMWpS?=
 =?utf-8?B?dFM3dUdIOEVYdG1ZamFkazlNamNaUDBkNERkRnhWMzN1V0svTlB6VHZObmJm?=
 =?utf-8?B?WGZuaW9hdjJvN3Mvb09CTFlBSGNkaG9raVR4YXI4QURETDFxMHFXTGF3WHph?=
 =?utf-8?B?UFl5NnVxQWxmai9FMlYrSFp1TDlPUE10cWUzV2xVOU5vd1IxL1JnWnNoNkYy?=
 =?utf-8?B?d1piL0l5eTVqUGhVMHJHTElWa0tCN2ltNnNnWkpSRlhpUlhSa2VmMkN4Mjh5?=
 =?utf-8?B?TTYvTFZUNGx5TC9DOHZkQ1VKc1BuVWROVk1TUU1rN0g0ZFFOREMxRlRSVFU0?=
 =?utf-8?B?dWtsSVpEOU5lSEN3Vmg4ZjBYeGRKOG1lbFpwNy9NNGkvQS9QM3MxZ2ZEd2Ji?=
 =?utf-8?B?ZWZTVVlKUTM5emVtUXdxaFlTeTYwZk5lcWh0QWtzR3BTQVhVUHRYaVB6RStv?=
 =?utf-8?B?VXIyVS9KSXNiMDJGMFU1UFlYWWtodS9vMHVvTzBEUlRKdXhzRXA2aFl1c2VP?=
 =?utf-8?B?OTRmaTBNUXBQbEE2NVVSMk51anA0Q1VqTkozblQ5aGE5aUNwZ0piR09neG9W?=
 =?utf-8?B?b2Z4ZnhVSmxyeGduTWtYcUpoSWFLSzc0QnVteXNGakxEeTMvSHcyVzRPTnNh?=
 =?utf-8?B?QUZ5Rm5kOE5sS2RsY0NSUk5tcFg3bWQvZFVjNk5VUHRseFMxRml3QWt4MCtj?=
 =?utf-8?B?Q3kvR2VldUdUVzA0THNqTVlEaElPSi9RaUNON3RaelBRbWRjczhwSElPVGo5?=
 =?utf-8?B?YUtESTFjWDZHM2VQMGVKdnoyaURyUFRWdTRzRXc4OXoxRkpETEYyeEZsQVA4?=
 =?utf-8?B?cldvNTlJOFllcHNsNk1ya3lnQnlCWDlnQXVzdTkwNHhrNHI0QVFCa3lSbE9D?=
 =?utf-8?B?Q24xb1lkRlVnS01uOVFrcklGS1l2QXIxL0s1VWk2MlpiRC93L3RoQU9Gazg5?=
 =?utf-8?B?S2dhMGs2OXN4YnBybXBESWxMbUEyODdVUDFNTmRTUmZxU3gwZDl6RUhFaUZG?=
 =?utf-8?B?VFZFY0xnVy82MDVITE8wUHc2c2Q0M1lQL1Y1d2l6QWRWL0hXSE8xVzhYNEhO?=
 =?utf-8?B?WWNoa1NCMjZNQkJHOWtBcHhMUjdveWVCRFZzc0x6bHlHSi9WOTVVVUN4MktW?=
 =?utf-8?B?LzlyMmx5eGNIcS9uUndBa0Fzcm5ONU9tcW9xb3lPQWRvR2lzQjhSVGVEc0Zq?=
 =?utf-8?B?SGpRSGliQk1HdFEzYzdQODVMUEhSQVhic3Q2L0hHc2Vsdnlnb2dRcTZTUlJV?=
 =?utf-8?B?R05LRitzamxWSXlic09IWmQ3SmRIZzdhTlp1WStOWEc2b1ZsYkY0VTI0dlZn?=
 =?utf-8?B?ZXJocnVSVzVkTkoyRVI3S1VLeWFNOW13U0lJK0JtanRaQTg0ZW1xV3hPYjFr?=
 =?utf-8?B?MjVqK3NvNWRlL1pNVkF0N282OFlnWnFGdDVuTit4aXdKTXBlcG8xaUZXYlBK?=
 =?utf-8?B?U2VIZExSQWdSZE5Cc1VTbElpRGZqekNRR3FrSCtBRzNOUTF3S0NhNDhEZHZq?=
 =?utf-8?B?bmlqL2NtZnh6UjFYY25jeUtSWHMxRlc2Q3JOZXgraGE4Snc4ZFFVMW8xTlRI?=
 =?utf-8?B?RCtDY3VwZlhvZEtIOXpuaFUvY2JLRUN3ejlDa053ZUNycFpIQ3V2WUlrODVr?=
 =?utf-8?B?bG5uVEhSV0FrKzUvMXdDNFhXbEc0c05WTlZmVmhWVXNzMW1qWVI4YXA0ZGt5?=
 =?utf-8?B?UEs4b0U4NklvTWtxNWl5OThwVHkzUWNrdVBNQ0xpVGpHWHppQThac3VnOFAx?=
 =?utf-8?B?Ty94RzBVUEhLNnhjNUF1aGgwY0xhWldEaWhoTEE1dlBMa01EU3lsVkNBWGtR?=
 =?utf-8?B?MndhdXU1VzhhTkRPWFByOHo4LzFEc3FNRlBQUXZkODg2b2ZGTnh6dzdOM29U?=
 =?utf-8?B?Ykl4Uk1XL0lJVUhFcDR3VzE4dlZQMkZOSXNVRzlpM0VHWkRTb0lWd0h6QWFN?=
 =?utf-8?B?bThiOTVVNjhiN2ZIUFd2Nk45SURmSFdDWGQzNzhuQ0orMkF4U3J2cXpNYnNS?=
 =?utf-8?B?ODAwVmRaZW9Ob1FZRDNzeWkwYlZYYWg4R0FVQkNJam1lNlhHclVQTkd0S2xD?=
 =?utf-8?B?Rk1hK2NhYU5FZ2oveFU3VmtGbkhOUHptaHRNc1FOTHV4U0tUUDhmbTVBeHp0?=
 =?utf-8?Q?6tfAUphO5r2TlxE0=3D?=
X-Exchange-RoutingPolicyChecked: aVvZ7jF6/dwpbddsL4SfcGa1YByEVyMTRuN8ksJnwGgEcEwXf7nmqGIsl5MeSTPen8YVRxlwTkE91qVR8r1mDymUKtAPr0LoPdP2AvJbWrpj8a5XdfnjUM9Hof57eM5MOahJRguqJ54Ovlk1jgkHut9G4XS9afegzQFJinz6bv/wf8oQELvJ0nxezRsXvFOEdKnTCzY3P00Z3LR5BYClrsOhrcqbc3HdfLm5yZn2vA2ZUxHk2f/vwGNcT0+bMnpjoMXNfhP7WoVTemxz41FPkezRu1cXkRqbNaZsSUoPVDyqmXyVRbf9ohL4xP9VJaPmw7/jXChjNhkRS2OslltJnw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d78e3afd-4cb0-4190-6b19-08df55340a97
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:03:31.5616 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: URPJr3Mwqd72KD88KZTmTMQzrtfMijk1UpMxviQK7rScBrUR8uczN6c2ZWR6UFN4XjB677L5jl2Ywslf5bvORtROJYdELXHA7ZstICjZGfQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4920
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tue Dec 8, 2026 at 1:31 PM CET, Kamil Konieczny wrote:
> When using Virtual Machine/QEMU with passthrough, the iGPU could
> be undetected or the GPU device could have simple 'i915' name,
> instead of 'i915:BDF'. Create a fall trough for such cases so
s/fall trough/fall through/

> intel_gpu_top can work on VMs.
>
> v2: add missing free, change description and subject (Kamil)
>
> Cc: "Zbigniew Kempczy=C5=84ski" <zbigniew.kempczynski@intel.com>
> Closes:https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/work_items/191
> Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> ---
>  tools/intel_gpu_top.c | 24 ++++++++++++++++++++----
>  1 file changed, 20 insertions(+), 4 deletions(-)
>
> diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
> index 027041684..f6fb75f0e 100644
> --- a/tools/intel_gpu_top.c
> +++ b/tools/intel_gpu_top.c
> @@ -2331,6 +2331,25 @@ static char *tr_pmu_name(struct igt_device_card *c=
ard)
>  	return device;
>  }
> =20
> +static char *get_pmu_device(struct igt_device_card *card)
> +{
> +	char *pci_slot_name =3D card->pci_slot_name;
> +
> +	if (pci_slot_name[0] && !is_igpu_pci(pci_slot_name)) {
> +		char buf[128], *pmu_device;
> +		int ret;
> +
> +		pmu_device =3D tr_pmu_name(card);
> +		ret =3D snprintf(buf, sizeof(buf), "/sys/device/%s/events", pmu_device=
);
Isn't is /sys/devices/?


--=20
Best regards,
Sebastian

