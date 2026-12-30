Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88262606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 10:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GFWZnIyT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3227210E0C8;
	Wed, 30 Dec 2026 10:37:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4679A10EB7C
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 10:35:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798626948; x=1830162948;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=kE5l5H08MuXXBX44+48hMyolZNwyUHpcajxbyw351oA=;
 b=GFWZnIyTFV83QSLCjaBUxK8qdBYlJIlPPeRnAErftfNLXuuiinAhT5c2
 /H1xvzyWkQ/m02/7HE2DAnr62Gy4Uhng67oPZT9MeV6mSj2ZQk+kW08RP
 WzyHUuqfbObAWs1w9N2ciWH4usc1TVLrkQtfqDzD9AXfLNyEaR3bT2gk9
 rs1XWgRy8GxfLH+/ef9gpJjDf3Dnk3z5HR5BKXr2MYMUkBA1nLWH5FfdZ
 6dRytOO1h2FBQ7Z0YNsXXG9VxgthHwEnYhHL+0FxghvhtWBDRd368ekm9
 yGS/7S/+qgUja04x+XW4T3Nb+9f2bpFBFcYDcQe+a43qBCZQAVcHsJ5tR g==;
X-CSE-ConnectionGUID: 6L520FzpSQudycvNGhedJw==
X-CSE-MsgGUID: FU3px7zZTJq9ezEEr+IAoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7440421"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7440421"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:35:47 -0800
X-CSE-ConnectionGUID: tu+HvYKxTZ2Dp1loPqFpSg==
X-CSE-MsgGUID: SxYCreVyQW6TK8kXOlFyMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20407681"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:35:46 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:35:46 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 02:35:46 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.59) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:35:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RPqR6Wnz76uQ9eBffMI4uBRo7v25jTh5iXYc2FoJb2i/gZ+FHHIBTeDrZWKsTcluK+XNCF75orHfdshK28yuV7t1lWs+7MbMzkoFzzFN+R0meiGsvWF2e/JWw7blHKiVEgxESMZbsyrQVUSWmfY1bfR3lZT7oKdlsSF+lgKlDNVp0EbApLyNQr6JKCjc93L0rq8mwPnIr5UH5/Q2skaYl7Vba9G3QsFdUi/scpWl5JY1d+lzoSy8+CR5G54Yu/l1wJknENowt4QvOJE5weaEs7xtHZVeqb7/K0V3yovxPFZ2dSuBCAcN4SW3y2QnAimOZuUTYC+T8T4rkU3r+qKycA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kE5l5H08MuXXBX44+48hMyolZNwyUHpcajxbyw351oA=;
 b=eCE9hqDW/JWD4Vh13r+VpAAzVBB2uPChuqo2COnzCTtXBXsQGEyKqcDpa6UN+88BTx6bR5i2JA5ypdKDUY2nkwIsUMuSx/1+Z9BpVGBPMKDJBYwDZlPLkchFR1L9OxfDyLhd4UNcl6yU11FfTuXOW1zDu/jiFwVNm+27eW2C6+sKmO7Mq8YyiyoDlesEnaexXLp7TvubFB/goy3QMQvLsXm5zqT9rUj6Hil8lsVaIrPkmjhEBPjYhcwHLWahXyebZJX8HPz5VLqNK0FL2EgMPtSrhtAM+HCGF5j03Y/hLy/t1+xcobPMXxzoxmIDW59d2zCeYMxxFwOuuRTtsPzSxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by DS0PR11MB8763.namprd11.prod.outlook.com
 (2603:10b6:8:1bb::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 10:35:43 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 10:35:43 +0000
Message-ID: <173c0e1f-e848-4082-bd04-9d1d0efcb7fb@intel.com>
Date: Wed, 30 Dec 2026 16:05:34 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t,v3 2/9] tests/intel/kms_dsc_helper: Add helper to
 force compressed BPP
