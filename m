Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21CE606A695
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 12:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nUIJriPR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7974710E37B;
	Mon, 28 Dec 2026 12:52:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EDE110EE88
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 12:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798462256; x=1829998256;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=PVE8M9GO7+bSsy+XYnBe89wba7W+M9EheHUCechqFDg=;
 b=nUIJriPRoTy/B1E5GFzFbqQeFGSImbkN+YYeDhxxslkql8yySiJqDOoN
 YfsA1JYoNCXfV6XfLx/54cJBmVZy9f05Iu+6NPj/qMYXKA9UhwkY3Szmb
 Z0NnHPD938yWV3G4D+d5sMl6l7J8ZF5rLsf2y7U4Tbo4k0RbwFzHBUD4q
 V5xQj8lNRSLF4rVoXk/jet6f3CCmgFbclxkA3pfwA1nciNU4F1wzUAgE7
 JT8toafwwMl1c1JTgDkDuJ1WEMAB8WRmZBR+uRjxk5C4LHYpv4XvfnX7X
 3S12FwsDJx4XWrnw7xDvzqwfejHZySdYlhsr61OgLKK4FzA6UPp/LtJAj A==;
X-CSE-ConnectionGUID: J4fBrv7mT/ak36pUFs9d4g==
X-CSE-MsgGUID: RZUuwQWrRB6ZoLTszY0XIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7419638"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7419638"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 04:50:55 -0800
X-CSE-ConnectionGUID: 3eAeycmgSVm/KAqLUSocdg==
X-CSE-MsgGUID: ZMSZTIYUS9uHHozFlHFicA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20374482"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 04:50:55 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 04:50:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 04:50:54 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.11) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 04:50:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SQ3XpJHFaNE5JAq6Toj6Uea+Kr/ydmevg75rGekzFHso4yj6cReuLKboFD9SBwPgFr62LIQlj8/SN6UGUPIpaY4JxptyFU6SMaxkGlDGtL2yUeAf+fraJvr7YuQb9+4Q+0TDI+LpfUyrxuh8TBi9O+048z9Ko+YGB2MiRr9Wx7YQrdoc/hj8l5XP5SDcodOUeBFKvGRV+8V0ZDTT1KnQuF5g9pj3VCVCU9UphI3rbXymXob3uLBWDl2qKOzzEdaIo65crDM4duD7fpO0Zl/KIO/X53EC6hhc9tGdiqMd1zfhlEiUkP3tprjqzuhrzKdq5bXC7AiJswvC4PON+DwmNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PVE8M9GO7+bSsy+XYnBe89wba7W+M9EheHUCechqFDg=;
 b=d5giABWfpqp1I3jS2Y3M4Y7e5qTjIZh+mF8NMzNR+POQmvgZjFGLC8dJS5yBOnLoN3MExlCpiByrvQAysm36v5+LN3mGrJo4aampi+a7R692oKXSJH1o0i+8OYpb4tPdaUMOBTGJpAMmcIM1Mw2CF1+UqDLPGn2AHr7zNoQjuv/lSfbwgNOq/dCUAR/IAqxwmhRZdyLMRuQm/MzNGvVkE2RhFHQDDe9fmJkKyIy+ISc3TSFEvex8nNdBQgK2SNUNDvWmrPMYZwBs1Q+2DhNEjWd3gRA0LpcBJ77CBiCNq0JRkZm/zHlUQxAc/4qfSoVtp1YDNBzlysiaqpyTvSD2sA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by LV2PR11MB422163.namprd11.prod.outlook.com (2603:10b6:408:3a8::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:50:52 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:50:51 +0000
Message-ID: <583bbe4b-862c-49d2-8f1f-6b512e875e3d@intel.com>
Date: Mon, 28 Dec 2026 18:20:43 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/4] tests/intel/xe_ras: add CPER trace event helpers
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261226105806.1218346-1-ravi.kishore.koppuravuri@intel.com>
 <20261226105806.1218346-3-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261226105806.1218346-3-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0072.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::12) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|LV2PR11MB422163:EE_
