Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C45606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 00:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Db+E0zfL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6535810EF85;
	Thu, 17 Dec 2026 00:25:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58A7F10E455
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 00:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797467043; x=1829003043;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=CjUN9WOLoL7wEIfdjahPMvGX7iulr3Q9Wzpe+m051wQ=;
 b=Db+E0zfLC6xAuEDfGk4Mb53gPRo6zUe3ThMjeG0sA6/+6nujZ6uDSjwN
 Kl0ncvzwbSfcjl0cQ3BzLWV6Bl4jt+R7TgBKrUzRCKJuX8UK/YMk0smUk
 vkTsK34ukQLeTve8Fjo1dSRZI8cdVfbsjx+KxJhwPbq3tswjpC1b11Y0D
 9eGvj4aJwfzsbUuIyfDOr6m8GzxktpQ3sWyVo1L0/azHBxVjms4Mj8lad
 +bwRwcBfwjth9QoXmO8mf9wAuAAcNnsQrc+ZlQjQtG4dxRDBv+hEcUEb9
 fWsHVgVXUyye+kjiObiUoVLIOkThL8atoNGXYL5F1h/HGY0t3B012ckJC Q==;
X-CSE-ConnectionGUID: qwIw4VVwSgin1GydJCo+iA==
X-CSE-MsgGUID: 3MLOZ3ttTYW66cvQs2i+DQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6454701"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6454701"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 16:24:02 -0800
X-CSE-ConnectionGUID: c5KWtNPBSAadS2NLH4cfeA==
X-CSE-MsgGUID: 3cLCwWv9Su6l2iSV7O1QOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17562752"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 16:24:02 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 16:24:01 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 16:24:01 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.49) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 16:24:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hbZs5OGJjro9UjK+dFtykcGrqK0q96AWPPKZMHN4i1xCSr/0rM/Cq79wKYwSNh9ANhl53KH6rGFhVPeRLDfsuHT8SmqpG0feVH/SQVKIcNVWVtnd+XC/YDWNSa1lCeT96vfsqMmvB/sZj2KPuMgNci4PKwOhAMuX8uyVXgFppHPXOSSUcevDY+vuCV+tydz12O0aEm9IwJWMnt9QaN6EyDkNazLt4ZzG0ypDrYpe68PrAOHghEocsuhzn9myYILZw48GseGJ79ZuouRAnYHzJKJy4lSfsKLgQ5NolEJpLmHc9ntOm67U3u39+VpYTRzG2aLcfhYu7Yy9bP4fRSW5Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CjUN9WOLoL7wEIfdjahPMvGX7iulr3Q9Wzpe+m051wQ=;
 b=LSb3h0/BStJ4yylV02/neFOtVbxhpPY/ZloS7uxPCOAtNrFSx+MslcziDa63w59IwzaDfIiZec42E2m2z51rXY3Wpad8LlAthovsdPWEN5XlE8TPAM/hKO5OyUiD0E+znG/rYL9h3S7YiusBHXjo1y4UE6b7DCn/xKJLspF0ommixV4YwLzTEXZIqMLAJuGB+t7IfT/h3QpNuImWEQu2gmdb/GhwTotVHffd7bEQjuPBupb2lxboq3cxSLAnHIVZqItsD9mpEDAjOWZmhkDUKD9h8C+Kp8vVfQI/45/9VwhaiWbsiW0a4gn2llFjUucpiOtJ5fACCW3oVCLx9+qu2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by BN7PR11MB248921.namprd11.prod.outlook.com (2603:10b6:406:8a::30)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 00:23:58 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 00:23:57 +0000
Message-ID: <cb4da9d3-2a9d-40ab-ba26-8ab49d7f3945@intel.com>
Date: Wed, 16 Dec 2026 16:23:54 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tests/perf_pmu: Fix busy-double-start for GuC backend
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 <igt-dev@lists.freedesktop.org>
References: <20261216005845.1032313-2-umesh.nerlige.ramappa@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261216005845.1032313-2-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR10CA0016.namprd10.prod.outlook.com
 (2603:10b6:a03:255::21) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|BN7PR11MB248921:EE_
