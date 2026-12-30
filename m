Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D673E606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 10:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HgfL5nAj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8769C10E0C8;
	Wed, 30 Dec 2026 10:41:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBDBC10E0C8
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 10:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798627245; x=1830163245;
 h=message-id:date:subject:from:to:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=LSpklE32LDwmTuFDY1UlG1Ut7KqJ+AqkABkX+pTLLx4=;
 b=HgfL5nAjY4+GQDdgule9wo6QwHma89aP4/qW0OOjw6r2EeHqKHSbm5eQ
 scJyipCdy08/WWTeB/9mNFLUFxGnjTLAAh5C0M+XQA54Iyno124nbMfRP
 iICmxwv5mzW47a2QfG6afi+/lnCniozgVVuENN4Nixr/AiTq10+l44/Jb
 JfcS8qBspFqG2LbgIgiyPOZrWuFcdbbKx4tzxsNCKTEY4NyIrMIMfB2qo
 G8NN5tzvKQ+0xRbojduRHhlIEJkvs5dKFSBD8zCIwOAkJeSD2HRSK57eh
 Mq9ITg/2Zy4jEejM/hVovBV06UNdZDhImtFktJgKga53InNnyiBKgzPrW Q==;
X-CSE-ConnectionGUID: 5VUqTbCcTqupLsG3LhzD7Q==
X-CSE-MsgGUID: DeDLFBNiTfasfTjcZIDeuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7566094"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7566094"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:40:45 -0800
X-CSE-ConnectionGUID: EbrnfxJgTZynWZCFuDPs4w==
X-CSE-MsgGUID: isN0TyokQGSsJKeV0A0R/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20709796"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:40:44 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:40:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 02:40:43 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.7) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:40:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h9de2eVslDYf6MtWHZumNL3ekD4tO62nieURoc/+qDKMM1AjT2lcR50DHK4YSll/BztCJzYO+qPgF667jTelu5tWkUS8X/3vxoyFK6sXqAAdIoij7onnscEqWGMCoi9mt2gV0TRvRo002N9DKuy9AXaZtrjmCc7Y4/RzRhleuWAbPxVj/F24hwmD6KUU6+zEaHy7iO/RZK2vvqJ4xFiMxVLSR0Tb4W557o+v5i0ElTtExQ8OLDbwTl51jWRqweTu2Q8UagJR+0r10+42JQ4K7hgYuko1q0zDIED3MkAoo34wwhlrl9MHHXDLbVdIjbuGqRQ810pr0eb7qjdztN6kvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LSpklE32LDwmTuFDY1UlG1Ut7KqJ+AqkABkX+pTLLx4=;
 b=bvYAQs5KlG9hmUBTciqWMHB75SfEYrqWx3vzU4qNCeB3vOOxPyUakFCpQn6zYiKmSQdVKva8OAAv7ahbdKlnJ9Qx0FIk2xbb5XgbGRWNPDaD/Z/cMYccej44OffhpzFEOXWpvPhXCsPFnub9jMPXNl05l9hyX/e/WVu7OQTduhCA08x7Va/keBVMqhV1V9tx8JM4MtCs1FVEs+qfCqVw3cR7ptgti1vVY6pN2DVXs2BjJRa0LjK90XnISpRaIfMEB9DaXkuKkQp2nah6Rd83ne4JQGHvhlppDyJY1RShZQpbuQfWYSveTQC01Lq0Y+RR0XQRoTKhQDZ96LCXQGFxXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by DS0PR11MB8763.namprd11.prod.outlook.com
 (2603:10b6:8:1bb::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 10:40:36 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 10:40:36 +0000
Message-ID: <bb4c1c75-52cc-4adb-ad14-941bdf5c11ab@intel.com>
Date: Wed, 30 Dec 2026 16:10:28 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t,v3 2/9] tests/intel/kms_dsc_helper: Add helper to
 force compressed BPP
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
To: Swati Sharma <swati2.sharma@intel.com>, <igt-dev@lists.freedesktop.org>
References: <20260911210709.943683-1-swati2.sharma@intel.com>
 <20260911210709.943683-3-swati2.sharma@intel.com>
 <173c0e1f-e848-4082-bd04-9d1d0efcb7fb@intel.com>