X-MS-Office365-Filtering-Correlation-Id: f202e8b2-bd40-41dd-1f6c-08df64e1344e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|4143699003|56012099006|6133799003|18002099003|22082099003|261026140227099003|261028144727099003|261022075727099003|261022113327099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: gUds3wyizhAskpkXpn7l1M1TojnoeJc/SuzOfZv7zYoJFZIZSWj/qcE/jzlKcFFvUc4G7i7TbMBraqhSNq8Zfw/wCuGgh6Ne+9HIysAXPecfcv6jV8MxhaXZJrbt8teyWOSxQftzLMDqUWFu/Jo9MYqhAKmdc9cwiCtHeeRzZXPrvVx+mPAew0XG13tymifDjkyArfLwNUVG5koKq+swuaDdl0yzG4M3/73ZGiC4QdjK3oCH0QIM5QkdSczqXgeVBqzBwb3JeHxhzRqv883RxTqYQcDmDUW46cj8OL3LZZxxFJ4MtaGrs3cFSF3ejkudwgKBN6gXGScLxNV0M126f10KhazrHqq6hXW/JAzZJw5LwQbkr3dide6h0z8qJz8mBDSl8C0ywfHmJvQLjpKTXGCk9MW+mLEifv/H1zWckH7cQlfIUEKotjw4/soByAKnsyryTyPpA/yHTPJQeS/M6u7c/plJnJTbk0hZFP7sLu3wbPCixJks2LvaGSqFYca5CkDxKHzSgl0pTO28zBU/oX7l2rlULUcx1JE9eDwIEvIly1Qvf2/K9hpwBpgPMUhFsDx7EsSq094C7mV5iRRmxPgqlk6pTEDGNgdQVKEpWJEG0F0PYDNLTcf1eoSp0qvQOdrszhfu//gGmMaaqQmPZOnJOAbWNVJrhtwyhy3KM/M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022113327099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Sy9ZS0trWmhrWnpOaEhVUVlYaWJ4Nmc5L1ZENFE2TG40TVpSYjlHQndpaFZ1?=
 =?utf-8?B?NW5vUWJ6WUFwcmZpV2hReFpISDZOdHlMNmVxd3ZFOTZEbDdUcWJVcHpvOTRX?=
 =?utf-8?B?TkgwZjA3c05OZHRGMjBRYUJWWHZMZ0gwZ3dJQWJDWlVvYUM1N1hJeVNiZkJo?=
 =?utf-8?B?UUp2ZU9QZXFjYnRIMUwyU1RGWDhiclNaNVBjVno3RHV4VFRqNU42bGpVeXQ5?=
 =?utf-8?B?UXJwM2VMTTkrSllsZFhsYUM4clg0RXB3UWY4clYxTjk2UHk3VTZwU09mTFBu?=
 =?utf-8?B?YjRQdFhSc3JwTXYxaUN3WHBLMHBqUjZINXFudUJxK3hYTEZlbmtyS01GRmVq?=
 =?utf-8?B?Y2tsWkRNMVRmaDhTMFhuM2VWbDhkMGMvSGhXRkdyMFFRZ0kvTW9IVnEvVWNE?=
 =?utf-8?B?TE9UdklCMkpBTmwrRkl4NjdDV1hhWmo2eGx0anVFZGFpMWpHcE1kVmE1OWtW?=
 =?utf-8?B?azZRcGo3RGU0WDNwSUpjNVRuR3IveWtaZW91eUlmZE9jc0NwOWMvdjFMYktJ?=
 =?utf-8?B?Rlp2V2J3ZE56eFBiMDRjSWFUdHZQY091Uk1tZVJsYUdtVHFyQmlPZjUrUkEy?=
 =?utf-8?B?V2hMclZXSGc4c05lbUoxSHNwaGlIRmx0RlBmUkgxRVlQUkYxWDRVSE1pQjBO?=
 =?utf-8?B?bWNWdXArRjllcDJUeEpJL08ycVZPRTgrUHY3blBDRFNQa2FkbEpZMFFlV0RF?=
 =?utf-8?B?QU04TU1uZFAxeUN1Q3VEUUdNcGtyNUh1R3VTVDRtVWFVV3hBQldXeFNaNU45?=
 =?utf-8?B?djBuOEpHdnVZR0xSRS9mWkN2U05CRUx3bXRrNXJqWTJYRUpkOGFoc0I0RkRT?=
 =?utf-8?B?MW5BOHdYc1hVVXpYNmhBRVByQ0FhdDNVeUhacXU0b0lJQjQ1VlVMRDZibEho?=
 =?utf-8?B?d0VzY3BTTng2WTVqM01zYlM2MzVldDJYOTJZeHdRS21SWWVlUUM4YlBRL2JD?=
 =?utf-8?B?UGRDcktQQXFPcCtxakthRUt2ZzEyYXdHaHZMa3ZWUGorUGxnVUtxQXRRWlUw?=
 =?utf-8?B?dHBDeTdmd2Z5bWx5QVU3eWVqeU5RM2ZDTXcraWlWRENFZ1lUVExsOHFCYUVY?=
 =?utf-8?B?SVIrL2FCZGxvRFhQbHNhaEFZd2JPd0xwQ3MrUUZFek1wMXVRL25UY2o3NkFP?=
 =?utf-8?B?RUxDSkFMaGhKWUFNMnFCMzJCV0xkYTRPZENOTllNU2hVdEI4Uk4vUTFBVUNx?=
 =?utf-8?B?WnMzbFVvSWJoZXo0TWlqWE9EUjNkZ0pQWm90UTdDdnV1RDdYZFVyTWw4cW1T?=
 =?utf-8?B?OWltU1JBSzYzbWlLenZERFRmMkdueWdiZzVqYzkxTlVPaWc4UFBIMkhUallk?=
 =?utf-8?B?TTljcFdhNVU2S1NmcGpzOWh0d291OStxbEVwV1ZwTEN3bllNZUQ3azJLYUIy?=
 =?utf-8?B?UExvN2pYa091U3RzQ3lMdEdsUEErY0pOMG5RbWkzMHY2MVdHU3B1ZkRHekxS?=
 =?utf-8?B?S000clZBdVVobXFUSnZMUHFEZTNjdmo3UVR4YUd1VjJvY1lGRzJGd1NqUVNi?=
 =?utf-8?B?bU9jdEhwckZvK3dTMU9FWGJROFR2MFAvVytLZFFpS09ZVElFSU5SczdmUWMz?=
 =?utf-8?B?czAxbkJjZ3Blc2NoaHhGYjdJcG1VdDk2Y0oxZ25EczI4ZjMxRFQ5RTd3aVB0?=
 =?utf-8?B?cEx1UjhtTmNWd3BNWS9FRTdyTWRPT2xRK21BOSsvUGJZTnpoeU5kRmNNTy9o?=
 =?utf-8?B?aW90LzBpbUg3U3BWbEhEZy9PbTYrdXNQU1Z3RDZQcmpzVWtVNzhXaWJ4L2NP?=
 =?utf-8?B?bmNMb3QrTmNuYjNOd1FLcnV0K3E5bG1pd1kvS1F4eDlLQmJDV1FNWnBUVUln?=
 =?utf-8?B?Z3BqY0JNSVFWZUVRT1Y3VjBKZGVXU09zWWJYMzBKYUJCVmRiMGo2OFJSOUpw?=
 =?utf-8?B?TExHT2w5TjZLVjc0SWlsWHd2bXNCVGpmUVo5QldlVlZ4emR2ZzlYc01FcEJ4?=
 =?utf-8?B?QnZVNkltVFh0dUJNbXJKajVLWTR0dW93RUZiOWZJU3B0Ui9rMVRjcG8xbnFj?=
 =?utf-8?B?cWlackZ2SjAxaG5ZOEtObEoxSWdETW91S2lTQXgyaU9uWXFPemFlWWFjUkpn?=
 =?utf-8?B?QzFsbGVMT0NOY0NYM2g2WURLTUlFZ2dtMFliR1Boc2I1Ym5oMU1pSkgzaEN6?=
 =?utf-8?B?azd0dXdacUJqaVcwYlI5WjY2R2FvY0VmTENzd1pTVUZ0OHE3Y3BEaXA0Ymp3?=
 =?utf-8?B?QlhHbWdBeWVjR1ZBT2tWeStRNzVYeU5sVSsrbmhzVGJYZXVqeS9BQk5qVWgw?=
 =?utf-8?B?Tk1mcXVmSTJNK29qK3hLbEJkZ3BkTmFTbFdoNHhwUlVJUWVCSWtWbVh4NWJ6?=
 =?utf-8?B?eTYxWGd1WmJFc0dnNTJXTGZJWW5KVWhLR2JzTmJXOVBxQ29xZGFBYUJuQnRv?=
 =?utf-8?Q?MbFEASjKJLRAVEr4=3D?=