To: Swati Sharma <swati2.sharma@intel.com>, <igt-dev@lists.freedesktop.org>
References: <20260911210709.943683-1-swati2.sharma@intel.com>
 <20260911210709.943683-3-swati2.sharma@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20260911210709.943683-3-swati2.sharma@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0067.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::6) To DS6PR11MB533224.namprd11.prod.outlook.com
 (2603:10b6:8:46b::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|DS0PR11MB8763:EE_
X-MS-Office365-Filtering-Correlation-Id: 4551da55-c3e2-44df-eab7-08df6660a775
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|11063799006|4143699003|56012099006|3023799007|18002099003|22082099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: WP1aYCGBWtavFy2rfMpEutiObuDryaxou4+s17BSMv8sH1kbeEenGcpVbboBxvVHM74FlUx7iFXhFvRj0zibQVZ21UERRkBVrbMNkhSuU9BbsiYzs9N+M+JiCq8x1RxZGB6yvFVkhpO8dwFhqFsleE/Evk3Esy+VFYuOPCST4vjt6zUCs4D/9tDgSLH825/1bkjsz6En6PGjBD9F78RedzN58YQQ92frehdcwidlH7o3Jq5L3Av5FPubqi2k/AB3CROP01OV4tBwfPmdhL0rh/Ggu1TK5xfTAwc8/T+yPxbS9VuBMjIcUfII4IcBTiJyg+D87YTbgpP+4OhceTOyYkglukXeR3ipLz1irIXwUsjX366hhIUmTrWAE78SLZ5X5Q0y7SPMJr7wVNasmn+VlSRtEcC60jG5Fn9FnoygxVU/2mnE4M6wI2jLDIO+ecBaaxyKRp9QgRaof4Lq0zChy98fww4Eksl7FCf05DPCKRAd1F7POwAyv3xfBDQU6TFiOvHbxyIUnSh9BYx5hvbXlvCTbwhvO2A2SfBpNM8Fj2D6wIJeoE+HP06DsIhpigOi43I5znhgrVnSdsk0DOJnTWVt4DWmiOArJHjW6Jl+yUYxZA2t6LuSJpsyTmQWCLYYiGeMrAH3wSNZp+4+mEGAD/A/FngScL55FhaLAbbUsxM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(56012099006)(3023799007)(18002099003)(22082099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NUcwaU9KNVdpSU9udkJxV1B1RmkxTU5selF5cUlNdkhOcGtDZzNNMTExQzY4?=
 =?utf-8?B?WlQvamM4N1lSbExzUlpTajBvZWtyTzdQWkJ2N0RyRWVTWmZucVZyQWhWZlk0?=
 =?utf-8?B?aVVBVGJ5aVhUMDdDQ3NaYUFtaCswNmdXYlJnZjJ4Sm9HSlluUEtyNklkYzNT?=
 =?utf-8?B?dXZjT0RwWUkxZGhWa1NpcGJ5MC9QcjJQUmcybk1mL3pnbFhrdFo1NlhNbGtY?=
 =?utf-8?B?SDJ4SWtOQldaYmpteGwzTVJLcnVOWDlwdmt1RktnS2k0Y1g1c2xNcU5SczFw?=
 =?utf-8?B?NjByck16NWNQcEpWYU1KTU9lWWhlL0psMFpOY0psWVNmVjlvZGpJRlRHTytx?=
 =?utf-8?B?WUc2TGFmVnljNlRNR1VLbGlQeXJkWjdNVk5lU2hXZWUwQWE3RHpBa3liYlJ4?=
 =?utf-8?B?UVRzNGJ5bk52ZkRzQnJkVncrVlZ0K0lLQjcxbTlXQkltVFp1SE9pVUVyWDhx?=
 =?utf-8?B?aVVocmE1V0RYK25NZUlmS2tsVkR0WEFqSkQwQWVtWng5QURTWUxFV01tckg5?=
 =?utf-8?B?UTNtUUQ4dW1SMGNhaDNna0ZCVnRFdW5IenlveGJtK3ByMGRSTkhBOTZnN21h?=
 =?utf-8?B?YVcyd1NOZkdoRTNoR3AyU2JCZ2VjRmplWVBLcGxJdWNSS0RrcGNaSjE4N0pz?=
 =?utf-8?B?ZHozYVBqeGo5ZC80QllZbWVyODB4YnBNYWptcHFiUFRSQ3FoMGFQeWRBTTQz?=
 =?utf-8?B?bnFUeVE0ZjkwR3NmcURiaGVjRHVHUmhCUUVMbyszQkhOTm1BRUpCU1VjN090?=
 =?utf-8?B?NkZSMW9ZaDVJNTBBamlQbW83NDNUUFNrL0YzV1hVTUI0YUVTNDkwZnFnVEFT?=
 =?utf-8?B?N2MrUUJHd3R5cUxhWmRHK3F4dnllSjZzWlZ1Z1hCa0tLR2NwMVdDeFZ6Ulp5?=
 =?utf-8?B?eTlVaWkvckZUQ1NoWHFMOU1RSWpYUXZyWEZVeHhxdktzM3FxVjRQY2RuNHdW?=
 =?utf-8?B?Z3g5L2hxQytsaUo3eHRETDd6R2hyTTIybU9tMHBlK0hiQm9VZ1lLY0hQRk1j?=
 =?utf-8?B?UVNGVmlWSEloMlc2ZU5YMzlwWVlZR0JMeXlRc2Jpd2xiWFdsVDQ3V2FtRGtP?=
 =?utf-8?B?alBLbHMrRnRJU2FwVjNWU1BXbnNiSnFXOGlMNjVYb3JLWEFnNFdyb2pnOTQr?=
 =?utf-8?B?K3Jma1hEUFgvVkZySzdBWHZ5dWY3NHRmS0xaZ2REZU85UU1uSXdxd3dXSXVO?=
 =?utf-8?B?YWJXV1ViamtmU0JuSS9aaGF6czJCQWJDVExkNEdSY0dPTWpaT283Y2JUUE44?=
 =?utf-8?B?ZUVlamdOTmpzdFJUZzEyVnlEODg2VGxvbU91d1VCbW9lUXZkanhpaks3VXBF?=
 =?utf-8?B?eHdySTZFeUxEZU1kNEk2Q0U3TjMvMHZSUStQUUVQQWxyd0V6N3JRRnl6b2RI?=
 =?utf-8?B?dm5jUVRXVGNxSlBqaXJ4VHltb2lRQ3NBVm8wWmNkazJlbmhzdllnQmhVbTVo?=
 =?utf-8?B?c1pOai81dGpqUmdmakYxa1h6WnhwN2l4NEpFeFNza3lSN294bmYrak5MeDdU?=
 =?utf-8?B?aUk4ZExZMUNWWThPckpsTmNKRUVjUXVOUmZudkZzRFBWUFJReWZTZzkyNlJJ?=
 =?utf-8?B?TVFlQXlnQVlVM2Y3dGZYL05PVW5Oc1pMQ3liK0dkQ1dFaUZEcWpSbXRRWU5B?=
 =?utf-8?B?eEVxT09kMitkZEFQT1RNK05vMUpPem1IWHlnekYxTjAxbFBaQmZSNGhQTUJl?=
 =?utf-8?B?WFg1bTd1OFBKbTZBNTFBVjJuL1IyV0UzWTA3ZkRYSzNPYUxLSFVCbTVPZ0xp?=
 =?utf-8?B?TVkzYzJIQU5TVWwwcTdaUlF4dWNieXJVd3Z5dHRHaVQ2b0VTYXpISlpmTEJj?=
 =?utf-8?B?RytKVVRMT2hBdko5d3ZYMkZrRmYzRG9kQVc2TTdtRnAwakZ5aHB5bG05Ni9E?=
 =?utf-8?B?L09kb2YxdlF2bC9UVmJ3Wnhwb3NHN1JBNVRjeVhKNVR0WHd5ZWNubTV2Q2JK?=
 =?utf-8?B?cHFBUTdZVG13TzZ6SnpMbFBVZitBNldLN3hwOHFOWFlrOHdValc5eGpLRlpJ?=
 =?utf-8?B?YjlzNCtkcDdVZjd6NFZSbGJ6T3VDejlCWlNNV1VteTgvL09lSm9jN2RkNUdT?=
 =?utf-8?B?aGQzZURnalpIS25mSHd2Q2NjUzZXT0M5Wk96djlSWGtXaUc4Y1Q1K2hManN0?=
 =?utf-8?B?Q3FpWFNLSlpLV1FrSWJvYUs2dm1vVWNNMkRmblRmYVNIemxUUFZRYzVlOXUz?=
 =?utf-8?B?eUE2aG93S3FxK2dZczNrTktuRFJZQWpjYXc1U3JiOUZRZUdxM0lETnU0b1BJ?=
 =?utf-8?B?U0RkWVZtNUhGZU5XSENybHpLazNoZTNWbU0yQlVSdW5DdmlaTExvckp4K2Vy?=
 =?utf-8?B?N2tqdmhydkNEZGF2OHBPQStpcllmMnF4UW1SWU1md0xpMThRUmVyNG1rQmRQ?=
 =?utf-8?Q?0aLpc/sVGTgrRbLo=3D?=
X-Exchange-RoutingPolicyChecked: ICpw6gnfr+sDE7Tpe1glG/Hod2j5Jzt75j5MpTZW60Sqbgzm+k8w6XxA2EE/LKlS8IQ+7fm1MJbe+tcXrhU8U1iIPLmebXMjH4jDTWRrppbxGEqcsyQzlqEIgzpj4xgTlrZjwcMgut0rxg+sWmxjZ8J/HXIT1wziaARzDH2NWOEV7KcyZ697b4OyFS8Oo8cB5gWA+XsqksY8fxJrbe4ikpFSizS5yu8WIVagK4SYr2qoIH7NwhAsS5unBSiS5P+0Yt24dTug/cGhpZRC+u6HeJy4DwS53BbuElkbhNUPh+3viOAfKp4Uu1/p9oJIGvh6ijAqYkHc5ek6IdkbspiZmg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4551da55-c3e2-44df-eab7-08df6660a775
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB533224.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 10:35:43.0656 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NwZvjUyco8RhODI9G0Rpc7V1ZdKi8JeJkd5B8ThbMxmhXy5WkVaN43knHM3vGeH/UTMK66mo5pkQUxuX+z+Mtcm5as/BJzXKsM3Nh2tlI0M=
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


On 9/12/2026 2:37 AM, Swati Sharma wrote:
> Helper function is added to force compressed BPP.
>
> v2: Rebase
>
> Signed-off-by: Swati Sharma <swati2.sharma@intel.com>
> ---
>   tests/intel/kms_dsc_helper.c | 10 ++++++++++
>   tests/intel/kms_dsc_helper.h |  1 +
>   2 files changed, 11 insertions(+)
>
> diff --git a/tests/intel/kms_dsc_helper.c b/tests/intel/kms_dsc_helper.c
> index 9f581758f..50de12fe1 100644
> --- a/tests/intel/kms_dsc_helper.c
> +++ b/tests/intel/kms_dsc_helper.c
> @@ -29,6 +29,16 @@ void force_dsc_enable_bpc(int drmfd, igt_output_t *output, int input_bpc)
>   	igt_assert_f(ret == 0, "forcing input dsc bpc debugfs_write failed\n");
>   }
>   
> +void force_dsc_enable_compressed_bpp(int drmfd, igt_output_t *output, float compressed_bpp)
> +{
> +	int ret;
> +
> +	igt_debug("Forcing compressed DSC BPP to %.2f on %s\n",


Agree with Sowmiya, let's use %.4f in the debug print.


> +		  compressed_bpp, output->name);
> +	ret = igt_force_dsc_enable_compressed_bpp(drmfd, output->name, compressed_bpp);


I think the main helper introduced in patch#1 to write the debugfs 
should be made similar to i915_dp_set_link_params(), which uses 
connector_attr_set_debugfs() and igt_install_exit_handler().

This function would then just call that helper.

But we need to ensure that DSC is used here, only then does forcing the 
link bpp mean forcing the compressed bpp.

So perhaps force DSC here, or at least check that DSC is in the forced 
state.


Regards,

Ankit


> +	igt_assert_f(ret == 0, "forcing compressed dsc bpp debugfs_write failed\n");
> +}
> +
>   void save_force_dsc_en(int drmfd, igt_output_t *output)
>   {
>   	force_dsc_en_orig =
> diff --git a/tests/intel/kms_dsc_helper.h b/tests/intel/kms_dsc_helper.h
> index 542fe46de..ba616468e 100644
> --- a/tests/intel/kms_dsc_helper.h
> +++ b/tests/intel/kms_dsc_helper.h
> @@ -24,6 +24,7 @@
>   
>   void force_dsc_enable(int drmfd, igt_output_t *output);
>   void force_dsc_enable_bpc(int drmfd, igt_output_t *output, int input_bpc);
> +void force_dsc_enable_compressed_bpp(int drmfd, igt_output_t *output, float compressed_bpp);
>   void save_force_dsc_en(int drmfd, igt_output_t *output);
>   void restore_force_dsc_en(void);
>   void kms_dsc_exit_handler(int sig);
