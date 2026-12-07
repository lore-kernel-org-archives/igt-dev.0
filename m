Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6431C606A32F
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 18:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jzGnnTfp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF2BD10F572;
	Mon,  7 Dec 2026 18:07:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1157A10F56C
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 18:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796666809; x=1828202809;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=sv1mN1U3ksNY8UXNkkh4PwNjbArRVlqpusNfmnVgzrg=;
 b=jzGnnTfpEaSItpUcT4+peIRjXJxBBZC8as9UXhWWwIPUb0EqZac49LtH
 8JQWYdblTpKYu3AL0U2LK2CAHwSQV8cO3X8n9WDJbKGe++Oe2qwrUS489
 sSTIIM4pXoS8R3lGWpSIU6FHoOrRCfUCuJBvsKbtoRXm6HPs5mQ+w4E2W
 9MpQ4P0yTIcUA6a2y8+BwbgZ3YhM19XA+dh7urtzr7X2udfuVfHYklwie
 DLVPRz2IlMO+s574Upm/LfkS39F4ntHMSmdvF8j2K48HyStDDgQo63jGJ
 2XGVwuWDfCVT8XiJiuuoWKBm5UUd+yxzTlo18zp4heIu6MkfXsm6Vlw3n A==;
X-CSE-ConnectionGUID: ZMre+WQ9QO2YcqAQ4LD7rA==
X-CSE-MsgGUID: SH3keVT8SR+B8Z/67QwFTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5506308"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5506308"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 10:06:08 -0800
X-CSE-ConnectionGUID: E5L/FG2xTVS51X43Vsfj4Q==
X-CSE-MsgGUID: HslaFEVGRHGzOElYSMwlzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14624474"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 10:06:07 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:06:06 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 10:06:06 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.65) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:06:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F81OY87dUJHITk9wxs2nduIMLgGH6iPnLOSJjiAch/jvAp4Zh+xIQ5idb0ru/8HGPAdikYfVT7vULgFhjysIJoxP1oSID5LnqfvmJkgcZYNU5Q6rC1RyMTTEIdDIF2RFMnhiloIYqs6ghVIcaR+0+hSSdEKTqkpvrXn5vgrEtz6Nlfwh4pFrsdvka5onyfG7nLkZFOi++xNYPZqNJWEDKTo/TddbTeNkHlKSMWUtxuvgMNqustGMNTq5kKut5hICmp7NUWQw/bCOWGfXOiSGH4wWHOxRkbv48CytIOkA5ktrHCOqOz3ZyPzaMaamLnsIbn84qvhgICB1t9baDiPXUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sv1mN1U3ksNY8UXNkkh4PwNjbArRVlqpusNfmnVgzrg=;
 b=W90nYKzcIh0htoDv8pn15VzbMaXfgNv/hbiZWZWapD5daAQ0JbOAs4fncJGnH1OyAWmTD6ngVUuRlv5Fm5AJ9Dm8mo3BmNEH5adhBVNkC+4R94zLYguJzq7LgB0nTIcIo6HwGIis4Zu6UYm2JccgBBOdCO1d0e6zz6XNO63zpmcfz6A7G/a1glSmxNKxW467SrqJqlvVgd4g7WUBJRNAbhzaN0ek+AO5aZf31xRbFJbsT5B9AMdUNSZnYXsxMP1R2VjipI1R4HTZ/PxXFWie6ThjnHXp2kgkhDrn7ikmF9gTq6QccMPYRh2dBZiZZDOzGQ7Byfa1J1tR3JguhI7Arw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB7137.namprd11.prod.outlook.com (2603:10b6:806:2a0::14)
 by DS7PR11MB5966.namprd11.prod.outlook.com (2603:10b6:8:71::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.7; Mon, 7 Dec 2026 18:06:03 +0000
Received: from SN7PR11MB7137.namprd11.prod.outlook.com
 ([fe80::bb7:84c4:2cb5:a3c2]) by SN7PR11MB7137.namprd11.prod.outlook.com
 ([fe80::bb7:84c4:2cb5:a3c2%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:06:01 +0000
Message-ID: <67e340e4-5214-45b3-b95d-2fe231cd492e@intel.com>
Date: Mon, 7 Dec 2026 23:35:54 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 2/2] tests/kms_vrr: add support for full range refresh
 rate testing
To: Lee Shawn C <shawn.c.lee@intel.com>, <igt-dev@lists.freedesktop.org>
References: <20261123072409.294287-1-shawn.c.lee@intel.com>
 <20261123072409.294287-3-shawn.c.lee@intel.com>
Content-Language: en-US
From: "Naladala, Ramanaidu" <Ramanaidu.naladala@intel.com>
In-Reply-To: <20261123072409.294287-3-shawn.c.lee@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0153.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ac::14) To PH7PR11MB7148.namprd11.prod.outlook.com
 (2603:10b6:510:1ef::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB7137:EE_|DS7PR11MB5966:EE_
X-MS-Office365-Filtering-Correlation-Id: 16e06a34-04e1-44ed-67b9-08df548cbffb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|261026121527099003|3023799007|11063799006|56012099006|10067099003|261021121427099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261022075727099003|261022113327099003|261022105027099003|261009221727099003|261009223027099003|22082099003|6133799003|18002099003|4143699003|261009220027099003|261009221227099003|261009223327099003;
X-Microsoft-Antispam-Message-Info: 8sESt8B6H7cevJcAPoyGf1IP0beQ3U6FjEwV7AxXEtsIsEN+EhdX7v1KGE+OabojtrKdIP+re0/usCH/zWAVtkQLC7s0UZSYJPV2u1s6FeWG+gRpmle2xra05/ucMpBgHDWJMpZgyePZERvGaA0u0cKjXFseQlijmsTbtXSiW6RMhN8gAaa5yN1Yj8Tpu9a4rrmHdxlcipGxl5e3KjVk091DEzwxiUsWJr2FR+XHzYiJRrRp6o0Nax9bIwOPX0Ryfcwo1LmKnvSNDbyqHRmzr9e348HJWJ+DksiYLVwrQWW2YK/Wlx/XdeYYScVQvD5phBqEwPlCuQc0K6YDQJ8Auv6NJoUDO9qDRY/cPtobA291lV3ATDt+iraSsKfcTYLV2YnAe4jemfAPu+PnElnI8ARI0WYuxlQtCFUlIUN0qx+8JiFKwvN7gpmykiv8EWHMZ69SRce4LG2yJTDgn/S4wfbkEj6imq83GfAm7vPYNi670xbt3AqYCek7ykFBCU0pp9j1SGl3e252f9prOlA7+OvqKvQ4AjOT3f9dKdWzMuABaNDaKIqa8hQElG8UJFozfJT81RBbDv6G2m5RfENF0bkbdiLdP6DGoFdakrcB8m90ilyl0hcLLdGFqlKR4maiZRBycQICy8WlbAjuUJBNQr4CVvQN8Vt4ZXPvtPedbxA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB7137.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(261026121527099003)(3023799007)(11063799006)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022113327099003)(261022105027099003)(261009221727099003)(261009223027099003)(22082099003)(6133799003)(18002099003)(4143699003)(261009220027099003)(261009221227099003)(261009223327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bmlBSDNzZkJRMXdlUS8zeDVOYk5LNFlzc1NCYUpDWDB5TS9jSVNjL0thZm5m?=
 =?utf-8?B?b3BhUmk1S1FuY1lRdUdDUmFQSnJGdDVpK0NjMjZrNHNJRkxnS2QwQkU0N3U3?=
 =?utf-8?B?U1Q2bXNIdlN1VkR4RFRSN1FqeE1NYVo3VzgxbHluL0d0L0U5SkNqbW1qcmJL?=
 =?utf-8?B?RmNMdjdiUFQ3QWJOWDFGcUNBdzZtOENhRUtkb2IzRXR2czRFeTgyeDhwUTF5?=
 =?utf-8?B?djk2N09Wdlc3TVJmRTIxWG1TSURPenRCVVdrb0JRQXl2cmp6eWFkUm9WR0hJ?=
 =?utf-8?B?REFZY0FROUZRZTBYT281bUplZEdPNVEvNmIzZUkzWm5RQ21hOFI5S2xtdkt1?=
 =?utf-8?B?TXliSXB3NnBKaDVhVEpGcUQ4YUVMb3U2UDNKT1EwV3Z4SVh2NVN3UFBqbDN2?=
 =?utf-8?B?bExrRVh4ZmZ0dEpwbmFLeDFBdzJYaE8rbWJFdWxvNzJIT21FOGRCK3p6QlRw?=
 =?utf-8?B?TFJQdUFZWVI3cDRWSkd6YzFJTmJHYWxkQnRiVy9aZnhyQ2IvOTErbXgrRWdj?=
 =?utf-8?B?V1pnZDVkd3RYVWNlT2FPL0tDdHNtNzc1bS9YVWV3bHd0enlMNnk3enFzRStS?=
 =?utf-8?B?L1BreXNJbmU3U0FKOFhVb2VnSmxCV0k4RitaV2laeXZiZ2lVaE5UbmdHN1d6?=
 =?utf-8?B?aVhVOE9WeHUrYkFrbE1jS09mRFkzMGxsQ043WGIzTUxtOENMV3lwUlllazdI?=
 =?utf-8?B?YWkvN1JSTlNkWWV5RnZob3BkTEZDVXFzbUMxdytqVFR1NW93SDdGME5zRkpM?=
 =?utf-8?B?cEpOaFRzVUdER0RjU3h5ZEdSNXU5Y3Y5N1ZOY2Y3TTZOS1JvM2t6bnhGaEto?=
 =?utf-8?B?ZGtzMXFlcHB1b1lzOWEybzduVC9YNTJ6cGMrei90WG9PeDNQUW1aVXhPK2U2?=
 =?utf-8?B?V0czcDZWWEJrbkhaRThDTktJWGZsbVNvQ1grRDZaMWJ3dzIzRmxQVklaUHNO?=
 =?utf-8?B?ZWVCTGFUWDAzWXhYc3NjdXY2RkJxTEVjckdhM0s4MkNLSGV2c2thRjVtbjNn?=
 =?utf-8?B?M0xha1pxM015S05Gb0owWVVGaTByVDRxT3FWRHFLMDVHQ29USVJLWFhRODB0?=
 =?utf-8?B?R2RPc29EOTNBNFFZZyttMzFwWEVTb2dsVmlQZ0lmdlF3SzU1bUN2NzhrU1Zm?=
 =?utf-8?B?WDhrR2w3aGJqeHY2K2lpamp6Z04zZlVYbGlJNDB6ZkZ6dnpOVTFiemhTYTVY?=
 =?utf-8?B?NG1TZE9RNURUcFNZQWdsMHZsUTdPMXpmbTMveTFRQ09YMjlNaTcwYzlqOXRv?=
 =?utf-8?B?SmlQLzgyYnZWamVTNGlDdzB2QWp0VmJMakM3c0R0dCtidzZNM3gzNXFxdTY1?=
 =?utf-8?B?SVZIdWZwaXVIRUlaWGt1VFE1TmtHUGhQc1J6ODlBTFBQZGJBNm5tSXgzV0dW?=
 =?utf-8?B?RHIrSXhwUGxEQW1ocEY0Vno2VDlmTi9kWXBuNGE4VS9OL2hrb0JSeGVlMTV5?=
 =?utf-8?B?U3l3QVNsY2dGT2lnUW9maFhwVWsya1NQZDltVzVlcXhhVmJnZFRncE9La1J3?=
 =?utf-8?B?L3RWY0dPZGV0aUZUU2EybXhpblB6Z3V3NzUzSVFyTE41UDBpUTU0ODdSajhu?=
 =?utf-8?B?UDRSVDRGMW52NnlVT2RlWUxueW1WYW01WS83amNxMjhtaDJsRS9Dd3pJRXVU?=
 =?utf-8?B?SjVROWZZd2owekFha2U1dDdKanRzU2dUdU43S2xEK3pwb0M5U2xDUS85MmJM?=
 =?utf-8?B?SzVVOUJTaHFZYjhQTmFzb1l6c3NpZklIT0tlRjhoSXpZQmJzTkFpbU5KelJS?=
 =?utf-8?B?L2RvL0tMemhQQVZ5WFpNRDA4MVhtNm9Qd01nU24zczdiUXFBVVYzVUM4NG11?=
 =?utf-8?B?d1VTeUh1aXFJUENCa1c3MmlYTzErZU4yVENRcTNWSUNVb1NLcXg2QUF0anA0?=
 =?utf-8?B?Um5ZL01VVGswcy8wVUpuVG1TYkxGLzR6ZFB1SVI1S2tuMnJCdGdPVnJ5eWF4?=
 =?utf-8?B?b0s4S3VSZm9zc2t5blpnUGZqRFhCclB5b3lIZEVGcjhpY2h0MGlxRHVYRGs0?=
 =?utf-8?B?KzEramVWQVNqQ1dwNkd4aWpkNlFLWEttbXBKMVQ1SFJkWkpGdGxTa2VTRS9K?=
 =?utf-8?B?WnNyQ0J6N3hraU5SM08wcm5sME9RR1ZHOFJIbHRWOGFNMzlnQnJSSFJjclhT?=
 =?utf-8?B?c1FveGtFVWkvREdvaVh0c2QvKzcvWlZBWnVzbExYZ1k0S21BeEdkN3ZteGdU?=
 =?utf-8?B?QkZwUFhaSDVKMmIxZnNPK1owOFB6Mk9WUlhvYnczaTZZQVl4T1lsc1ZPU1dE?=
 =?utf-8?B?SXRqSUR4SnR5N2IrVjFyb3lzU0hKZElzT0J5TnFoTTJCUzFEQit1ckpocmtW?=
 =?utf-8?B?dkxNM056RDdXWG1nZ3R3ZW1xL2pQcm52YmlZRlcrRWV1ZjJxTW9teU9rYkN2?=
 =?utf-8?Q?y2KNwCkDUW9YGFmY=3D?=
X-Exchange-RoutingPolicyChecked: UyEJnwUxf0ujNIbIiK3rdtqlYLiatWsDTu6yHW/yRo5Z5y2+RD32QS5hGW2tmVk5v+NR6yfNmqHZUKPhHcLD+vyCK4IYT6cpHndDZklw4RWJ4iEcrJkYpkBDbx6LmTjKeJvuS7ktkXVixQi8J7MocOBD+l7icq5X1TXq0TYCy6UH+pyCb2xBlAqey4B5Kp9JXrRM/9yAEyX9NDtDOmaTPxBhsMXBToMpKRkPAIi6Lc8wAe3cLmN+haIsA4IZ1YKKW1fnfGphnvwdBUex5LqZi5oTwxkoziGGULa94Mk1hQ404y3cZJIZBDpjszMVwjRLt0hQoDEypmp9jhB+NbU/qQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 16e06a34-04e1-44ed-67b9-08df548cbffb
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB7148.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:06:01.1443 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 77xTxqzjA3F/FSETBeQ0mGHqNW2FfCR4SMm+yoktXbbf6j7rNzRwSnipzo1C9J7dASy1CYCWulWD0aExX6S+rlgnPpXKdnehMgjmVMDml/Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB5966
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

Hi Shawn,

On 11/23/2026 12:54 PM, Lee Shawn C wrote:
> Currently, kms_vrr tests fixed step increments within the VRR range.
> To better validate hardware stability and potential issues across the
> entire spectrum, this patch adds a 'full-range' testing mode.
>
> When the full-range flag is enabled, the test will:
> 1. Iterate from the maximum to the minimum refresh rate (stepping by 1).
> 2. For standard testing, maintain the existing behavior of incrementing
>     from minimum to maximum using the defined step size.
>
> v2: Fix build failure by adding documentation for the new subtest.
> v3: Remove unnecessary '!!' operator when assigning to bool.
> v4: Add full-range (top-down/bottom-up) subtests to verify all supported
>      RR within VRR range.
> v5: Fix build failure for the new subtest.
> v6: Revert commit 862eb176244f ("tests/kms_vrr: Start virtual RR test
>      above midpoint to avoid mode fallback").
> v7: Not allow to run full range test if eDP display did not support
>      multiple refresh rate.
> v8: Add is_pixel_clock_identical() helper.
> v9: Add ALLOW_MODESET flag to the initial commit request.
> v10: Rebase on top of latest upstream master (commit 05c13a14f7f8).
> v11: Differentiate top-down/bottom-up subtest descriptions, and use
>       igt_skip() instead of a silent return for panels without multiple
>       refresh rate support.
>
> Cc: Naladala Ramanaidu <ramanaidu.naladala@intel.com>
> Signed-off-by: Lee Shawn C <shawn.c.lee@intel.com>
> ---
>   tests/kms_vrr.c | 115 ++++++++++++++++++++++++++++++++++++++----------
>   1 file changed, 92 insertions(+), 23 deletions(-)
>
> diff --git a/tests/kms_vrr.c b/tests/kms_vrr.c
> index 0102afe203dc..3294db8ff4e3 100644
> --- a/tests/kms_vrr.c
> +++ b/tests/kms_vrr.c
> @@ -64,9 +64,13 @@
>    * Description: Test to switch RR seamlessly without modeset.
>    * Mega feature: General Display Features
>    *
> - * SUBTEST: seamless-rr-switch-virtual
> - * Description: Test to create a Virtual Mode in VRR range and switch to it
> - * 		without a full modeset.
> + * SUBTEST: seamless-rr-switch-virtual-top-down
> + * Description: Vrr seamless refresh rate switch for virtual modes, traversing
> + *              the full range from the highest to the lowest refresh rate.
> + *
> + * SUBTEST: seamless-rr-switch-virtual-bottom-up
> + * Description: Vrr seamless refresh rate switch for virtual modes, traversing
> + *              the full range from the lowest to the highest refresh rate.
>    *
>    * SUBTEST: lobf
>    * Description: Test to validate link-off between active frames in non-psr
> @@ -115,9 +119,10 @@ enum {
>   	TEST_FLIPLINE = 1 << 3,
>   	TEST_SEAMLESS_VRR = 1 << 4,
>   	TEST_SEAMLESS_DRRS = 1 << 5,
> -	TEST_SEAMLESS_VIRTUAL_RR = 1 << 6,
> -	TEST_FASTSET = 1 << 7,
> -	TEST_MAXMIN = 1 << 8,
> +	TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN = 1 << 6,
> +	TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP = 1 << 7,
> +	TEST_FASTSET = 1 << 8,
> +	TEST_MAXMIN = 1 << 9,
>   	TEST_LINK_OFF = 1 << 10,
>   	TEST_NEGATIVE = 1 << 11,
>   	TEST_FORCE_RR = 1 << 12,
> @@ -296,13 +301,56 @@ low_rr_mode_with_same_res(igt_output_t *output, unsigned int vrr_min)
>   	return mode;
>   }
>   
> -static void
> -virtual_rr_vrr_range_mode(drmModeModeInfo *mode, float virtual_refresh_rate)
> +static bool
> +virtual_rr_vrr_range_mode(data_t *data, drmModeModeInfo *mode, float virtual_refresh_rate)
>   {
>   	uint64_t clock_hz = mode->clock * 1000;
> +	uint16_t virtual_vtotal;
> +
> +	virtual_vtotal = clock_hz / (mode->htotal * virtual_refresh_rate);
> +	if (is_intel_device(data->drm_fd) && virtual_vtotal > 8192) {
> +		igt_info("VTotal (%d) already exceed 8192 at %fHz\n",
> +			 virtual_vtotal, virtual_refresh_rate);
> +		return false;
> +	}
>   
> -	mode->vtotal = clock_hz / (mode->htotal * virtual_refresh_rate);
> +	mode->vsync_start = virtual_vtotal - (mode->vtotal - mode->vsync_start);
> +	mode->vsync_end   = virtual_vtotal - (mode->vtotal - mode->vsync_end);
> +	mode->vtotal = virtual_vtotal;
>   	mode->vrefresh = virtual_refresh_rate;
> +	return true;
> +}
> +
> +static bool
> +is_edp_multiple_rr_panel(igt_output_t *output)
> +{
> +	drmModeConnector *connector = output->config.connector;
> +	drmModeModeInfo *first;
> +
> +	if (connector->connector_type != DRM_MODE_CONNECTOR_eDP) {
> +		igt_debug("Connector %s is not eDP\n", output->name);
> +		return false;
> +	}
> +
> +	if (!connector->count_modes)
> +		return false;
> +
> +	first = &connector->modes[0];
> +
> +	for (int i = 1; i < connector->count_modes; i++) {
> +		drmModeModeInfo *mode = &connector->modes[i];
> +
> +		if (mode->vrefresh == first->vrefresh)
> +			continue;
> +
> +		igt_debug("Multiple RR panel: %u kHz/%u Hz vs %u kHz/%u Hz (%s clock)\n",
> +			  first->clock, first->vrefresh,
> +			  mode->clock, mode->vrefresh,
> +			  mode->clock == first->clock ? "same" : "different");
> +		return true;
> +	}
> +
> +	return false;
>   }
>   
>   /* Read min and max vrr range from the connector debugfs. */
> @@ -991,11 +1039,16 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc_t *crtc,
>   			       igt_output_t *output, uint32_t flags)
>   {
>   	uint32_t result;
> -	unsigned int vrefresh;
> +	int vrefresh;
>   	uint64_t rate[] = {0};
> -	uint32_t step_size;
> +	int start, end, step;
>   	drmModeModeInfo virtual_mode;
>   
> +	if (!is_edp_multiple_rr_panel(output)) {
> +		igt_skip("%s: This panel does not support seamless virtual RR switching.\n",
> +			 igt_output_name(output));
> +	}
> +
>   	igt_info("Use HIGH_RR Mode as default\n");
>   	kmstest_dump_mode(&data->switch_modes[HIGH_RR_MODE]);
>   
> @@ -1007,29 +1060,39 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc_t *crtc,
>   	 * switch to highest refresh rate mode.
>   	 */
>   	igt_output_override_mode(output, &data->switch_modes[HIGH_RR_MODE]);
> -	igt_assert(igt_display_try_commit_atomic(&data->display, DRM_MODE_PAGE_FLIP_EVENT, NULL) == 0);
> +	igt_assert(igt_display_try_commit_atomic(&data->display,
> +						 DRM_MODE_PAGE_FLIP_EVENT |
> +						 DRM_MODE_ATOMIC_ALLOW_MODESET,
> +						 NULL) == 0);
>   
>   	result = flip_and_measure(data, output, rate, 1, TEST_DURATION_NS);
>   	igt_assert_f(result > 75,
>   		     "Refresh rate (%u Hz) %"PRIu64"ns: Target threshold not reached, result was %u%%\n",
>   		     data->switch_modes[HIGH_RR_MODE].vrefresh, rate[0], result);
>   
> -	/*
> -	 * Calculate step size by considering the no. of steps required to
> -	 * reach Vmin to Vmax as 5.
> -	 */
> -	step_size = (data->range.max - data->range.min) / 5;
> -
>   	/* Switch to Virtual RR */
>   	virtual_mode = *igt_output_get_mode(output);
>   
> -	for (vrefresh = data->range.min + step_size; vrefresh < data->range.max; vrefresh += step_size) {
> -		virtual_rr_vrr_range_mode(&virtual_mode, vrefresh);
> +	if (flags & TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN) {
> +		start = data->range.max;
> +		end = data->range.min;
> +		step = -1;
> +	} else {
> +		start = data->range.min;
> +		end = data->range.max;
> +		step = 1;
Step size 1 makes huge in log size. Better increase step size to 10.
> +	}
> +
> +	for (vrefresh = start; step > 0 ? vrefresh <= end : vrefresh >= end; vrefresh += step) {
> +		if (!virtual_rr_vrr_range_mode(data, &virtual_mode, vrefresh))
> +			continue;
>   
>   		igt_info("Requesting Virtual Mode with Refresh Rate (%u Hz): \n", vrefresh);
>   		kmstest_dump_mode(&virtual_mode);
>   
>   		igt_output_override_mode(output, &virtual_mode);
> +
> +		igt_assert(igt_display_try_commit_atomic(&data->display, DRM_MODE_ATOMIC_TEST_ONLY, NULL) == 0);
>   		igt_assert(igt_display_try_commit_atomic(&data->display, 0, NULL) == 0);
>   
>   		rate[0] = igt_kms_frame_time_from_vrefresh(vrefresh);
> @@ -1390,9 +1453,15 @@ int igt_main_args("drs:", long_opts, help_str, opt_handler, &data)
>   		igt_subtest_with_dynamic("flip-basic-fastset")
>   			run_vrr_test(&data, test_basic, TEST_FASTSET);
>   
> -		igt_describe("Test to switch to any custom virtual mode in VRR range without modeset.");
> -		igt_subtest_with_dynamic("seamless-rr-switch-virtual")
> -			run_vrr_test(&data, test_seamless_virtual_rr_basic, TEST_SEAMLESS_VIRTUAL_RR);
> +		igt_describe("Test to switch to all virtual modes in VRR range without modeset.");
> +		igt_subtest_with_dynamic("seamless-rr-switch-virtual-top-down")
> +			run_vrr_test(&data, test_seamless_virtual_rr_basic,
> +				     TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN);
> +
> +		igt_describe("Test to switch to all virtual modes in VRR range without modeset.");
> +		igt_subtest_with_dynamic("seamless-rr-switch-virtual-bottom-up")
> +			run_vrr_test(&data, test_seamless_virtual_rr_basic,
> +				     TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP);
Both subtests share the same igt_describe() text.
>   
>   		igt_describe("Test to validate the link-off between active frames in "
>   			     "non-PSR operation.");
