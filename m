Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB8F606A32C
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 23:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lGC5+0dt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1233310E650;
	Wed,  2 Dec 2026 23:18:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5716C10E158
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 23:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796253396; x=1827789396;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=GZqYh0mHIXUnuyVl4esj8bFa5zzrjE6zjrbTYaQXqKU=;
 b=lGC5+0dtLT1WkDk/KdCluI+EhiL0Xx+3rMw628pVd6Xqa7JSxywA2b7Q
 61TiNmbgFkvyDnu+zrlr3FjMhqlfoM5Ix969uLNwyK4jAoFQdYVEHGvd8
 1YA/8rqSYP0x8qUFqRaRx257atSDzxm9bj9y95RaNUJUtxjc75vE+4eB8
 WmHV8/0jD2JX0WIClKtkfBStcQztJkv01c3cXoycrtjE67KrX/EuRPKiI
 Ej9IP3+2uucoY8KLhwPUf/jfnddA/oI+XyrXumST3COHFOTCfmIdvfNDG
 GwwDnYrxoedzOtiwLOIQKjLBrYZwlMle5WQyWDKHAkBQveeI9hPxHFeU9 w==;
X-CSE-ConnectionGUID: t0iSsA44QBiRn9OBg5wNfQ==
X-CSE-MsgGUID: XPZv6hEbSo+ai7Othuk/OA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5134289"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5134289"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:16:36 -0800
X-CSE-ConnectionGUID: tlYYMpbBTRKlIpd9Ia1vlA==
X-CSE-MsgGUID: ILM0G+tLQZCpVtTpyD0r6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5127817"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:16:36 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:16:35 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 15:16:35 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.50) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:16:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TO5lpO4D+hbH+KeX9gD6nJ5JXWksLSofYwXbTKVXBZVpAGXyCqq0XlQOW71FpZ8CvQYdSsXKdtG75S04qCUkL9Bz/qDd10oZMNbSA3HdYm8SYYU5ENS4zgroe78BqnAtBItLGBK5VEKxKQrizeytdGSugIuBCed7jSKkWLokBh7eh2g4Bl1pFl6Q5uqFVQRSlcCpdOsoOONfG3PulZKfhq5hIAeOkDpSba8KSoqUPIR9ovWfFyPYc3YeUpgoapk6d6aRxD9STzLVvUK8YIKE2Ha8sdfuExiX9Jgw3aMkbjXEWWnA5Z0htr+uKu2/9JG4tROV/lqoInl/sdgWv4CPBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GZqYh0mHIXUnuyVl4esj8bFa5zzrjE6zjrbTYaQXqKU=;
 b=f2aKntimFK/hJeri8PL7SmYd7unKBN97jcFFRVTvLT2OPN0wWQNJEzgkNDMp7RGJo0sUjdjspewuWYMfDu+geAFPQFcvGK0uEemrDYnVJ51uJZcygR3/Ik3xckPYmuNrooxbmIwzv4QKZYEH4J5V91LMork2xzlSvzBpvXC+u6kiqL+KqHubf+fo/KVzmwfw3pACFc3C8v98qTAnMFN5zg2TQPGxbe97YBHwDKgKFBxiZjDBQpv4ifVALwoxyKmRovJoBKHqEqWUSYMNbtGqOBR87JSKlX9srBDCnxXUNeYu8/BInf6PAyLnSCUhLllyzWxjzwdi816+SEw8tpcFTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS3PR11MB619106.namprd11.prod.outlook.com (2603:10b6:8:43e::11)
 by DS4PPFEDAA4523C.namprd11.prod.outlook.com (2603:10b6:f:fc02::5f)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 23:16:32 +0000
Received: from DS3PR11MB619106.namprd11.prod.outlook.com
 ([fe80::3637:8d63:f875:b4ee]) by DS3PR11MB619106.namprd11.prod.outlook.com
 ([fe80::3637:8d63:f875:b4ee%7]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 23:16:32 +0000
Message-ID: <2af6d0d7-359e-4326-8a6e-92df2bce897e@intel.com>
Date: Wed, 2 Dec 2026 15:16:31 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] tests/intel/xe_pmu: Wait for stable C6 in gt-c6-idle
To: Zongyao Bai <zongyao.bai@intel.com>, <igt-dev@lists.freedesktop.org>
CC: <shuicheng.lin@intel.com>
References: <20261119005009.364632-1-zongyao.bai@intel.com>
 <20261119005009.364632-4-zongyao.bai@intel.com>