X-Exchange-RoutingPolicyChecked: Koo0yF4V9O90luX+SXIgVz5pohMlmJRSPYDFM2Cy9lHFIKNCRR/1NVt/hMOYoa6wNOaUwp+FAmos9tpkYIsqhzERmIKBA5859itb+CgjsEI4jmwG4K9IGWiHGtN+Q6khuWJ7B8NlxKQSXA9xcq8XaRhA0j76kqTH2UOri05dkCfM25bd3W6kLN1sq+zPt4z4ZGXuaAhlx1dJ8yVBg4tFq1s+eVHvjSdqvbsf16BtIzAcvCBDYFZYu/iS3YF/fVo2XrhB58ZCrpkoXzfzKAwR9+mcwcdbhvtnOPF07S1x+v+3DcjdnXmX22hPVgex6YXVYfz2s+iMkyjyClZPeNda+w==
X-MS-Exchange-CrossTenant-Network-Message-Id: f202e8b2-bd40-41dd-1f6c-08df64e1344e
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:50:51.8939 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /X67UxyYmbEVlaIDb8dPR1ruWQYKJ3CPuqYxb7hJ4nOB0CbFq1/Hy0GCnDPLQXd0ljdvtaI7cJugryZVEFjCbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB422163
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 26-12-2026 16:28, Ravi Kishore Koppuravuri wrote:
> Add tracefs helpers to read and inspect xe_error_cper events, including
> CPER event polling, field extraction, and little-endian hex value
> parsing.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v6:
>    - Combine the CPER exit handlers into one (Soham)
>    - Restore the original CPER attribute values when tracing stops
>    - Cosmetic changes (Soham)
> v5:
>    - Moved the CPER tests from xe_err_injection.c to xe_ras.c
>    - tracefs_read_trace() now reports read() errors separately from EOF, caps buffer growth at CPER_TRACE_BUF_MAX_SIZE (Soham)
>    - Installed the cper_tracing_exit_handler() only once (Soham)
>    - wait_for_cper_event() now reads the trace first and sleeps only between polls, and uses strtok_r() instead of strtok() (Soham)
>    - parse_cper_event_field() now returns a pointer into the line and takes an optional val_len, removing the static buffer (Soham)
>    - hexbuf_to_byte_arr() now returns NULL on allocation failure instead of asserting, accepts only exactly two hex digits per byte (Soham)
>    - Added byte_arr_get_le() as helper for byte_arr_get_u16le() and byte_arr_get_u32le() (Soham)
>    - Cosmetic changes (Soham)
> v4:
>    - Added an exit handler for start_cper_tracing() (Soham)
>    - Release acquired resources on error paths before asserting on failure (Soham)
>    - Match the whole key instead of a partial match in parse_cper_event_field() (Soham)
>    - Replace hexbuf_get_byte() with hexbuf_to_byte_arr() to convert the hex string
>      to a uint8_t array
>    - Added a helper byte_arr_get_u16le() to read 2-bytes from byte array
>    - Cosmetic changes (Soham)
> v3:
>    - Separated get_error_counter() from wait_cper_event() to make tracing more modular
>    - Added start_cper_tracing() and stop_cper_tracing() helpers to manage CPER tracing lifecycle
> ---
>   tests/intel/xe_cper.h |   7 ++
>   tests/intel/xe_ras.c  | 271 ++++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 278 insertions(+)
>
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> index 74003eb2d..c3f330915 100644
> --- a/tests/intel/xe_cper.h
> +++ b/tests/intel/xe_cper.h
> @@ -16,4 +16,11 @@
>   #define TRACEFS_TRACE_PIPE	TRACEFS_ROOT "/trace_pipe"
>   #define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
>   
> +/* Timeout waiting for a trace event to appear (seconds) */
> +#define CPER_EVENT_TIMEOUT_SEC		10
> +
> +/* Initial trace buffer allocation; doubled on demand up to CPER_TRACE_BUF_MAX_SIZE */
> +#define CPER_TRACE_BUF_INIT_SIZE		65536
> +#define CPER_TRACE_BUF_MAX_SIZE		(16U * 1024 * 1024)
> +
>   #endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
> index 350184c68..4d4345cd8 100644
> --- a/tests/intel/xe_ras.c
> +++ b/tests/intel/xe_ras.c
> @@ -3,6 +3,7 @@
>    * Copyright © 2026 Intel Corporation
>    */
>   
> +#include <ctype.h>
>   #include <errno.h>
>   #include <fcntl.h>
>   #include <limits.h>
> @@ -180,6 +181,19 @@ static void configure_xe_cper_tracefs(bool state)
>   	write_attr(XE_CPER_ENABLE, state);
>   }
>   
> +/**
> + * tracefs_clear_trace - wipe the trace ring buffer
> + */
> +static void tracefs_clear_trace(void)
> +{
> +	int fd = open(TRACEFS_TRACE, O_WRONLY | O_TRUNC);
> +
> +	igt_assert_f(fd >= 0, "Cannot clear trace buffer %s: %s\n", TRACEFS_TRACE,
> +		     strerror(errno));
> +	close(fd);
> +	igt_info("Cleared trace buffer: %s\n", TRACEFS_TRACE);
> +}
> +
>   /**
>    * require_cper_tracefs - skip the test if the xe_error_cper trace event is missing
>    */
> @@ -317,6 +331,263 @@ static void save_cper_attrs(const char *on_query_path)
>   	igt_install_exit_handler(restore_cper_attrs);
>   }
>   
> +/**
> + * tracefs_read_trace - read the current trace buffer into a dynamically allocated buffer.
> + * Caller must free() the dynamic memory.
> + */
> +static char *tracefs_read_trace(void)
> +{
> +	size_t trace_buf_size = CPER_TRACE_BUF_INIT_SIZE, trace_used = 0;
> +	ssize_t bytes_read;
> +	char *trace_buf;
> +	int fd;
> +
> +	fd = open(TRACEFS_TRACE, O_RDONLY);
> +	igt_assert_f(fd >= 0, "Cannot open trace file: %s\n", strerror(errno));
> +
> +	igt_debug("Reading trace buffer: %s\n", TRACEFS_TRACE);
> +
> +	trace_buf = malloc(trace_buf_size);
> +	if (!trace_buf)
> +		close(fd);
> +	igt_assert_f(trace_buf, "Failed to allocate %zu bytes for trace buffer\n", trace_buf_size);
The free() + close() + igt_assert_f() sequence is repeated multiple times.
what about using a goto for a single cleanup path ?
> +
> +	do {
> +		bytes_read = read(fd, trace_buf + trace_used, trace_buf_size - trace_used - 1);
> +		if (bytes_read < 0) {
> +			int err = errno;
> +
> +			free(trace_buf);
> +			close(fd);
> +			igt_assert_f(false, "Cannot read %s: %s\n", TRACEFS_TRACE, strerror(err));
> +		}
> +		trace_used += bytes_read;
> +
> +		/* If the buffer is full, double its capacity up to the limit */
> +		if (trace_used >= trace_buf_size - 1) {
> +			char *temp_trace_buf;
> +
> +			if (trace_buf_size >= CPER_TRACE_BUF_MAX_SIZE)
> +				break;
> +
> +			trace_buf_size *= 2;
> +			if (trace_buf_size > CPER_TRACE_BUF_MAX_SIZE)
> +				trace_buf_size = CPER_TRACE_BUF_MAX_SIZE;
> +			temp_trace_buf = realloc(trace_buf, trace_buf_size);
> +			if (!temp_trace_buf) {
> +				free(trace_buf);
> +				close(fd);
> +			}
> +			igt_assert_f(temp_trace_buf, "Failed to resize trace buffer to %zu bytes\n",
> +				     trace_buf_size);
> +			trace_buf = temp_trace_buf;
> +		}
> +	} while (bytes_read > 0);
> +
> +	if (bytes_read > 0) {
> +		free(trace_buf);
> +		close(fd);
> +		igt_assert_f(false, "Trace buffer %s exceeds %u bytes\n",
> +			     TRACEFS_TRACE, CPER_TRACE_BUF_MAX_SIZE);
> +	}
> +
> +	trace_buf[trace_used] = '\0';
> +	close(fd);
> +	igt_info("Read %zu bytes from trace buffer\n", trace_used);
> +	return trace_buf;
> +}
> +
> +/**
> + * start_cper_tracing - enable the xe_error_cper trace event and the
> + * cper_on_query sysfs attribute, and clear the trace buffer. Must be
> + * called before get_error_counter() so the resulting CPER dump is captured.
> + */
> +static void start_cper_tracing(int drm_fd)
> +{
> +	char cper_on_query_path[PATH_MAX];
> +
> +	get_cper_on_query_path(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
> +	save_cper_attrs(cper_on_query_path);
> +
> +	configure_xe_cper_tracefs(true);
> +	configure_xe_cper_on_query(drm_fd, true);
> +	tracefs_clear_trace();
> +}
> +
> +/**
> + * stop_cper_tracing - restore the cper_on_query sysfs attribute and the
> + * xe_error_cper trace event, and clear the trace buffer.
> + */
> +static void stop_cper_tracing(void)
> +{
> +	restore_cper_attrs(0);
> +	tracefs_clear_trace();
> +}
> +
> +/**
> + * wait_for_cper_event - wait up to CPER_EVENT_TIMEOUT_SEC for an
> + * xe_error_cper line to appear in the trace buffer. Caller must have
> + * already called start_cper_tracing() and get_error_counter().
> + * Returns a malloc'd copy of the matching trace line, or NULL.
> + * Caller must free()
Its incomplete description.
> + */
> +static char *wait_for_cper_event(void)
> +{
> +	char *trace_buf, *trace_line, *saveptr, *match = NULL;
> +	int elapsed;
> +
> +	/* Poll the trace buffer until xe_error_cper appears or timeout */
> +	for (elapsed = 0; ; elapsed++) {
What about using a while loop with condition as: (elapsed <= 
CPER_EVENT_TIMEOUT_SEC) ?
> +		trace_buf = tracefs_read_trace();
> +
> +		/* Walk lines looking for "xe_error_cper:" */
> +		for (trace_line = strtok_r(trace_buf, "\n", &saveptr); trace_line;
> +		     trace_line = strtok_r(NULL, "\n", &saveptr)) {
> +			if (strstr(trace_line, "xe_error_cper:")) {
> +				match = strdup(trace_line);
> +				if (!match)
> +					free(trace_buf);
> +				igt_assert_f(match, "Failed to duplicate xe_error_cper trace line\n");
> +				break;
> +			}
> +		}
> +		free(trace_buf);
> +
> +		if (match || elapsed >= CPER_EVENT_TIMEOUT_SEC)
> +			break;
> +
> +		sleep(1);
> +	}
> +
> +	if (!match)
> +		igt_debug("Timed out after %d secs waiting for xe_error_cper event\n", elapsed);
Should it be igt_warn() ?
> +
> +	return match;
> +}
> +
> +/**
> + * parse_cper_event_field - find a "key=value" token in a trace line.
> + * @line: trace line to search
> + * @key: field name, without the trailing '='
> + * @val_len: if not NULL, receives the length of the value
> + *
> + * Returns a pointer to the value inside @line (not NUL-terminated at the
> + * end of the value, except for "cper_raw"), or NULL if the field is not
> + * found. "cper_raw" spans the rest of the line, so its value ends at the
> + * end of @line.
> + */
> +static const char *parse_cper_event_field(const char *line, const char *key,
> +					  size_t *val_len)
> +{
> +	const char *field_pos = line;
> +	bool key_seen = false;
> +	size_t key_len;
> +
> +	key_len = strlen(key);
Initialize at the declaration.
> +
> +	/* Match the whole token " key=" so "cper" does not match inside "cper_len" */
> +	while ((field_pos = strstr(field_pos, key))) {
> +		key_seen = true;
> +		if ((field_pos == line || field_pos[-1] == ' ') && field_pos[key_len] == '=')
> +			break;
> +		field_pos += key_len;
> +	}
> +	if (!field_pos) {
> +		igt_debug("Field '%s' %s in trace line\n", key,
> +			  key_seen ? "present but not a complete 'key=' token" : "not found");
> +		return NULL;
> +	}
> +	field_pos += key_len + 1;
> +
> +	if (val_len)
> +		*val_len = !strcmp(key, "cper_raw") ? strlen(field_pos) :
> +						      strcspn(field_pos, " \t\n");
> +
> +	return field_pos;
> +}
> +
> +/**
> + * hexbuf_to_byte_arr - convert a hexbuf ("xx xx xx ..." hex string, e.g. the
> + * cper_raw field) into a malloc'd byte array.
> + * @hexbuf: NUL-terminated string of space-separated hex bytes
> + * @len: receives the number of bytes parsed
> + *
> + * Parsing stops at the first non-hex token. Returns NULL on a malformed hex
> + * byte or allocation failure. Caller must free() the array.
> + */
> +static uint8_t *hexbuf_to_byte_arr(const char *hexbuf, size_t *len)
> +{
> +	const char *hex_pos = hexbuf;
> +	uint8_t *byte_arr;
> +	size_t max_len;
> +
> +	/* each byte is exactly two hex digits */
> +	max_len = strlen(hexbuf) / 2 + 1;
> +	byte_arr = malloc(max_len);
> +	if (!byte_arr)
> +		return NULL;
NULL is returned for both malformed input and allocation failure, and 
the allocation failure has no message. Could a debug/error print be 
added so the two cases can be told apart?
> +
> +	*len = 0;
> +	while (*len < max_len) {
> +		while (*hex_pos == ' ')
> +			hex_pos++;
> +		if (!isxdigit((unsigned char)hex_pos[0])) {
> +			if (*hex_pos && *hex_pos != '\n')
> +				igt_debug("Ignoring trailing data after %zu bytes: \"%s\"\n",
> +					  *len, hex_pos);
> +			break;
> +		}
> +		if (!isxdigit((unsigned char)hex_pos[1]) ||
> +		    (hex_pos[2] && !isspace((unsigned char)hex_pos[2]))) {
> +			igt_warn("Malformed hex byte %zu in cper_raw\n", *len);
> +			free(byte_arr);
> +			return NULL;
> +		}
> +		byte_arr[(*len)++] = strtoul(hex_pos, NULL, 16);
> +		hex_pos += 2;
> +	}
> +
> +	return byte_arr;
> +}
> +
> +/**
> + * byte_arr_get_le - read a little-endian value from a byte array.
> + * @byte_arr: byte array to read from
> + * @len: size of @byte_arr in bytes
> + * @offset: offset of the first byte to read
> + * @size: number of bytes to read, at most 4
"At most 4" is documented but not checked. Should igt_assert(size <= 
sizeof(word_val)) be added?

Regards,
Soham
> + */
> +static uint32_t byte_arr_get_le(const uint8_t *byte_arr, size_t len, size_t offset,
> +				size_t size)
> +{
> +	uint32_t word_val = 0;
> +	size_t i;
> +
> +	igt_assert_f(offset <= len && len - offset >= size,
> +		     "%zu-byte read at offset %zu exceeds %zu bytes\n", size, offset, len);
> +
> +	for (i = 0; i < size; i++)
> +		word_val |= (uint32_t)byte_arr[offset + i] << (8 * i);
> +
> +	return word_val;
> +}
> +
> +/**
> + * byte_arr_get_u16le - read a 2-byte little-endian u16 from a byte array starting at offset.
> + */
> +static uint16_t byte_arr_get_u16le(const uint8_t *byte_arr, size_t len, size_t offset)
> +{
> +	return byte_arr_get_le(byte_arr, len, offset, 2);
> +}
> +
> +/**
> + * byte_arr_get_u32le - read a 4-byte little-endian u32 from a byte array starting at offset.
> + */
> +static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t offset)
> +{
> +	return byte_arr_get_le(byte_arr, len, offset, 4);
> +}
> +
>   /**
>    * SUBTEST: cper-validate-tracefs-event
>    * Description: Validate the xe_error_cper tracefs event format and its