Content-Language: en-US
In-Reply-To: <173c0e1f-e848-4082-bd04-9d1d0efcb7fb@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0070.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::10) To DS6PR11MB533224.namprd11.prod.outlook.com
 (2603:10b6:8:46b::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|DS0PR11MB8763:EE_
X-MS-Office365-Filtering-Correlation-Id: b4e9f772-2bce-4e95-fc3d-08df6661568f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|11063799006|4143699003|56012099006|3023799007|18002099003|22082099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: yDKRYb5NuhTZiESl3+ZNlVqfpGDZysNaD4vK3CJDXFiXK9wH70QZZCtvj1WowTMZqJlcETmajPnqHqT/HaYYTYlI8JH1qqi5/evuCH5ROAbS3GAbBEqX+upZXY10KCzfO6KTwZwW3r5HIhxmwgMaOxCDDGm4yvYqojN19QfXdpDKxymt1HowDEh4wbn0TFW9ab+qdGj9eFzqm4G9unOGimP34KcxIMSVcXB7wtIwL9l5yZC/Nc7EFyzlHVS7nufCiWwTm1IMH1wqKCvAAuPmDLMKnUquajZfbJx9c0TbfpJPn49KTrNTae3d1Of5NnCZOZe1hOoC9e4l2/iTFHAAJne10bfr3Mh+Yt8/vK0rbMXZpE7ld/2eddul91LTe8xeArOth6G+j+fNEI+1AweZQPkjal17oPLNSk87d5s77dxXmGY7tlGgCowXpe6jX8yPgnxx9fHifqFfEAsqPOAK2/DvEUKHkKMGgyzivvxx70Dm9xuozmbnmfxyJIbjAlzPLSaS3zclJdGSvgNyNp1SzXJcmkk1T8aYdHnsKZ6zEI4cJcKIv5WzPQPlWHSbjFNvoCLb4P81cCAeltQiTgYh0AOB8FfU25WszI5xZ9rQP0SHrXIf3QcVdYrdXWc9uHM55y9CsVl72ZP23Hz9GbjybT0pcuFgG+Z7tL5PBMx3dPQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(56012099006)(3023799007)(18002099003)(22082099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2FYS2RLczR0c2FGVjVBRkFvdTFyT25SeUEvaFlRSE4xUHpoMnRHb0cvelBC?=
 =?utf-8?B?VzNFQmo0VzB3c2gySk1LODZ0VHpSanJRSWtabkNwREJhWS91RDNGdHh1amlo?=
 =?utf-8?B?ZExCMk9CZGl4T2wrL05aRmtqNGxhUG1va3F6czdxbmtpLzdqdEFzbkF0bjdU?=
 =?utf-8?B?Q0IyZFBJTk1yYTQzNHBZSytqYUxTbGFOcmsvSThjczVVUzl5RzlZMXh6RG9S?=
 =?utf-8?B?ZTNoUzl1Uk9qRzUyVlB4THdyYm9vRnp0K3UwcXR1dzFUNjdabkYvNm5lYldn?=
 =?utf-8?B?T1oyQUNQSHZWYnkxR2hZeEpreS95TXhGV2ZCK0hSc1BtRHNBTDBUK0ZneXBW?=
 =?utf-8?B?SGdJeDBXZmo5dW1IWCt3VjBKNlhGNUFYeEJPWHF3NDdUMTNEU2xyeVcrNGxi?=
 =?utf-8?B?UjBlY2d3YWJDS1NaZ0dMYWtjZHdUL3JwTXNFZ0VhaHduOFdwam1LL3ZzN1l3?=
 =?utf-8?B?M3J6a2F0WVVvc0U3T1hDblVON1FaanFUcEhQbDVpS0xUL0ZpNGNSeVM3NGpQ?=
 =?utf-8?B?WDZ1Z01QSjFiRFlvMWViV2RyVWFRb1pSQ0tSMk8vdEwveS90OWRheTluWXlp?=
 =?utf-8?B?QWV5TGh6N1h3K041SUdlYUJZbC9KdG9wanpxUlNLNFB5THNLSFRNQzBxKzdD?=
 =?utf-8?B?MmNxTnUxeER5YU9oWWtYVGVBeVlTdThzcElEZkt4RC9TNDU0OFZDK1QvamNB?=
 =?utf-8?B?aElVdjcrbCtDRVB3RHUvSTUyOHFpYS95ZVd1eWVCdHFGcCtzbkdWNmdkZjVH?=
 =?utf-8?B?UytUSjl4a3pVMHlNeGRCNnpMWlJCVFhiaVU4eVFQYldwOXBmempPMVlESUFY?=
 =?utf-8?B?dTlCVTNjSktraHBmbUdtZ2g0RklPYytNOHZTaUdVSEFEak5rZVZhUE1OYkg2?=
 =?utf-8?B?dkpFY01yeFNzdnQ4RmpPTzZkQ3g0ZTV1WS96VFd3TjI3MTdzZUdXd1RJT2pE?=
 =?utf-8?B?ZWNrMld1YUZoQ1FBL1BoalVsRUJFRmN0MG4ySVRDdUE1K09TTTFoc2pkcm84?=
 =?utf-8?B?T29qQlRERjlIUHp0NTJjZUJxNGRzT052ZUNKQ1RlZ1IxVmplOVhXUnY1NWVp?=
 =?utf-8?B?bEM5VXJ1Zlpmc1pVM0x0YWFrM05sUE1KSGFFTER2MEhDRVAwV3c3bFV3WTlB?=
 =?utf-8?B?L0hEYmkyWXRwSjdLYmJDUnlDN1B1R1RFdTl3dDFLeGx5WE9JZEowLytvdkxj?=
 =?utf-8?B?TnJDMGt6NWVMTmYyMC8xUUZlaEJVdTJVRXJxK1NBK0ZZUVdCajRxb1JaVXQ3?=
 =?utf-8?B?R3MvWGpqYW5WejhBYk96SHVocE5EOGg2K0dTK2c4THNsNGRhdEN4WGxKeFBY?=
 =?utf-8?B?TVA5ZjJEZHR4RUUzc0ZHamhITk1BWThHMy8rajNtam5wQk1XMVRtYnlqY25k?=
 =?utf-8?B?S2pVZWZFWHpZUFIwUnZUWUlaRnVZcGxCdmxnVjArbWNvTjl6RldYSXB5YVVw?=
 =?utf-8?B?VkI0UmN4cnNoRGVEZzFxS3IwY2RMay93b2tNZzdYVjBiUllwR1FJTWtGR005?=
 =?utf-8?B?YmZ2ZDZQVzFPNEJIa2xHOGowMEdyOHI5K0hJVzA2cHNTT3Jtd0lNSk55UmVI?=
 =?utf-8?B?VG9jMHBxL3FyK3dRMGo2cHlXaHJaT3UzTktWbVh6dzFyU2p6REc4aGw5YWhn?=
 =?utf-8?B?YXQxWTExRFFyNkJaM0pRcDBwZ1RNaFVMOUE4ckR3cWNwQnNTYitwSmFvbHdZ?=
 =?utf-8?B?Y1dBUUM2TXRTRmZRL2VzMDh2S0JKeGpSSk44a2o5SzFCSzVuVE1talFpV2hK?=
 =?utf-8?B?dGsxRWY2blN1aFBXR0Exc3p3VGNPUzJPblA3NGNJRVB4NC8rTzEvZENPTk9H?=
 =?utf-8?B?eVpjOHQ4RXd4TUVHdmk4STdGQW1VM1hjT3U2c1FTYTRLakc1anpFRzVCcUNn?=
 =?utf-8?B?Ly9FK0paZmR5MHdkenZtSWE0ak4zUStnbHZ1TStuV1c5S284QmEwZXVWL0Jo?=
 =?utf-8?B?R2ZtWTIrWDhtVkl1MjRHZUREaXNPTkFTcGYxcWk3RmxqR0lnUzRjSGhQVHhT?=
 =?utf-8?B?UHMzYTdYZE11UlZNd1l0TEJzZ2Vic0VKMXkxQnQ0NWsycm5WaVVwZlNiOXVI?=
 =?utf-8?B?VDI5VFJYOW1HUTExN1RjeDluSXBZVjlSRnowdnNic1o0UFBYbm05TEV4RkhF?=
 =?utf-8?B?d2o5MldMK1FvRTc2WlpQQ3k2T2oyTExaczUyNDhGUkZOa1ZkWkwyclBjbnhG?=
 =?utf-8?B?andTNzlNaWExeFhneWtNcXU2YnNGTXcvZmJwRFhBQ2oxUnZMK0xkK3dsWExD?=
 =?utf-8?B?RXh6VWVFM0ZSdjZvNkFscSttN1hJVHZMRndQVUlrdlVwOTZOVm5wOTUvQlF2?=
 =?utf-8?B?WUgvUXVCM0VIQ1YzWFR6Slp3QUx5Z2F0M3NBSUN4ZStmNGVwcEN4ZGkvSVp5?=
 =?utf-8?Q?PIPa4+2DZF9XnkVU=3D?=
X-Exchange-RoutingPolicyChecked: iK9cJlW1W5aNaZ0Codnp5H4aYljQl1zDln5Tu9KjsmDOqqEPSfZ8SKLn//P845qVhNpE9e40wxrvQyqmH9xhHalr5G8aTxf+43KDqioUNB9qGmzhIUkYs7iuFmU1wRM4JsN/d1bdEoOaEaIPh1tmBQJt5VMmN+JD+Cdr2iH2dXxKS438fJLyLl3PFxUaOSTEk59TxDZ99/slXrXyP0XnhfXARvaWN3wpWzM2DdQedFObaHD9crWZyoyfhbHBC3DWNITz2USuwdbVj3g/wzu21cftR8I0NJBAf6EQg8ZNivSk0dCD/mrOG5z8UwGd/UqvJAy04uPtPoPyFzeUnqzL1A==
X-MS-Exchange-CrossTenant-Network-Message-Id: b4e9f772-2bce-4e95-fc3d-08df6661568f
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB533224.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 10:40:36.6688 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uIFY+AFTKmVsRTLWiyOt5Ird/3Ul/WeLYdd0+xSJogxhueMbXdMul1ZJ2MIe7Gw/5LXg6b+6D4R3ELi77z2xL7+lU85OGaKvVBnXkoqDIh4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8763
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/30/2026 4:05 PM, Nautiyal, Ankit K wrote:
>
> On 9/12/2026 2:37 AM, Swati Sharma wrote:
>> Helper function is added to force compressed BPP.


Please add more details here. The commit message should justify why the 
patch is needed.

Also, let's keep the imperative mood.


Regards,

Ankit

>>
>> v2: Rebase
>>
>> Signed-off-by: Swati Sharma <swati2.sharma@intel.com>
>> ---
>>   tests/intel/kms_dsc_helper.c | 10 ++++++++++
>>   tests/intel/kms_dsc_helper.h |  1 +
>>   2 files changed, 11 insertions(+)
>>
>> diff --git a/tests/intel/kms_dsc_helper.c b/tests/intel/kms_dsc_helper.c
>> index 9f581758f..50de12fe1 100644
>> --- a/tests/intel/kms_dsc_helper.c
>> +++ b/tests/intel/kms_dsc_helper.c
>> @@ -29,6 +29,16 @@ void force_dsc_enable_bpc(int drmfd, igt_output_t 
>> *output, int input_bpc)
>>       igt_assert_f(ret == 0, "forcing input dsc bpc debugfs_write 
>> failed\n");
>>   }
>>   +void force_dsc_enable_compressed_bpp(int drmfd, igt_output_t 
>> *output, float compressed_bpp)
>> +{
>> +    int ret;
>> +
>> +    igt_debug("Forcing compressed DSC BPP to %.2f on %s\n",
>
>
> Agree with Sowmiya, let's use %.4f in the debug print.
>
>
>> +          compressed_bpp, output->name);
>> +    ret = igt_force_dsc_enable_compressed_bpp(drmfd, output->name, 
>> compressed_bpp);
>
>
> I think the main helper introduced in patch#1 to write the debugfs 
> should be made similar to i915_dp_set_link_params(), which uses 
> connector_attr_set_debugfs() and igt_install_exit_handler().
>
> This function would then just call that helper.
>
> But we need to ensure that DSC is used here, only then does forcing 
> the link bpp mean forcing the compressed bpp.
>
> So perhaps force DSC here, or at least check that DSC is in the forced 
> state.
>
>
> Regards,
>
> Ankit
>
>
>> +    igt_assert_f(ret == 0, "forcing compressed dsc bpp debugfs_write 
>> failed\n");
>> +}
>> +
>>   void save_force_dsc_en(int drmfd, igt_output_t *output)
>>   {
>>       force_dsc_en_orig =
>> diff --git a/tests/intel/kms_dsc_helper.h b/tests/intel/kms_dsc_helper.h
>> index 542fe46de..ba616468e 100644
>> --- a/tests/intel/kms_dsc_helper.h
>> +++ b/tests/intel/kms_dsc_helper.h
>> @@ -24,6 +24,7 @@
>>     void force_dsc_enable(int drmfd, igt_output_t *output);
>>   void force_dsc_enable_bpc(int drmfd, igt_output_t *output, int 
>> input_bpc);
>> +void force_dsc_enable_compressed_bpp(int drmfd, igt_output_t 
>> *output, float compressed_bpp);
>>   void save_force_dsc_en(int drmfd, igt_output_t *output);
>>   void restore_force_dsc_en(void);
>>   void kms_dsc_exit_handler(int sig);
