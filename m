Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487D8606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 08:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nFGioSc4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E819210FFEF;
	Thu,  3 Dec 2026 08:56:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DD9911201C
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 08:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796288119; x=1827824119;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=bVcRVBzXX1eZ5Mw1IHrEhA1QNkaJ/rZM/aA8HnwU/gE=;
 b=nFGioSc4JZlkdguoY43+efdhO9Tw8LABnFtIx02LtxazVikdS294pZdD
 y92VuNYpHlx4w61lLAxSXTGvIa0rPEurZkBpFyXZtkYlwz06b65cxInG4
 aFEwIr3B5FsM1dwrxHx6B6qGYpUGa65ZqBt4IlU+hB3ABJtI+WEaraetb
 CvRRqxmZD5JmYVI3L8DyJP/FID7KXHrRWaJETYwoqEJkhtYa2dwxN3KkU
 xuGjst3n5ml8/AGiAu6QfJrRaof30SuDmZBup36tAtVySr1JazTkRHN52
 Rv15h9apvX/a8U/L0ItmQJBgZBDMjgMl+QoVeps6Udh3YeJ2TEEUTM52/ Q==;
X-CSE-ConnectionGUID: 9H6+OPlAT2qOgD35m0R3hA==
X-CSE-MsgGUID: 9icxhw4fSDm6fSAFizjTyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5242300"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5242300"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 00:55:19 -0800
X-CSE-ConnectionGUID: eyWpU5knQ+a6JY2CX7W7Ow==
X-CSE-MsgGUID: xTvg1HJuTri+ddida0ridQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13562185"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 00:55:19 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:55:18 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 00:55:18 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.0) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:55:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qRW6LKupf9bzJtDuWVWEar8WRCD3jhLy+ErhlftCmUxdAmIvKoLc9fWqZrpT/MLMRcXV7FvkrvWonQBATPMi6THtusgPZI2jzALihNJ+yIjN9lURyk0BCHDJ6/Kc+ZDPjwxASmdMEFK4D/TwW9ltVqza50tmecCflWdF8KkoHbx9GePM871wx3s3jmzJ6mAMOJTncwgc1aEeyEqlyQsw+Z6tMEqV46GjG8vvFUUNpFqRAtBjNbljiiBaAEx9EI5wVYPVb2uJzHq5kYdfW7cZ5iLfwBF0RMWosMwF4ehq+2tP5oP3JZks2d3O/GQQGlzm2G058qjZNjsGALj+gdYrQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bVcRVBzXX1eZ5Mw1IHrEhA1QNkaJ/rZM/aA8HnwU/gE=;
 b=FT2lucgn3fkI2K8vDMa8I0vQhi6Nz56zw1vXR/T86FpzdbovAVqZc1cc7tFZeK1XPoX7T/fIvXVyt/8q3DuGoBnx88+kkfauKdOvGmanlOf4bCBdzIRSeFbOhH3grjydFBetonaaB498iDQN245aFo+3J2FiUPfTQKcc26vzpp1iUbVxjGfUxpN7gpf/7D+S3b9oMkZh2JsgSL/kq8MZbnSqOQI43Befzz4cpm1b7reAjlaI9lC3qEW2b/4MwPzqzOFWvp18RrUptH4IGX+2waQlhOqr5IRGBqniQ/eItdWvLVZ6iECdnHqcjjYFdg45cteSMVfoHus7Cdc/dpbzrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB569431.namprd11.prod.outlook.com
 (2603:10b6:806:53f::5) by DS6PR11MB203949.namprd11.prod.outlook.com
 (2603:10b6:8:49a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 08:55:15 +0000
Received: from SA3PR11MB569431.namprd11.prod.outlook.com
 ([fe80::36f0:fe31:ac43:ae77]) by SA3PR11MB569431.namprd11.prod.outlook.com
 ([fe80::36f0:fe31:ac43:ae77%2]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:55:15 +0000
Message-ID: <11bec77d-38b3-410f-ae8e-ce28f46b0bfd@intel.com>
Date: Thu, 3 Dec 2026 14:25:08 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t v9 6/6] tests/intel: Add oversubscribe concurrent
 bind stress subtest
To: Sobin Thomas <sobin.thomas@intel.com>, <igt-dev@lists.freedesktop.org>,
 <priyanka.dandamudi@intel.com>
CC: <matthew.brost@intel.com>, <kamil.konieczny@intel.com>
References: <20261202041809.713401-1-sobin.thomas@intel.com>
 <20261202041809.713401-7-sobin.thomas@intel.com>
Content-Language: en-US
From: "Sharma, Nishit" <nishit.sharma@intel.com>
In-Reply-To: <20261202041809.713401-7-sobin.thomas@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0324.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:222::19) To SA3PR11MB569431.namprd11.prod.outlook.com
 (2603:10b6:806:53f::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB569431:EE_|DS6PR11MB203949:EE_
X-MS-Office365-Filtering-Correlation-Id: 4842e0df-eb9b-489d-939d-08df511b259b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|5023799004|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261102123227099003|261021123027099003|261021135927099003|261021121427099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 1IAv0OpMw5tJCuaA+S5TEoXxKKmEoS7xPLa661LzwizCukG3e/yJceReMot/w4uDuMcEaBS+kSnuaNJOzquPEnE3yRA/AvkA46VkIR8XuhMnlA1RRNydQltG+2iZIWuwaitUivi60TyZ28/5NI2EYCuRpUCVlEIj8OUykmsFj1qiX738mHN4TDhxQbId0xz+J1lVJ7pP9cbDb5VnqngpZ9/leZuOSfcVr+8fbfCwTOlp/SFDYlTsCAChiYu4kblM6kpQCf5hfDRgoosREQZYoldsFMEcW46ATZUvUw6Vc33qzp1IVKchYLq6aRbJLgKS2YyRCrIbZOYNU2Qcbm+K09x8w7x8jJz2VkwbIdpUtTxuTC2Kt6vsLHJytpS4eqaAbQX3+m5Ks1g9Wjmyx4ej18iKoXhwXhblH3ad7XX3vuM3k/w5H40WKR8Hvp/GkMpI9Y+UMfSDxrhycp2AutHSLkJSex0aZK1NgSAVFjYQq+4U79iRpHEXK8RSEtmV63iO4qGU161WGsvlqh64aRvQhOrNR32H9uVMcLc4wQBboQ+kRcLVqYlXHyDFWafkS1SxGkPgP3WBpZTKKfn4rpOh4Evxv+KQWzX/KXTi8+juscdzNDFyRXST1kWZK61FzEcq2ZAqKYYJ9Y3vSAxCb0XZMDEMp/2rksRP8URk6WbfKMo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR11MB569431.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021135927099003)(261021121427099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d0VWOWRJTFN3MU9xMUtkYlliOGFFN2YyVjgweDc2SlR6aG9nNFYra29BNmh6?=
 =?utf-8?B?eXZwdHlyK0hjblpoWVZWYkRiT0hyTis0OHhrR2dKLzI1RTBORk1DRmNrV3ZM?=
 =?utf-8?B?TzI5UmtiN3ZXR3NaZTFHeFIyUmpHZm5BRE4xcHNteGRTdXQyUUxSSmxDTHE4?=
 =?utf-8?B?eUllNGJiMFNEYWtVL0MzSCtGRW4vMVFzekZ0S01yN1VRZWttUFJISVE5NmMv?=
 =?utf-8?B?cEZxZlBTcHJTdGpNSUtVRzJZdGR0NGFZMDlKVm04aDg4M0JuMVp5MUF6ZHRO?=
 =?utf-8?B?akExeEJrWHluMlB6WWJvMUtIK1RtRlJTdnM3QlpwdGt0Z3N2Y2lRbWloT21R?=
 =?utf-8?B?RXlNc0dlSmYzVDRQQVc0YitITExCdDFzdXJEWk5iVjloNG8yY21CcmQrcFdN?=
 =?utf-8?B?NDd5M0FPUTNqL1hDWmNPaC8vL1FBeDkvWitBbysvaXNMR2ZzK2dLZmhiaVhX?=
 =?utf-8?B?ZURlTnlscGxjMk9MYzlzK2FMc2xJdU5FdFA0V3VrejZVbUNxTFh6ZnVORFF4?=
 =?utf-8?B?ZHRyRU8zcVV3c2hlSW5MNzlIVkJOSm9QOEI5L2R4MWpQRmR2RFJBQldXY05E?=
 =?utf-8?B?ODlyYXZBVXQ1QTdGS1J6bjRNdmJBYVJiOS9wR1NZZkpjS21KWUpnSmZ0dm1B?=
 =?utf-8?B?RzRRbmhJNEtRdWdmV0pwVjZ0Q010eHJQTkpNNXZTWWhEamtlTk5HcGJlZkl2?=
 =?utf-8?B?d3cyS1FaSXhOa01FeWRKV1o1WUZpRUlZbTROSGNISjVFTEdENmlTSTErRDdG?=
 =?utf-8?B?NHR0eGZxbmYxcUFvcEFuV0FOdHZlejNXWit3QkhIOXhiVnFTTGh3dWtJTlA4?=
 =?utf-8?B?MVpmM0lGUHFOcDFlaCtzRXBqTkh1L0pGOCtQMUprVEorakIvTnVLTWpYbjAr?=
 =?utf-8?B?aGR3WWtKeGlvdTJyU0IyV1J1U3lZYUF6NzB2NnMzTGhNb09YWEg5V0xLNVpR?=
 =?utf-8?B?ZkJBOUdGZ0UwbHl2MWpkVEc0eDBPdkFkUHpRREVVemg2cWNUMmk4Q2FmcUJV?=
 =?utf-8?B?RFErYmdzenJYdDhvZ3BlUityUXJ6ZzFZSjdqdG5DdkpYV3RzQ3c3YmZWNUll?=
 =?utf-8?B?ZDBha3BpMDAzbWJwRDhUZUhPY2g3Y2ErUlVDeTFhZzVuLzBLcmpnY3pFQ2tJ?=
 =?utf-8?B?djV5dTNOZHBMVnNBSkxUQ2NGOXBFbjZHVmtvd3R1ZkFTdjNnYTY0NDRpQUdv?=
 =?utf-8?B?MDk3VERoMWJwaFcxcFovQUNRcVVka3JxREkveDdUVEkyL3ltUzM1WlM1RStV?=
 =?utf-8?B?VFRtcnJJcjhNQ2o0d0s1aTdLZHJhYzdJTlFzM3YyZ250K2Z3OTJPaXV4Q3p1?=
 =?utf-8?B?U01oNFRPVkhGaWtiN2Z6NU03ekRBbjdHODN0Q01SdzZxWmdyUzlQMDN0cFZK?=
 =?utf-8?B?TTEyZ1FWM0llQ1JRdGdzNmo1QXArVzNxWSt5TkcwV29nYWlibk9Ma21XUE9s?=
 =?utf-8?B?dG9DVUc0OFZCdTc4NUtMV2Q1ZlZuRTFHeDVZcG00NzUvTENJQmNXQjVCVnpz?=
 =?utf-8?B?QlQzL1hMOVVuQjlZczZvdGNhNjRaZGlibXY2T1BGYS91NTY2RytGK3d5TkJI?=
 =?utf-8?B?ZDdYckQ3ZHhUam5oUzE2RmdqcXJ2WWw1WDBjT3ltSVdlTXdiUUdpVnMxa21i?=
 =?utf-8?B?Nms0elpBYndCNGsrRUNSVnZUQTB1bnVPaXZVMlhjcTRFeDRzUmtRbjNFTlN2?=
 =?utf-8?B?cCs4TnI2WjM1MkhLR09RWktlVzgweXplMnkreEV3UFFNRTZJZllNMXdpY2xK?=
 =?utf-8?B?S01iSDh4TUR4cjhBYm9SV0VFTjR5aGoxOURTU0RwUjcvbGRYVkR0cXdBczRk?=
 =?utf-8?B?QWt5WjI5VENSVCtnQk04bWJMZ01xQWYxSU01enZBSjBQZ1o3TC9aRUpTYzM4?=
 =?utf-8?B?OUZLekNKYWRTQ1l3eHJWZVY1b3RITHUyVWJ2cng1Qnp1bCtGUzZWc3Qxa1U5?=
 =?utf-8?B?cGRxWThGREtlT1cwdHRQcFBNMkFKRTRBZVFMMFllTHVub1UzT3FQUmlrSTU1?=
 =?utf-8?B?NXBqR3JwRTBUQ0pYTFE2K1N0UWZhU3cwNWFDYk9Yb0pKN1l4RHh3bThLSklu?=
 =?utf-8?B?TDRFUWhSaXZXQ1BVK1BsMWRYRC9ZNlhDeWQvQSt4cGNiVTVHbWhtK2xOaXIv?=
 =?utf-8?B?ZGxUbEZFbTV0VzhDdi9vU2ZUSFYwakU3eHRsdkpPU25ObGRSUkJrV2xmcTBJ?=
 =?utf-8?B?QmQwY1MvN1crV0FFT1Q2RU9YdC9pQ09JZis4djJHcFVZMTNVcXBRTk9ITUJx?=
 =?utf-8?B?S25KYjdTdlFNRk9Ydk1zOENMSFdncWl3d0pLU250M0xlbHlrUWNBUm1rZFpy?=
 =?utf-8?B?dlROdGh2SmZQdWZLY1p6WkhPdVZUZFczYmQrbUprcVZwR1J0TUU5UT09?=
X-Exchange-RoutingPolicyChecked: id1x2vNjJjeXYv9dZ77QtbrKn9aV++JL50pAZdSYyQeS3Lh9JrG/9mrf7wi3idEHMgdnrWgD/wicAuYAVQom2Vgny4r6EMnKzVvTNAGrcZI46wetG4F9OTfvAquRWeYqaEELtGr96ZKWps1tYcGOh3FXug3iy8S7uFDCs1x26J+Y8qaEmXp7Pj7aIoDagftKS/trDVnWGZ9b0eexdQ+Hb7NpIRlDkotJNC6RdNdkO9dEWt3IIooaza9Eb+gldzW9PzWnaLX21v52yuWPGI+aOknFAsPoioQyr58cj0SSUQfKSi1gI/tfXr4krLElirHKosYNrGzs2lhb1nXZy1yi5A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4842e0df-eb9b-489d-939d-08df511b259b
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB569431.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:55:15.0068 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yw3bQIDTbm21TrHykeX6Mzs464bYBdeaiEHkr8o41YCpVb3pcsyusW2m0l5l+Cqd5aB64RRhVQXZbX593bAQPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB203949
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


On 12/2/2026 9:48 AM, Sobin Thomas wrote:
> Add test for oversubscribing VRAM in multi process environment that
> creates VM, bind large BOs and submit workloads nearly simultaneously.
>
> Previous coverage lacked a scenario combining multi-process bind
> with VRAM oversubscription. This generates memory pressure with
> multi-process VM Bind activity and concurrent submission, exercising
> the bind pipeline under eviction pressure.
>
> v7:
> - Added  skipped and late_skipped variable to track process at bind and
>    rendezvous path.
> - Replaced gem_close with cleanup_bo_resources.
>
> v8:
> - Added check to get the Copy engine  (Nishit)
> - Modified the verification strategy to use bind
>    by write and read VMs (Nishit)
>
> v9:
> - Fortified the test adding the tags (Nishit)
> - Replace __xe_bo_create_caching with create_bo to
>    handle errno.
>
> Signed-off-by: Sobin Thomas <sobin.thomas@intel.com>
> ---
>   tests/intel/xe_bo_alloc.c | 678 +++++++++++++++++++++++++++++++++++++-
>   1 file changed, 673 insertions(+), 5 deletions(-)
>
> diff --git a/tests/intel/xe_bo_alloc.c b/tests/intel/xe_bo_alloc.c
> index bb87c20fd..50894dbd2 100644
> --- a/tests/intel/xe_bo_alloc.c
> +++ b/tests/intel/xe_bo_alloc.c
> @@ -16,6 +16,8 @@
>   #include <fcntl.h>
>   #include <sys/mman.h>
>   #include <pthread.h>
> +#include <time.h>
> +#include <unistd.h>
>   
>   #include "igt.h"
>   
> @@ -33,6 +35,20 @@
>   #define N_BOS_PER_BIND	10
>   #define GB(x) (1024ULL * 1024ULL * 1024ULL * (x))
>   #define THREAD_VA_STRIDE GB(1)
> +#define MIN_BUFS_PER_PROC 2
> +
> +#define USER_FENCE_VALUE 0xdeadbeefdeadbeefull
> +#define BO_STORE_VALUE(tag, child, idx) \
> +	(((uint32_t)(tag) << 24) | (((uint32_t)(child) & 0xff) << 16) | \
> +	 ((uint32_t)(idx) & 0xffff))
> +
> +#define TIMEOUT_NS (30ULL * 1000000000ULL)
> +#define MAX_SRAM_TEST_SIZE GB(32)
> +#define MAX_PROCS 20
> +
> +#define EXEC_BATCH_ADDR        0x300000ULL
> +#define EXEC_UFENCE_ADDR       0x400000ULL
> +#define STRESS_BIND_ADDR       0x40000000ULL
>   
>   /**
>    * SUBTEST: all-sizes-once
> @@ -93,11 +109,55 @@
>    * each engine, one thread per engine, leaving the binding in place, with
>    * bind address unaligned to BO size.
>    * Test category: stress test
> + *
> + * SUBTEST: vm-oversubscribe-concurrent-bind
> + * Description: Oversubscribe VRAM by concurrently binding arrays of deferred-backed
> + * BOs from multiple processes, then validate successful binds with an exec
> + * Test category: stress test
>    */
>   
>   #define N_ALLOC_SIZES	256
>   static uint64_t *alloc_sizes;
>   
> +struct gem_bo {
> +	uint32_t handle;
> +	uint64_t size;
> +	uint32_t *ptr;
> +	uint64_t addr;
> +};
> +
> +struct xe_oversubscribe_ctx {
> +	uint32_t vm_id;
> +	uint32_t exec_queue_id;
> +};
> +
> +struct mem_bind_sync {
> +	struct gem_bo *bufs;
> +	int n_bufs;
> +	uint64_t *binds_ufence;
> +};
> +
> +struct process_data {
> +	pthread_mutex_t mutex;
> +	pthread_cond_t cond;
> +	int ready;
> +	int skipped;
> +	int late_skipped;
> +	int fault_count;
> +	int child_completed;
> +	int bind_oom_vram;
> +	int bind_oom_sram;
> +	uint64_t vram_bind_bytes;
> +	bool go;
> +	bool abort;
> +};
> +
> +enum rendezvous_result {
> +	RENDEZVOUS_READY,
> +	RENDEZVOUS_LATE,
> +	RENDEZVOUS_ABORTED,
> +};
> +
>   /*
>    * Data-driven subtest matrix.
>    *
> @@ -108,6 +168,7 @@ enum test_type {
>   	TYPE_RANDOM_SIZE,
>   	TYPE_ARRAY_BIND,
>   	TYPE_THREAD,
> +	TYPE_OVERSUBSCRIBE,
>   };
>   
>   struct test_case {
> @@ -123,6 +184,15 @@ struct bo_group {
>   	int n_bos;
>   };
>   
> +struct oversubscribe_params {
> +	int n_proc;
> +	int n_vram_bufs;
> +	int n_sram_bufs;
> +	uint64_t vram_size;
> +	uint64_t sram_size;
> +	uint64_t total_vram_demand;
> +};
> +
>   #define LEAK_BINDING		(0x1 << 0)
>   #define LEAK_BO			(0x1 << 1)
>   #define EVICT			(0x1 << 2)
> @@ -226,6 +296,599 @@ static void bo_alloc_reserve_va(struct bo_alloc *b, uint32_t flags, uint64_t va_
>   	igt_assert_eq_u64(b->gpu_va % align, 0);
>   }
>   
> +static void init_pdata(struct process_data *pdata)
> +{
> +	pthread_mutexattr_t mattr;
> +	pthread_condattr_t cattr;
> +
> +	pthread_mutexattr_init(&mattr);
> +	igt_assert_eq(pthread_mutexattr_setpshared(&mattr, PTHREAD_PROCESS_SHARED), 0);
> +	igt_assert_eq(pthread_mutexattr_setrobust(&mattr, PTHREAD_MUTEX_ROBUST), 0);
> +	igt_assert_eq(pthread_mutex_init(&pdata->mutex, &mattr), 0);
> +	pthread_mutexattr_destroy(&mattr);
> +
> +	pthread_condattr_init(&cattr);
> +	igt_assert_eq(pthread_condattr_setpshared(&cattr, PTHREAD_PROCESS_SHARED), 0);
> +	igt_assert_eq(pthread_condattr_setclock(&cattr, CLOCK_MONOTONIC), 0);
> +	igt_assert_eq(pthread_cond_init(&pdata->cond, &cattr), 0);
> +	pthread_condattr_destroy(&cattr);
> +	pdata->ready = 0;
> +	pdata->skipped = 0;
> +	pdata->late_skipped = 0;
> +	pdata->child_completed = 0;
> +	pdata->fault_count = 0;
> +	pdata->bind_oom_vram = 0;
> +	pdata->bind_oom_sram = 0;
> +	pdata->vram_bind_bytes = 0;
> +	pdata->go = false;
> +	pdata->abort = false;
> +}
> +
> +/*
> + * EOWNERDEAD means the previous owner died holding the robust mutex;
> + * mark it consistent so this process can continue.
> + */
> +static void pdata_lock(struct process_data *pdata)
> +{
> +	int ret = pthread_mutex_lock(&pdata->mutex);
> +
> +	if (ret == EOWNERDEAD)
> +		igt_assert_eq(pthread_mutex_consistent(&pdata->mutex), 0);
> +	else
> +		igt_assert_eq(ret, 0);
> +}
> +
> +static enum rendezvous_result process_ready_and_wait(struct process_data *pdata)
> +{
> +	struct timespec timeout;
> +	enum rendezvous_result result;
> +	int ret;
> +
> +	pdata_lock(pdata);
> +	if (pdata->abort) {
> +		pthread_mutex_unlock(&pdata->mutex);
> +		return RENDEZVOUS_ABORTED;
> +	}
> +	/* Admission closes when the parent releases the ready group. */
> +	if (pdata->go) {
> +		pdata->late_skipped++;
> +		pthread_mutex_unlock(&pdata->mutex);
> +		return RENDEZVOUS_LATE;
> +	}
> +	pdata->ready++;
> +	pthread_cond_broadcast(&pdata->cond);
> +	clock_gettime(CLOCK_MONOTONIC, &timeout);
> +	timeout.tv_sec += 2 * TIMEOUT_NS / NSEC_PER_SEC;
> +	/* Give the parent time to time out and release the rendezvous first. */
> +	while (!pdata->go && !pdata->abort) {
> +		ret = pthread_cond_timedwait(&pdata->cond, &pdata->mutex, &timeout);
> +		if (ret == EOWNERDEAD) {
> +			igt_assert_eq(pthread_mutex_consistent(&pdata->mutex), 0);
> +			continue;
> +		}
> +		if (ret == ETIMEDOUT) {
> +			pdata->abort = true;
> +			pthread_cond_broadcast(&pdata->cond);
> +			break;
> +		}
> +		igt_assert_eq(ret, 0);
> +	}
> +	result = pdata->abort ? RENDEZVOUS_ABORTED : RENDEZVOUS_READY;
> +	pthread_mutex_unlock(&pdata->mutex);
> +	return result;
> +}
> +
> +static void process_setup_failed(struct process_data *pdata, bool fault)
> +{
> +	pdata_lock(pdata);
> +	/* This will be incremented for all real error / OOM */
> +	pdata->skipped++;
> +	if (fault)
> +		pdata->fault_count++; /* Will be incremented for fault case */
> +	pthread_cond_broadcast(&pdata->cond);
> +	pthread_mutex_unlock(&pdata->mutex);
> +}
> +
> +static void release_ready_processes(struct process_data *pdata, int n_proc)
> +{
> +	struct timespec timeout;
> +	int ret;
> +
> +	pdata_lock(pdata);
> +
> +	clock_gettime(CLOCK_MONOTONIC, &timeout);
> +	timeout.tv_sec += TIMEOUT_NS / NSEC_PER_SEC;
> +	/*
> +	 * Wait until all children have either reached VM Bind rendezvous
> +	 * Or, failed setup and exited the test path.
> +	 */
> +	while (!pdata->abort && (pdata->ready + pdata->skipped < n_proc)) {
> +		ret = pthread_cond_timedwait(&pdata->cond, &pdata->mutex, &timeout);
> +		if (ret == EOWNERDEAD) {
> +			igt_assert_eq(pthread_mutex_consistent(&pdata->mutex), 0);
> +			continue; /* re-check loop condition */
> +		} else if (ret == ETIMEDOUT) {
> +			igt_warn("Rendezvous timeout: Continuing with %d of %d children: (skipped=%d)\n",
> +				 pdata->ready, n_proc, pdata->skipped);
> +			break;
> +		}
> +		igt_assert_eq(ret, 0);
> +	}
> +
> +	/* Release every successful child into VM_Bind at same time */
> +	pdata->go = true;
> +	pthread_cond_broadcast(&pdata->cond);
> +	pthread_mutex_unlock(&pdata->mutex);
> +}
> +
> +static void create_exec_queue(int fd, struct xe_oversubscribe_ctx *ctx,
> +			      struct drm_xe_engine_class_instance *eci)
> +{
> +	ctx->exec_queue_id = xe_exec_queue_create(fd, ctx->vm_id, eci, 0);
> +}
> +
> +static uint64_t *
> +vm_bind_bo_batch(int fd, struct xe_oversubscribe_ctx *ctx, struct gem_bo *bos, int n_bufs,
> +		 int *out_err)
> +{
> +	uint64_t *ufence;
> +	struct drm_xe_sync bind_sync;
> +	struct drm_xe_vm_bind_op *binds;
> +	int i;
> +
> +	binds = calloc(n_bufs, sizeof(*binds));
> +	igt_assert(binds);
> +
> +	ufence = calloc(1, sizeof(*ufence));
> +	igt_assert(ufence);
> +	bind_sync = (struct drm_xe_sync) {
> +		.type = DRM_XE_SYNC_TYPE_USER_FENCE,
> +		.flags = DRM_XE_SYNC_FLAG_SIGNAL,
> +		.addr = to_user_pointer(ufence),
> +		.timeline_value = 1,
> +	};
> +
> +	for (i = 0; i < n_bufs; i++) {
> +		binds[i] = (struct drm_xe_vm_bind_op) {
> +			.obj = bos[i].handle,
> +			.range = bos[i].size,
> +			.addr = bos[i].addr,
> +			.op = DRM_XE_VM_BIND_OP_MAP,
> +		};
> +	}
> +	*out_err = __xe_vm_bind_array(fd, ctx->vm_id, 0, binds, n_bufs, &bind_sync, 1);
> +	free(binds);
> +	return ufence;
> +}
> +
> +/*
> + * Returns true if the binds succeeded or there was nothing to bind,
> + * false on ENOMEM/ENOBUFS/ENOSPC, expected for VRAM/SRAM under
> + * oversubscription.
> + */
> +static bool bind_bos(int fd, struct xe_oversubscribe_ctx *ctx,
> +		     struct mem_bind_sync *bind, const char *mem_type, int child)
> +{
> +	int err = 0;
> +
> +	if (!bind->n_bufs)
> +		return true;
> +
> +	bind->binds_ufence = vm_bind_bo_batch(fd, ctx, bind->bufs, bind->n_bufs, &err);
> +
> +	if (err == -ENOMEM || err == -ENOBUFS || err == -ENOSPC) {
> +		igt_info("Child %d: %s bind failed with expected OOM (%s), skipping exec\n",
> +			 child, mem_type, strerror(-err));
> +		return false;
> +	}
> +	/* Assert for any other error value */
> +	igt_assert_f(!err, "Child %d: unexpected %s bind error: %d (%s)\n", child, mem_type, err,
> +		     strerror(-err));
> +
> +	xe_wait_ufence(fd, bind->binds_ufence, 1, 0, TIMEOUT_NS);
> +	return true;
> +}
> +
> +static void cleanup_bo_resources(int fd, struct gem_bo *bo)
> +{
> +	if (bo->ptr) {
> +		igt_assert_eq(munmap(bo->ptr, bo->size), 0);
> +		bo->ptr = NULL;
> +	}
> +	if (bo->handle)
> +		gem_close(fd, bo->handle);
> +}
> +
> +static int emit_bo_stores(uint32_t *batch, int pos, struct gem_bo *bufs, int n_bufs,
> +			  uint8_t tag, int child, int base)
> +{
> +	for (int i = 0; i < n_bufs; i++) {
> +		batch[pos++] = MI_STORE_DWORD_IMM_GEN4;
> +		batch[pos++] = lower_32_bits(bufs[i].addr);
> +		batch[pos++] = upper_32_bits(bufs[i].addr);
> +		batch[pos++] = BO_STORE_VALUE(tag, child, base + i);
> +	}
> +	return pos;
> +}
> +
> +static void verify_bo_stores(int fd, struct gem_bo *bufs, int n_bufs, uint8_t tag, int child,
> +			     int base)
> +{
> +	for (int i = 0; i < n_bufs; i++) {
> +		uint32_t expected = BO_STORE_VALUE(tag, child, base + i);
> +		uint32_t *map = xe_bo_map(fd, bufs[i].handle, 4096);
> +		uint32_t got;
> +
> +		got = map[0];
> +		munmap(map, 4096);
> +		igt_assert_f(got == expected,
> +			     "child %d BO %d (addr 0x%" PRIx64 "): got 0x%08x, expected 0x%08x\n",
> +			     child, base + i, bufs[i].addr, got, expected);
> +	}
> +}
> +
> +/*
> + * Non-asserting BO creation: returns 0 or -errno so the caller can treat
> + * ENOMEM/ENOSPC under memory pressure as an expected setup skip.
> + */
> +static int create_bo(int fd, uint32_t vm, struct gem_bo *bo, uint64_t size,
> +		     uint64_t addr, uint32_t placement, uint32_t create_flags,
> +		     bool map_now)
> +{
> +	bo->size = ALIGN(size, 4096);
> +	bo->handle = 0;
> +	bo->ptr = NULL;
> +	if (__xe_bo_create_caching(fd, vm, bo->size, placement, create_flags,
> +				   DRM_XE_GEM_CPU_CACHING_WC, &bo->handle))
> +		return -errno;
> +	bo->addr = addr;
> +	if (map_now)
> +		bo->ptr = xe_bo_map(fd, bo->handle, bo->size);
> +	return 0;
> +}
> +
> +static int create_test_bos(int fd, struct xe_oversubscribe_ctx *ctx,
> +			   struct mem_bind_sync *bind, uint32_t placement,
> +			   uint64_t *addr)
> +{
> +	const char *mem_type = (placement & vram_memory(fd, 0)) ? "VRAM" : "SRAM";
> +	uint32_t create_flags = (placement & vram_memory(fd, 0)) ?
> +				DRM_XE_GEM_CREATE_FLAG_DEFER_BACKING |
> +				DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM : 0;
> +	int ret;
> +
> +	for (int i = 0; i < bind->n_bufs; i++) {
> +		struct gem_bo *bo = &bind->bufs[i];
> +
> +		ret = create_bo(fd, ctx->vm_id, bo, GB(1), *addr, placement,
> +				create_flags, false);
> +		if (ret) {
> +			bind->n_bufs = i;
> +			if (ret == -ENOMEM || ret == -ENOSPC) {
> +				/* Continue on OOM, expected when oversubscribing the VM */
> +				igt_info("%s allocation failed at buffer %d (OOM)\n", mem_type, i);
> +				break;
> +			}
> +			/* We are returning as this is a fail scenario */
> +			igt_warn("%s allocation failed at buffer %d: %s\n",
> +				 mem_type, i, strerror(-ret));
> +			return ret;
> +		}
> +		bo->ptr = NULL;
> +		bo->addr = *addr;
> +		*addr += bo->size;
> +		igt_debug("%s buffer %d created at 0x%016" PRIx64 "\n", mem_type, i, bo->addr);
> +	}
> +	return 0;
> +}
> +
> +static void cleanup_sram_vram_objs(int fd, struct mem_bind_sync *vram_bind,
> +				   struct mem_bind_sync *sram_bind)
> +{
> +	for (int i = 0; i < vram_bind->n_bufs; i++)
> +		cleanup_bo_resources(fd, &vram_bind->bufs[i]);
> +	for (int i = 0; i < sram_bind->n_bufs; i++)
> +		cleanup_bo_resources(fd, &sram_bind->bufs[i]);
> +	free(vram_bind->bufs);
> +	free(sram_bind->bufs);
> +	if (vram_bind->binds_ufence)
> +		free(vram_bind->binds_ufence);
> +	if (sram_bind->binds_ufence)
> +		free(sram_bind->binds_ufence);
> +}
> +
> +static bool calc_oversubscribe_params(int fd, struct oversubscribe_params *p)
> +{
> +	uint64_t target_vram, target_sram;
> +	uint64_t total_vram_bufs, total_sram_bufs, max_by_mem;
> +
> +	p->vram_size = xe_visible_available_vram_size(fd, 0);
> +	p->sram_size = (uint64_t)igt_get_avail_ram_mb() << 20;
> +	/*
> +	 * Dynamically cap VRAM oversubscription so the overflow into system
> +	 * RAM stays within 25% of available RAM. Combined with the system
> +	 * RAM allocation target of up to 50%, this budgets at most 75% of
> +	 * available RAM, leaving at least 25% headroom. On small-VRAM
> +	 * platforms the 2x target fits within the cap and behavior is
> +	 * unchanged; on large-VRAM platforms (e.g. PVC) this reduces OOM risk.
> +	 */
> +
> +	target_vram = min(p->vram_size * 2, p->vram_size + p->sram_size / 4);
> +	target_sram = min_t(uint64_t, p->sram_size * 50 / 100,
> +			    MAX_SRAM_TEST_SIZE);
> +	total_vram_bufs = target_vram / GB(1);
> +	total_sram_bufs = target_sram / GB(1);
> +	max_by_mem = min(total_vram_bufs / MIN_BUFS_PER_PROC,
> +			 total_sram_bufs / MIN_BUFS_PER_PROC);
> +
> +	p->n_proc = min_t(int, max_by_mem, MAX_PROCS);
> +	/* Ensure we have minimum of 2 process */
> +	if (p->n_proc < 2) {
> +		igt_info("At least 2 processes are required for oversubscription.\n");
> +		return false;
> +	}
> +	p->n_vram_bufs = max_t(int, MIN_BUFS_PER_PROC, total_vram_bufs / p->n_proc);
> +	p->n_sram_bufs = max_t(int, MIN_BUFS_PER_PROC, total_sram_bufs / p->n_proc);
> +	p->total_vram_demand = (uint64_t)p->n_proc * p->n_vram_bufs * GB(1);
> +	return true;
> +}
> +
> +/*
> + * Create and bind the small BOs needed for the exec phase (batch, user
> + * fence). Done before the rendezvous, so a transient ENOMEM here is
> + * reported as a setup skip instead of killing the child after the
> + * large binds, when memory pressure is highest.
> + */
> +static int setup_exec_bos(int fd, uint32_t vm, int n_stores, struct gem_bo *batch_bo,
> +			  struct gem_bo *ufence_bo)
> +{
> +	struct gem_bo *bos[] = { batch_bo, ufence_bo };
> +	int ret;
> +
> +	ret = create_bo(fd, vm, batch_bo, n_stores * 4 * sizeof(uint32_t) + 4096,
> +			EXEC_BATCH_ADDR, system_memory(fd), 0, true);
> +	if (ret)
> +		return ret;
> +	ret = create_bo(fd, vm, ufence_bo, 4096, EXEC_UFENCE_ADDR,
> +			system_memory(fd), 0, true);
> +	if (ret)
> +		return ret;
> +
> +	memset(ufence_bo->ptr, 0, ufence_bo->size);
> +
> +	for (int i = 0; i < ARRAY_SIZE(bos); i++) {
> +		ret = __xe_vm_bind_lr_sync(fd, vm, bos[i]->handle, 0, bos[i]->addr,
> +					   bos[i]->size, 0);
> +		if (ret)
> +			return ret;
> +	}
> +	return 0;
> +}
> +
> +static void test_vm_oversubscribe_concurrent_bind(int fd)
> +{
> +	struct oversubscribe_params p;
> +	struct process_data *pdata;
> +	struct drm_xe_engine_class_instance eci;
> +	struct drm_xe_engine *engine;
> +	int fault_count, child_completed, bind_oom_vram, bind_oom_sram, skipped, late_skipped;
> +	uint64_t vram_bind_bytes;
> +	uint8_t run_tag;
> +	bool abort_stat;
> +
> +	igt_require_f(xe_has_vram(fd), "Test needs VRAM (discrete GPU)\n");
> +	engine = xe_find_engine_by_class(fd, DRM_XE_ENGINE_CLASS_COPY);
> +	igt_require_f(engine, "No Copy engine available\n");
> +	eci = engine->instance;
> +	igt_require_f(calc_oversubscribe_params(fd, &p),
> +		      "Not enough VRAM/RAM for oversubscription test\n");
> +	igt_debug("VRAM size: %" PRIu64 "MB, System RAM available: %" PRIu64 "MB\n",
> +		  p.vram_size >> 20, p.sram_size >> 20);
> +
> +	igt_debug("n_proc = %d\n", p.n_proc);
> +	igt_debug("VRAM: %" PRIu64 "GB\n", p.vram_size >> 30);
> +	igt_debug("VRAM demand: %" PRIu64 "MB (%.2fx oversubscription)\n",
> +		  p.total_vram_demand >> 20, (double)p.total_vram_demand / p.vram_size);
> +	igt_debug("Processes=%d VRAM_bufs=%d SRAM_bufs=%d\n", p.n_proc,
> +		  p.n_vram_bufs, p.n_sram_bufs);
> +
> +	/* Nonzero top bit keeps markers distinct from zero-filled BOs. */
> +	run_tag = 0x80 | ((getpid() ^ time(NULL)) & 0x7f);
> +	igt_debug("BO marker run tag: 0x%02x\n", run_tag);
> +
> +	pdata = mmap(NULL, sizeof(*pdata), PROT_READ | PROT_WRITE,
> +		     MAP_SHARED | MAP_ANONYMOUS, -1, 0);
> +	igt_assert(pdata != MAP_FAILED);
> +	init_pdata(pdata);
> +
> +	igt_fork(child, p.n_proc) {
> +		struct xe_oversubscribe_ctx ctx = {0};
> +		int ret, fd_c;
> +		int pos = 0;
> +		uint64_t addr = STRESS_BIND_ADDR;
> +		struct gem_bo batch_bo = {0};
> +		struct gem_bo *vram_bufs, *sram_bufs;
> +		struct mem_bind_sync vram_bind = {0};
> +		struct mem_bind_sync sram_bind = {0};
> +		struct drm_xe_sync batch_syncs[1];
> +		struct drm_xe_exec exec;
> +		struct gem_bo ufence_bo = {0};
> +
> +		vram_bufs = calloc(p.n_vram_bufs, sizeof(*vram_bufs));
> +		sram_bufs = calloc(p.n_sram_bufs, sizeof(*sram_bufs));
> +		igt_assert(vram_bufs && sram_bufs);
> +
> +		fd_c = drm_open_driver(DRIVER_XE);
> +
> +		ctx.vm_id = xe_vm_create(fd_c, DRM_XE_VM_CREATE_FLAG_LR_MODE, 0);
> +		create_exec_queue(fd_c, &ctx, &eci);
> +		vram_bind.bufs = vram_bufs;
> +		vram_bind.n_bufs = p.n_vram_bufs;
> +		sram_bind.bufs = sram_bufs;
> +		sram_bind.n_bufs = p.n_sram_bufs;
> +
> +		ret = create_test_bos(fd_c, &ctx, &vram_bind, vram_memory(fd_c, 0), &addr);
> +		if (ret) {
> +			igt_info("Child %d failed to create VRAM BOs\n", child);
> +			process_setup_failed(pdata, true);
> +			goto cleanup;
> +		}
> +
> +		ret = create_test_bos(fd_c, &ctx, &sram_bind, system_memory(fd_c), &addr);
> +		if (ret) {
> +			igt_info("Child %d failed to create SRAM BOs\n", child);
> +			process_setup_failed(pdata, true);
> +			goto cleanup;
> +		}
> +
> +		if (vram_bind.n_bufs < MIN_BUFS_PER_PROC ||
> +		    sram_bind.n_bufs < MIN_BUFS_PER_PROC) {
> +			/*
> +			 * Skipping test as we have not met condition of
> +			 * MIN_BUFS_PER_PROC. We will keep track in the
> +			 * pdata->skipped count.
> +			 */
> +			igt_info("Child %d skipping no BOs allocated; VRAM/SRAM unavailable\n",
> +				 child);
> +			process_setup_failed(pdata, false);
> +			goto cleanup;
> +		}
> +		ret = setup_exec_bos(fd_c, ctx.vm_id, vram_bind.n_bufs + sram_bind.n_bufs,
> +				     &batch_bo, &ufence_bo);
> +		if (ret) {
> +			bool oom = ret == -ENOMEM || ret == -ENOSPC;
> +
> +			if (oom)
> +				igt_info("Exec BO setup hit OOM (%s), skipping\n",
> +					 strerror(-ret));
> +			else
> +				igt_warn("Exec BO setup failed: %s\n", strerror(-ret));
> +			process_setup_failed(pdata, !oom);
> +			goto cleanup;
> +		}
> +
> +		/*
> +		 * All allocations are complete. Report Ready and wait until every
> +		 * child has either reached this point or reported a setup failure,
> +		 * or the parent times out and releases the ready group.
> +		 */
> +
> +		switch (process_ready_and_wait(pdata)) {
> +		case RENDEZVOUS_LATE:
> +			igt_info("Child %d missed rendezvous release, skipping bind + exec\n",
> +				 child);
> +			goto cleanup;
> +		case RENDEZVOUS_ABORTED:
> +			igt_info("Child %d, rendezvous aborted/timed out, skipping bind + exec\n",
> +				 child);
> +			process_setup_failed(pdata, true);
> +			goto cleanup;
> +		case RENDEZVOUS_READY:
> +			break;
> +		}
> +
> +		pdata_lock(pdata);
> +		pdata->vram_bind_bytes += (uint64_t)vram_bind.n_bufs * GB(1);
> +		pthread_mutex_unlock(&pdata->mutex);
> +
> +		/*
> +		 * SRAM mem is allocated at the bind time and competes with RAM, so
> +		 * OOM is expected for either bind.
> +		 */
> +		if (!bind_bos(fd_c, &ctx, &vram_bind, "VRAM", child)) {
> +			pdata_lock(pdata);
> +			pdata->bind_oom_vram++;
> +			pthread_mutex_unlock(&pdata->mutex);
> +			goto cleanup;
> +		}
> +		if (!bind_bos(fd_c, &ctx, &sram_bind, "SRAM", child)) {
> +			pdata_lock(pdata);
> +			pdata->bind_oom_sram++;
> +			pthread_mutex_unlock(&pdata->mutex);
> +			goto cleanup;
> +		}
> +
> +		igt_assert((vram_bind.n_bufs + sram_bind.n_bufs) * 4 + 1 <=
> +			   batch_bo.size / sizeof(uint32_t));
> +		pos = emit_bo_stores(batch_bo.ptr, 0, vram_bind.bufs, vram_bind.n_bufs, run_tag,
> +				     child, 0);
> +		pos = emit_bo_stores(batch_bo.ptr, pos, sram_bind.bufs, sram_bind.n_bufs, run_tag,
> +				     child, vram_bind.n_bufs);
> +		batch_bo.ptr[pos++] = MI_BATCH_BUFFER_END;
> +
> +		batch_syncs[0] = (struct drm_xe_sync){
> +			.type = DRM_XE_SYNC_TYPE_USER_FENCE,
> +			.flags = DRM_XE_SYNC_FLAG_SIGNAL,
> +			.addr = ufence_bo.addr,
> +			.timeline_value = USER_FENCE_VALUE,
> +		};
> +
> +		exec = (struct drm_xe_exec) {
> +			.exec_queue_id = ctx.exec_queue_id,
> +			.num_syncs = 1,
> +			.syncs = (uintptr_t)batch_syncs,
> +			.address = batch_bo.addr,
> +			.num_batch_buffer = 1,
> +		};
> +
> +		ret = igt_ioctl(fd_c, DRM_IOCTL_XE_EXEC, &exec);
> +		igt_assert_f(ret == 0, "xe_exec failed unexpectedly: %s (%d)\n",
> +			     strerror(errno), errno);
> +		xe_wait_ufence(fd_c, (uint64_t *)ufence_bo.ptr, USER_FENCE_VALUE, ctx.exec_queue_id,
> +			       TIMEOUT_NS);
> +		verify_bo_stores(fd_c, vram_bind.bufs, vram_bind.n_bufs, run_tag, child, 0);
> +		verify_bo_stores(fd_c, sram_bind.bufs, sram_bind.n_bufs, run_tag, child,
> +				 vram_bind.n_bufs);
> +		pdata_lock(pdata);
> +		pdata->child_completed++;
> +		pthread_mutex_unlock(&pdata->mutex);
> +cleanup:
> +		cleanup_bo_resources(fd_c, &ufence_bo);
> +		cleanup_bo_resources(fd_c, &batch_bo);
> +		cleanup_sram_vram_objs(fd_c, &vram_bind, &sram_bind);
> +		xe_exec_queue_destroy(fd_c, ctx.exec_queue_id);
> +		xe_vm_destroy(fd_c, ctx.vm_id);
> +		drm_close_driver(fd_c);
> +	}
> +
> +	release_ready_processes(pdata, p.n_proc);
> +	/* Wait for specified sec to kill the hanging child process */
> +	igt_waitchildren_timeout(5 * TIMEOUT_NS / NSEC_PER_SEC, "Oversubscription child failed");
> +	fault_count = pdata->fault_count;
> +	child_completed = pdata->child_completed;
> +	bind_oom_sram = pdata->bind_oom_sram;
> +	bind_oom_vram = pdata->bind_oom_vram;
> +	abort_stat = pdata->abort;
> +	skipped = pdata->skipped;
> +	late_skipped = pdata->late_skipped;
> +	vram_bind_bytes = pdata->vram_bind_bytes;
> +
> +	pthread_cond_destroy(&pdata->cond);
> +	pthread_mutex_destroy(&pdata->mutex);
> +	igt_assert_eq(munmap(pdata, sizeof(*pdata)), 0);
> +
> +	igt_info("Oversubscribe summary : %d processes\n", p.n_proc);
> +	igt_info("=> Faulted Process(unexpected error): %d\n", fault_count);
> +	igt_info("=> Skipped during setup (OOM cases) %d\n", skipped - fault_count);
> +	igt_info("=> Skipped during Rendezvous (late arrivals) %d\n", late_skipped);
> +	igt_info("=> Bind failed, VRAM OOM (ENOMEM/ENOSPC) %d\n", bind_oom_vram);
> +	igt_info("=> Bind failed, SRAM OOM (ENOMEM/ENOSPC) %d\n", bind_oom_sram);
> +	igt_info("=> VRAM bind demand: %" PRIu64 "MB of %" PRIu64 "MB available\n",
> +		 vram_bind_bytes >> 20, p.vram_size >> 20);
> +	igt_info("Successfully completed oversubscription process (exec + verify) %d\n",
> +		 child_completed);
> +
> +	igt_assert_f(!abort_stat, "Child rendezvous wait timed out\n");
> +	igt_assert_f(fault_count == 0, "%d children hit fault\n", fault_count);
> +	igt_require_f(vram_bind_bytes > p.vram_size,
> +		      "VRAM bind demand %" PRIu64 "MB did not exceed available %" PRIu64 "MB\n",
> +		      vram_bind_bytes >> 20, p.vram_size >> 20);
> +
> +	igt_assert_f(child_completed >= 2,
> +		     "Only %d/%d processes completed exec+verify (min 2 process needed)\n",
> +		     child_completed, p.n_proc);
> +}
> +
>   static void alloc_sizes_init(void)
>   {
>   	int i;
> @@ -333,8 +996,8 @@ static int test_bind_individual(int fd, uint32_t vm, struct bo_alloc *bos, int n
>   				   DRM_XE_VM_BIND_OP_MAP, 0, bind_sync, num_syncs, 0,
>   				   (uint8_t)-1, 0);
>   		if (ret == -ENOMEM || ret == -ENOSPC) {
> -			igt_debug("VM Bind failed at BO[%d]: ret=%d errno=%d (%s)\n",
> -				  i, ret, errno, strerror(-ret));
> +			igt_debug("VM Bind failed at BO[%d]: ret=%d (%s)\n",
> +				  i, ret, strerror(-ret));
>   			for (j = 0; j < i; j++)
>   				xe_vm_unbind_sync(fd, vm, 0, bos[j].gpu_va, bos[j].bo_size);
>   			syncobj_destroy(fd, sync.handle);
> @@ -400,7 +1063,7 @@ static int test_bind_array(int fd, uint32_t vm,
>   	ret = __xe_vm_bind_array(fd, vm, 0, bind_ops, n_bos, &sync, 1);
>   	if (ret) {
>   		if (ret == -ENOMEM || ret == -ENOSPC) {
> -			igt_info("Out of memory while bind %d", ret);
> +			igt_info("Out of memory while bind %d %s\n", ret, strerror(-ret));
>   			goto out;
>   		}
>   
> @@ -562,7 +1225,7 @@ static void bo_release(int fd, struct bo_alloc *b)
>    */
>   static struct bo_alloc *test_alloc_sizes(int fd, uint32_t vm, uint32_t exec_q,
>   					 uint16_t gt_id, uint64_t *sizes,
> -					 int n_bos, uint32_t flags,  uint64_t va_base)
> +					 int n_bos, uint32_t flags, uint64_t va_base)
>   {
>   	struct bo_alloc *bos;
>   	int i, ret;
> @@ -631,7 +1294,7 @@ static void validate_bo_leak(int fd, uint32_t vm, struct bo_alloc *bos,
>   	if (flags & EVICT) {
>   		ret = test_bind(fd, vm, bos, n_bos, flags);
>   		if (ret == -ENOMEM || ret == -ENOSPC) {
> -			igt_info("Rebind of %d BOs failed: %d (%s), skipping\n",
> +			igt_info("OOM Rebind of %d BOs skipped: %d (%s), skipping\n",
>   				 n_bos, ret, strerror(-ret));
>   		} else {
>   			igt_assert_eq(ret, 0);
> @@ -913,6 +1576,7 @@ static const struct test_case test_matrix[] = {
>   	{ "threads-leak-binding-rand-sizes-50", 50, LEAK_BINDING, TYPE_THREAD, false },
>   	{ "threads-leak-binding-rand-sizes-50-unaligned", 50, LEAK_BINDING | UNALIGNED,
>   	   TYPE_THREAD, false },
> +	{ "vm-oversubscribe-concurrent-bind", 0, 0, TYPE_OVERSUBSCRIBE, false },
>   };
>   
>   int igt_main()
> @@ -932,6 +1596,10 @@ int igt_main()
>   			igt_subtest_f("%s", t->name)
>   				run_threaded_bo_alloc_test(fd, t->count, t->flags);
>   			break;
> +		case TYPE_OVERSUBSCRIBE:
> +			igt_subtest_f("%s", t->name)
> +				test_vm_oversubscribe_concurrent_bind(fd);
> +			break;
>   		case TYPE_ALL_SIZES:
>   		case TYPE_RANDOM_SIZE:
>   		case TYPE_ARRAY_BIND:


LGTM:

Reviewed-by: Nishit Sharma <nishit.sharma@intel.com>