X-MS-Office365-Filtering-Correlation-Id: 03723b67-950b-46cb-ae24-08df5bd40a2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|18002099003|22082099003|10067099003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261009221227099003|11063799006|5023799004|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info: yTDoT4/2xuc5sfIFyw5feNaAdE3YlhBw8UAh2JlhNI/YktpMRM+tSc27Khr7rXTVG3Jr6Y2CCY+w43tcj7u7yy+F8NXi1sHuYV8fdxrmKWg1M3RsNg/qrOtK705TWN6lYrypXraS3qRyhG9mdSk6hBeNmxyWuhhu5uYGr3+8I5PLPMJL3SHp8uFT7sXKqqd9/xDQ7kratPVWaQ4avBfTgTpoA9IFc7n91Y8iChK+vHf5EGbh/vRYfRRK2y94edUGLQDm9ljjDL8HuVARGiWo3cihg6QIH1OJFgpHJBYGtLa+QQwTY8Z0UMDm/12b2yJEjSSzLrF70DG23w8xddZPTZtqJdGkJ9SJAJgcfGKGCfSLcw5ADK5JjVGuYUjD3ELuvzxJBw/w2lEyHM2vX1kES8wwYr5atWhfawidMzwv6ccJDZ6c71pSMaa56DD3h3L8Vor4vMA+CHNRp9CufMHKzpYta3Fd5qjU3oWF0PBhQ6Z8O/7V1Tb47zavR/s3D0/beJkENgZ2BM+vwbVpD9Y0/ZlmDYkgzgsXlVjnZv1VtXR0M3+mc0jfD3LY/SwbMWGh0hWTwdvkdCx8wDQCnQ0P4kWRLiLu4V/7Q0/uhE2X5Sg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009221227099003)(11063799006)(5023799004)(56012099006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MXRHdno1cThNTC8ycDlacXpoVVAwUllsM1ZoU0xoSkk2UEhzVCtmeDh4YzJ1?=
 =?utf-8?B?QXFEQkFlb2h0T2hMQ3FQTzZlZWJ0RkNvU1ozS0hEb2k0eTkwSDAvWkFpRFJW?=
 =?utf-8?B?NzhkRnlBNEtNcGRnamQzMlZVb0NIdm9rT1ZJWmNXQytBQlUzdFlrQzdaWGJM?=
 =?utf-8?B?eS9ETjZlWnh3dGxNRUNqdy84Z05wNXI4dXhsYmJDVyszUG5SVWRrektBcGtN?=
 =?utf-8?B?aGg2M29ORjdiREhHd3ZDMVVSRFMydmk3NzN3bkNmZW9rOGNkZFRNYlRJVCsy?=
 =?utf-8?B?SEd1cWNHZWZrcDRxbUdVblRkM0pMVmJuWXZRSnNPTFFlOVM1N1hNcjREMUtt?=
 =?utf-8?B?OXd4aXFxQmdWRncxYkVxOUZRNmZDU09vODNkRVdkcGRnMnhSMFNGcVpGY29T?=
 =?utf-8?B?ODJuOEtTdjVxLy9TdEpTMUNGYlJ2ODFMRjlvUHlJNTFJbG0yQy82N2c4VGRH?=
 =?utf-8?B?ckY5bFhvTDg0K2pDbWJtUFRLWmNOU0JYaFNvT3VpUG9SQnBZYVFkZnBaTkxV?=
 =?utf-8?B?cFRLbFNQRC9KVWpacWliOHVpSkg3V3N5Tys2TkJXeUZQbG5HQWR0WDdUWVc0?=
 =?utf-8?B?Qkl5RjhuWEVhVHY4OVg3ZzI1SVQwdFVWYWt4cXM0ZDUzdnhKK1hhTElYNkkz?=
 =?utf-8?B?VEw1MC90eldPZVRvQmdtWG9IT2JSaHdEZHhqdWJselJWMjF6VDRnd1FObHk3?=
 =?utf-8?B?SlJESThFUllidkk4dWp2WlFIYm9hSEl0d3lBNXhWZUdOTmw2enJRVVJFUHUy?=
 =?utf-8?B?T3RDNVlabGs0R2tmTENNRXFZOUZ2WmNSRFdiKzhIQVRtTSszUFRRR3JWM2pw?=
 =?utf-8?B?dXM5TkdrYnBzcDNBdG9WNFZ5RjdKNjhkaWRCc1d3Y1c1TmlhL3k3UFh4blNN?=
 =?utf-8?B?RldyUkZvV3dONFpoMFUwSlJoME9aSjFYUWFTdE5zazdiUjN4NTYwdXk5bi9r?=
 =?utf-8?B?QnFsMlhWdUFtNW1KSXAraFpnVDVycXBxWWRvWDd4NHVpbURLREZ5b3ZrK0ls?=
 =?utf-8?B?U3lkL0N4NVM4b3NqcEx3S0tHOWs5VnZ3WE9PblBKMk5rUFR0NnB0TDdXYVBE?=
 =?utf-8?B?UEdHbm5XNkUrSU1ZVG1ac2RpVmNlcGNEcE9PbGFxOGlybThqYWRqcncvZWx1?=
 =?utf-8?B?SFRJcXJXMUFvZ3FidVpvMEZwQ0s5TWg5VFIwWVJNaW9TQk1GbEVDU2N5b01o?=
 =?utf-8?B?QWVBN1l4NXNnaXR0NTJGckt3bHh3dGFvV1BPS1d3bG10bWd5RVFZaEYwck1i?=
 =?utf-8?B?b0ZZcncrMHFnRjZycXh0bUdPZlkxVTFCY2dPTG5PNkZTWTdVdm4zN0VoTytF?=
 =?utf-8?B?eFBSWExpZTRsVGFma2poMG9YTUF0TWlXY0pkL2RmNEl3RFNYVEJrUitBR3hL?=
 =?utf-8?B?aHNQK0NMY2xZN2M5N0pIdUNranNLMHVnQWkwWWV1YWRaNk8yL3ZNclJMb3Q2?=
 =?utf-8?B?OXNibFZDT0lCU3M4Y0x4Q2kwZGcrTXdLNmJvbVgzUGIzYWxLNzdLZkozdCt1?=
 =?utf-8?B?QmdIV0FHOUlHRXhIeHRWYkF2dW9xaDhEYUExRXBjaG9aSWU1eCtmZE1hRFUw?=
 =?utf-8?B?bWtRNXdFYTNQOXlCYWw4eXl2T1FIdWlpZHBObENSVHRrZXJ2NWxVM1JGbWFW?=
 =?utf-8?B?MWl5b3RINUNtQ0NTaXhVMHRXaTZwTTAzNlVLNG1TNjZGYW5XUkdlMEdSRW9s?=
 =?utf-8?B?MmJUeG56eWkxWTdET01CSmVzWEhUTWgvSGhNT1VDcG16WWRIRHpyQ2pwVzdw?=
 =?utf-8?B?dzdRZUNsMkFSN2tDZytNUVN0blBEMmg5bHYvSURET3Z1OVhmaEpoMkVndjIr?=
 =?utf-8?B?dnN1WUV3RkhiNVpIeTZtSGxoMDhOZEI0cGhFUFFhcGs2eHZodWF3V0ZSdTUv?=
 =?utf-8?B?UC82QzYwWVdoTXRQbWQ3Y054V0Y5WmhoWkNBT0tKSW9MWDZGN0ZZR3BTNWxN?=
 =?utf-8?B?c044cjAzUVR5VWZEcDZiQU5SbE95elNBTkt4d3A5bDNieG1HbmkwZEJsN0Nh?=
 =?utf-8?B?R2RHdnBsc1BOTFNld3pDL2FvN0hLaGZvVmM2OXQzZGVkRGg3Um83Q2Z3cXk3?=
 =?utf-8?B?NVp1cFJQU0Y1K1plRDk2YTM5RFR4bGlQTTd6V2trSndGOU9pUEU2UlI2ZjZp?=
 =?utf-8?B?eXJIS25LdHBucFlYM2FpQ2F5RlN5NVJORDVmbXRDTzVxUnJpRDd4czc0Znlj?=
 =?utf-8?B?dlZzaHU2TGVLUGJBZGlZcWdyV0Yvc1RyYjQvcjZ0Skh5bUY5T1lSUWtXaVQ2?=
 =?utf-8?B?UFBBVnkyRkFMV0JZNFlRTjNZL2ZBSktmQzZkSlZ1eWpvbE1PVjdzQU9YVDVJ?=
 =?utf-8?B?YlJ3cjlocFZsd0tweTZXYzZabEw5N2xBazdoM21YeDVDa01Gc2h6SllrVzdi?=
 =?utf-8?Q?8WpI6cDja7VH8HhM=3D?=
X-Exchange-RoutingPolicyChecked: KmH07v+AshHMIcNVKHXOt2hQwqT+UPG9slImHoqDEelAp68Lef45sma4FSRMMMS1vdHHNoAcjIsXJoszqjQ/sgynpgtKQ675Xp2IO+BubDwDHByBmWv75u56QFo7E+Y/uJUnm6mE3zpHoOlBalrTfKFG6pRD7PyT9WkB6KBiOWPTP+AGjXev/k+A2WYYA0XVETuSIJzYz1B7VtYJW5JT9S3Z0NAuhWZUdinQ/KCNm4aF86mujLr0DTLmHNMlCvXmbcZkOh50mQeNnJOhcyIQEhvl1CE6TLnJEczR79Q6Si3NK/olDwJttBzj590FZKBeNQ7uhGYOQIUl6VIsfUz+fw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 03723b67-950b-46cb-ae24-08df5bd40a2c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 00:23:57.4354 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0R+am13oNVnkXRvEz+nrEP6XtuoaAuLCd/BH2JvJVKnDnJjb0jkA6Z4r0anuL3mYdRu1iChOxMsF1TkTc4cis8WSEFUMDhXK6GyYCdbsfU4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR11MB248921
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/2026 4:58 PM, Umesh Nerlige Ramappa wrote:
> On GuC-based platforms, backend could switch work at a very fast rate
> determined by "timeslice_duration_ms". For a default value of 1 ms, the
> switching latencies could add up really quickly over the test duration.
>
> While this works fine, workaround and other factors that may kick in for
> some platforms at context switches add to the context switch latencies.
>
> Choose a reasonable timeslice for this test so that expected and actual
> busyness is within acceptable threshold. A 10ms timeslice works well for
> this specific use case.
>
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/4349
> Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
> ---
> v2: Use gem_engine_property_scanf/printf instead of opening the engine
>      sysfs directory directly (Daniele)
> v3: Restore timeslices on test failure (Daniele)
> v4: Use exit handler to restore timeslices on process termination (Daniele)
> ---
>   tests/intel/perf_pmu.c | 125 ++++++++++++++++++++++++++++++++++++++++-
>   1 file changed, 124 insertions(+), 1 deletion(-)
>
> diff --git a/tests/intel/perf_pmu.c b/tests/intel/perf_pmu.c
> index 3a7f3410961f..82c489b7e91b 100644
> --- a/tests/intel/perf_pmu.c
> +++ b/tests/intel/perf_pmu.c
> @@ -405,6 +405,90 @@ busy_start(int gem_fd, const intel_ctx_t *ctx,
>   	gem_quiescent_gpu(gem_fd);
>   }
>   
> +/*
> + * Per-engine timeslice saved by busy-double-start, indexed by the engine's
> + * position in the context engine map. 0 is a valid timeslice (it disables
> + * timeslicing), so a value of -1 marks an entry with nothing to restore. The
> + * engine name is kept so that the exit handler can restore without a context.
> + */
> +static struct {
> +	int value;
> +	char name[sizeof(((struct intel_execution_engine2 *)0)->name)];
> +} saved_timeslice[GEM_MAX_ENGINES] = {
> +	[0 ... GEM_MAX_ENGINES - 1] = { .value = -1 }
> +};
> +
> +static void set_timeslice(int fd, const char *engine, unsigned int value)
> +{
> +	unsigned int delay;
> +
> +	igt_debug("setting timeslice to %u ms\n", value);
> +	igt_assert_lt(0, gem_engine_property_printf(fd, engine,
> +						    "timeslice_duration_ms",
> +						    "%u", value));
> +	igt_assert_eq(gem_engine_property_scanf(fd, engine,
> +						"timeslice_duration_ms",
> +						"%u", &delay), 1);
> +	igt_assert_eq(delay, value);
> +}
> +
> +static bool __set_timeslice(int fd, const char *engine, unsigned int value)
> +{
> +	unsigned int delay;
> +
> +	if (gem_engine_property_printf(fd, engine, "timeslice_duration_ms",
> +				       "%u", value) <= 0)
> +		return false;
> +
> +	if (gem_engine_property_scanf(fd, engine, "timeslice_duration_ms",
> +				      "%u", &delay) != 1)
> +		return false;
> +
> +	return delay == value;
> +}

nit: couldn't set_timeslice() be rewritten as:

set_timeslice(...)
{
         igt_debug("setting timeslice to %u ms\n", value);
         igt_assert(__set_timeslice(...));
}

> +
> +/*
> + * Restore every saved timeslice without asserting, so that one failure does
> + * not prevent the remaining engines from being restored. Failed entries are
> + * kept so that the exit handler can retry them. The names of the engines that
> + * failed are written to @failed as a comma separated list.
> + */
> +static unsigned int __restore_timeslices(int fd, char *failed, size_t len)
> +{
> +	unsigned int nfailed = 0;
> +	size_t used = 0;
> +
> +	if (len)
> +		failed[0] = '\0';
> +
> +	for (int i = 0; i < GEM_MAX_ENGINES; i++) {
> +		if (saved_timeslice[i].value == -1)
> +			continue;
> +
> +		if (__set_timeslice(fd, saved_timeslice[i].name,
> +				    saved_timeslice[i].value)) {
> +			saved_timeslice[i].value = -1;
> +			continue;
> +		}
> +
> +		nfailed++;
> +		if (used < len)
> +			used += snprintf(failed + used, len - used, "%s%s",
> +					 used ? ", " : "",
> +					 saved_timeslice[i].name);
> +	}
> +
> +	return nfailed;
> +}
> +
> +static void restore_timeslices(int fd)
> +{
> +	char failed[GEM_MAX_ENGINES * (sizeof(saved_timeslice[0].name) + 2)];
> +
> +	igt_assert_f(__restore_timeslices(fd, failed, sizeof(failed)) == 0,
> +		     "Failed to restore timeslice on engine(s): %s\n", failed);
> +}
> +
>   /*
>    * This test has a potentially low rate of catching the issue it is trying to
>    * catch. Or in other words, quite high rate of false negative successes. We
> @@ -421,6 +505,25 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
>   	int fd;
>   	uint64_t ahnd = get_reloc_ahnd(gem_fd, ctx->id), ahndN;
>   
> +	/*
> +	 * Set a larger timeslice to minimize the engine busyness differences
> +	 * due to context switch times. The saved value is restored by the
> +	 * fixture following the subtest, so a failure here does not leak it.
> +	 */
> +	if (gem_using_guc_submission(gem_fd)) {
> +		int saved;
> +
> +		igt_assert(e->flags < GEM_MAX_ENGINES);
> +		igt_require(gem_engine_property_scanf(gem_fd, e->name,
> +						      "timeslice_duration_ms",
> +						      "%d", &saved) == 1);
> +		igt_debug("initial timeslice %d ms\n", saved);
> +		snprintf(saved_timeslice[e->flags].name,
> +			 sizeof(saved_timeslice[e->flags].name), "%s", e->name);
> +		saved_timeslice[e->flags].value = saved;
> +		set_timeslice(gem_fd, e->name, 10);
> +	}
> +
>   	tmp_ctx = intel_ctx_create(gem_fd, &ctx->cfg);
>   	ahndN = get_reloc_ahnd(gem_fd, tmp_ctx->id);
>   
> @@ -2232,6 +2335,20 @@ static void pmu_read(int i915)
>   int fd = -1;
>   uint32_t *stash_min, *stash_max, *stash_boost;
>   
> +/*
> + * Restores timeslices left behind if the test is terminated before the
> + * busy-double-start cleanup fixture runs, e.g. by the igt_runner timeout.
> + * Asserting is not allowed in an exit handler, so failures are only logged.
> + */
> +static void restore_timeslices_exit_handler(int sig)
> +{
> +	char failed[GEM_MAX_ENGINES * (sizeof(saved_timeslice[0].name) + 2)];
> +
> +	if (__restore_timeslices(fd, failed, sizeof(failed)))
> +		igt_warn("Failed to restore timeslice on engine(s): %s\n",
> +			 failed);
> +}
> +
>   static void save_sysfs_freq(int i915)
>   {
>   	int gt, num_gts, sysfs, tmp;
> @@ -2432,10 +2549,16 @@ int igt_main()
>   	 * enabled after two batches are running.
>   	 */
>   	igt_subtest_group() {
> -		igt_fixture() gem_require_contexts(fd);
> +		igt_fixture() {
> +			gem_require_contexts(fd);
> +			igt_install_exit_handler(restore_timeslices_exit_handler);
> +		}
>   
>   		test_each_engine("busy-double-start", fd, ctx, e)
>   			busy_double_start(fd, ctx, e);
> +
> +		igt_fixture()
> +			restore_timeslices(fd);

in the unlikely case that we ever add a new test after busy-double-start 
and we run all the tests in the binary in one go, the new test will run 
with the modified timeslices. Might be worth calling restore_timeslices 
from within the test as well.
With that:

Reviewed-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

Daniele

>   	}
>   
>   	/**