Content-Language: en-US
From: "Yao, Jia" <jia.yao@intel.com>
In-Reply-To: <20261119005009.364632-4-zongyao.bai@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY1P220CA0043.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::11) To DS3PR11MB619106.namprd11.prod.outlook.com
 (2603:10b6:8:43e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS3PR11MB619106:EE_|DS4PPFEDAA4523C:EE_
X-MS-Office365-Filtering-Correlation-Id: c67ab09d-c2f0-4b75-f4d2-08df50ca4db4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|42112799006|366016|376014|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|10067099003|261021123027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: P6k5i4lg0rVuDxq7aLmj762lGkwBHNxQVbENZRyN698mei4jkE5DHt2HU3X+xmQBZR2R5lmgH0F5E7RfEDxTGdgHFkMJWapRU1qwiaVfpamgzwea96KoKNw5scGz+1tVQK5MyTTNYc9+qn+MBioP9vqus4JMxH/F1gTa6FHfeCS+RH+pcRIc4c0xsLc8eLjrShaynkiNOpw73EuujuzVqYZBqpKxqvRtjEXR5w1R06mXSXRHCXaXTa7P1rzT/rmNkxoUQiVMCe6qVRQq68zzB9KqV3UCOq7UJHVxKAhjkIFYkKf9ohtEF0iC8DFGeqZ/WwBbJA2xTH0RFJiPavTWKx1wdRlqsdiAUV9KdeTz03BZhFF9ObVX3jnWdGxMBH/fNb3M39Qgi+3vs4Oa2XyFohuqMEfazl7x0WcHiOC5zvMnRdUSIT5xbiMPVzvtJ8Rj/7CO9ThnAdeirzVUyoHcqzKOGC7DJsel+1qJMu9Yf1JbTZnD8RPgRqGNkcE2qEvhZS/IJw9Be/hhI1Z1t5H5DRuRr2/xd2jOuVZVCr6qf2jZBuR612n67mRHBuYwBS24Asy1FDYLBvzTnklULFL7YiWbHRoQYBTqND+nuTn/sC4DjydrlwAlWudNJHcnqJW5WHkiKtA1N13h43OOuqNKtd09Tq1fxC56BxQKvSUdFLM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS3PR11MB619106.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(42112799006)(366016)(376014)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(10067099003)(261021123027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d1pZMnVtaEtOeCtHdjlyLzN1ZVJzRXd5ZnhWOG1ZZXlvWmVQVndaVVBXWFAr?=
 =?utf-8?B?Q3ZIdVNZOGZvRTRTQ2JJOHhjWHhaMlR4SXZoUDAyNGp0eG5odUM1V3B4bStE?=
 =?utf-8?B?R3djNEV6YkE2bXBjZFIvckx6anpWUVlMbm1ieHg1MVFYbmVRK2NheEFldVRn?=
 =?utf-8?B?U3I0SjlmQlBqZjlzQ3N2ODByVEVKa0xBcE12ZExNOTVuSTU2Z1hTb05XVDFY?=
 =?utf-8?B?bU5hbFJQS0FVcGtHbEZiMWZES1dHa2E2TGc4UW5iQURraWZrVGVYaU84RDZr?=
 =?utf-8?B?UTdQRHpXRnNvNmN5a1VhcWxWOXQ4VExmRFVYTTJxWnRsL3RlOGpHaklNOFBQ?=
 =?utf-8?B?ZDh2OC85ZW5POTFvUmNEK0tZNnJXeUVmZ2hrUUVmQUFQUzJCQXRVdXFyUDh3?=
 =?utf-8?B?cSs3ZG9POFdXM2c0NU5ycUdhRmNZbTZwTG4vdUNLMXc5YmR1T0xZeEgrZU9P?=
 =?utf-8?B?dnp5cXRlZW9RTW9EdTYyUy9Tck1IUm1vVVhuNmJCcGxsZE1zd09kNXdDUjBj?=
 =?utf-8?B?WGdvTG1EdFR4SnBMTWdzRmJRZHJ4cDBFYzN6RkE0c21WeXNvRlk0QVR0Qmgw?=
 =?utf-8?B?OVYrTnB4ejhvdXBhcHZVbU1YOEVlUHNSTTZaa0VsSU54UzZDdUN3eC9UU2VC?=
 =?utf-8?B?V1JyL1lIcFE5SzJtTFB3ajBmbDNmTUFGaGtkbWl6VVdmc3cyZ3VQZkJhK3NM?=
 =?utf-8?B?V093TFZMNzBTS2VTZVNOenJ6VDFKNjZiZVV3eHhrNVlEQVlNd1g3amlzcFg0?=
 =?utf-8?B?bHR0VWYwM2RSZTNrVUV3NlFnTHFIb2R3OXBvOXk3R05hMEJQdG5QSEM2Zmdm?=
 =?utf-8?B?MGx4d0hRU0hGVVRCZHgwbGdhcGFYcUJQdVJ2RUVJdVJtNkVBNXMyajYvL29i?=
 =?utf-8?B?ZXgzeDFHbUlJU3ptN2hzSW04QkM2RVBDckJ0a3B3S1FiZWxJVU5iWWtiWU1z?=
 =?utf-8?B?bFFGYlRrMk9jMU8ySXJ6UWducXRJOWNDV3AyTkh6VFFXNkFlWEM3RDF1bHp1?=
 =?utf-8?B?TUpxdkJ0Y3FSYktNV1FTRTl2YUp2VTJmeE1Vd2NZeWlpMHpLSDdnSEUrYTlR?=
 =?utf-8?B?RE02WjRibVJ2UFVJVkVULzVHOHl6UTY5WVFIRElTbS85eDMzQ21aaHQ3ZDJM?=
 =?utf-8?B?TWNXK2hPeTR2MkFOMUo1bUpxRTExbklVQ0llZ1AzN1NOb3NBeVlvSzdQaXNU?=
 =?utf-8?B?UUVoWHJ2WU1QQ25zcDRvclJVa29xSUV2d3Y1V1lHUm1NbFJPQi90Z2lkekRH?=
 =?utf-8?B?NUs4WWFHNGFVcWFyZlRCRTh0Q3VTUXlvRklXL2ZjUFMxWlp1U3JMTk1UL3Qz?=
 =?utf-8?B?aWtTancydDR1amM4WmcxcTBmTWlqdmtMRFZSQjRGaUM2WlRIMFd1MnVidDR0?=
 =?utf-8?B?bG5GaFQwd1luVXZDcmVFZWZxQ2d2TndSdysxb2FNdFdwektMNFlzaG9qVTVF?=
 =?utf-8?B?Y296cGdNK05mRHlzTzRFV0tnaE11QkNVampJTjY5d3BGcnpzdlhjWUlZT1E3?=
 =?utf-8?B?d0cwb0c5cjc0UjE2cXRVT2lFNE5TUm9BSktIUVBrNDR5OGxLMW9jUG92WXhF?=
 =?utf-8?B?K2twbWE2bFRvZmhuWHkySS9hMitxa1hyRW1UbHdXa2c0MXhFYWtaWm1JVmxt?=
 =?utf-8?B?UDNKTkNMUDNoQkxabVZDaFJSK2RmUjlTcTlpNEtGV2hmejdPdS9wWXZMMUJk?=
 =?utf-8?B?Q1h6bmRPUWxUZ0oxdEpDZllaKzgzK040UGovaGxFRFUzR3d4OEtDUVBvWWt2?=
 =?utf-8?B?c3FaNDEwcUdYVkI5MzFaL3hzam80ZHEwVUFicHlCMFVCd0hXM2QrWDJmYWc5?=
 =?utf-8?B?bUVkWGJuTitMa2ViR3pmT2UvUDFpb1ZacFpaSHlONGQ1bHlvV083d2xLS2Zu?=
 =?utf-8?B?N0RGRHRleStwV3IvbjRQL1BTWWJOT2VFVzU5WFRpb0U0cHhvUHJyZG1NQnR3?=
 =?utf-8?B?aVkwdE5ITURPK0lWV1V5WEFxQ0haZnVpZkRJUzJ3cStXdStoRGJRcmZ0ZFF1?=
 =?utf-8?B?bTV1UmE0QSsyR2x5RFcyeDVZWktvcGRVaGhCTDVlaFZNa2RMYzE3QmRuV3JN?=
 =?utf-8?B?MnBubnl5QW1LcFFQTWJYa2htTFpNd3ovRlI1My9CazA3OE1Idi9KbHFQU3pH?=
 =?utf-8?B?SVJ4RHM1T0FrVldLQXZBRmxMV2x1TzQyb2pjR3Q4aURQZXNXcjZKN1Q4Rito?=
 =?utf-8?B?cW1jVlA2SThSZ1VERXJ5VG05YnpZUG9LRWlXZmw1d0RYZ1VwdkwySVJuNjNj?=
 =?utf-8?B?WitXRVovOTB5MTYzZ25lWnU3bUFVcnhVN21QNVBsc1dhbUVSclYrMzFPUm8r?=
 =?utf-8?Q?UXHj//9Ff3QBMLTSgL?=
X-Exchange-RoutingPolicyChecked: aU8hFHm2fE79Vdm1nUjVp6v/xJFC+qDgy/v/2IrMmjueG8Zr5vzQlltPyPVJMK/80UTM32fxa7o8L0HCi8kELvehbOzqtT3GHBD/UY/7lTZS5jqJQNNCfwGRVCNLGm4oO4PSTjZ9IIo8iM+78YJfQKuce4DIKdf89tPv40ISa09Pvjrden60QF/p/UtCG4Rj7TnONeoesFSCLf0Fdb7jsS9oiMOs/kqcD+0OH+FQj1OYpXgpPfLIXNmgvfMfTdtl309/YSZLkWC5BjM4zNwS2Kfc/cGQqNs9K3H1kxdVLxTcU8zS9QnWxzcExquV23pAurTgrrbSs7Im4aTKZ6V1kg==
X-MS-Exchange-CrossTenant-Network-Message-Id: c67ab09d-c2f0-4b75-f4d2-08df50ca4db4
X-MS-Exchange-CrossTenant-AuthSource: DS3PR11MB619106.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 23:16:32.8074 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jiK14hHnjfTfjJGq0NwCTz4AtNKgyO17rK7OqqdQurkicJbZmuh/griacMMQ3vxg9wrSLikGQQgDBgxwB/JyNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFEDAA4523C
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

LGTM.

Reviewed-by: Jia Yao <jia.yao@intel.com>

On 11/18/2026 4:50 PM, Zongyao Bai wrote:
> Same as for xe_pm_residency: a single transient visit to C6 does not
> guarantee the GT is idle for the following 3s measurement window. Use
> xe_gt_wait_c6_stable() before comparing the increment of the gt-c6 PMU
> residency with the elapsed PMU timestamp delta.
>
> Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
> ---
>   tests/intel/xe_pmu.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/tests/intel/xe_pmu.c b/tests/intel/xe_pmu.c
> index de07c2236..31b5cbafe 100644
> --- a/tests/intel/xe_pmu.c
> +++ b/tests/intel/xe_pmu.c
> @@ -878,9 +878,9 @@ static void test_gt_c6_idle(int xe, unsigned int gt)
>   
>   	pmu_fd = open_pmu(xe, pmu_config);
>   
> -	igt_require_f(igt_wait(xe_gt_is_in_c6(xe, gt), 1000, 10) ||
> +	igt_require_f(xe_gt_wait_c6_stable(xe, gt, 500, 5000) ||
>   		      xe_gt_dump_debug_info(xe, gt),
> -		      "GT %d should be in C6\n", gt);
> +		      "GT %d should be in stable C6\n", gt);
>   
>   	/* While idle check full RC6. */
>   	start = read_idle_residency(xe, gt);
