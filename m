Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD99606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mhkE77V3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C038810E73B;
	Wed, 23 Dec 2026 17:30:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE04B10E73B
 for <igt-dev@lists.freedesktop.org>; Wed, 23 Dec 2026 17:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798046971; x=1829582971;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=LuyI9xW1IvlCQJIijHE2k+V4z4c1wGEf+8zJ7rfNKDg=;
 b=mhkE77V3f9/U5NBEWXzG8J8U/h/uz+wixQvniQLCWBR8RRZxX3Lbhm7u
 6r12Ptb7olLEZ/jVEwXZm8JQf9PCrprhP/vP+wYxIdwrYpkBJ0w/5Xa54
 isOW3WbkGjizRI+INmO+71rO/CcvFS2eBHldzmGi5l/BjEZN38/lajLAo
 z+JeGNg53mGnP2bSFlihLH544/0RzlX1uAhzWf27K8cpDtrg7Thzv4Hxz
 HljslLgbbpKm/wtWGbqckfhY8E238LaGDnFLx7rHVberbXx347yzvmSoL
 F/P8hIruhbGxt7kWuFFg1MdcbQs/4rbXBRGWuAk4a+vfCv25NzGEpoNhQ w==;
X-CSE-ConnectionGUID: hKB+M/wlSdOglnGYCJ28ww==
X-CSE-MsgGUID: nDh+UoB5RKO174ic/U3SRw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7076058"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7076058"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:29:30 -0800
X-CSE-ConnectionGUID: c7HLcCsoQ/mRIrS84/dyWg==
X-CSE-MsgGUID: TpTulKQtQvqadkrJcp74Qw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19619335"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:29:30 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 09:29:29 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 09:29:29 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.42) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 09:29:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EfX9x9UgH9XXYliwQRoQ+j6Dpp8SSzJQj4Ueb8Q9lI5INiiKsLu/H7mFrJp8q4KYC7MdtZWZ9w65Oy71xWTPxX3ndHK7m73A1DRkzxR44sCMqiaPV0QSTdL+vjNs+U0Y77ELQD4vKlP58rEd+/v5JakRDv9zLrWy09CEN57Z7sVzRTyess6U/qO7zX+lW/0PDD3DZJO7Uw1t95qXC005GjZkjMyiA3OMg109iNhv9D/RlrCHXBu6ahgt9hpg2cNb+TuxAfrGIhmLTGZ2zfJU9X+xln079Z2GfqumtwjZ8yXmiMPuwbtJIR9/vC/0YUB4DuV9Hlbfw7Kpan5qf3z2eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LuyI9xW1IvlCQJIijHE2k+V4z4c1wGEf+8zJ7rfNKDg=;
 b=ifRXrhnuHJ0fQybFKPbEKETrKlPW0RbetPmleb9zmgH95NId1PpfYRQJ4QHo096vuIlU2953iTzM9aF+FoTIzhjHzRVXYp3cF1XpEjJK+T/RHIjtApJjCysnHjY5ZWpwsIQ5p2L5cKPlMh7GG5smMTx8NYJz9UtqM27qAs9MXGNDhPZa7CwFzj524axBoonvVr0BUJB4shyMCRKhIUu/mnpWZFn4r6/0B1p/tgjRxXCL3qtP7UzJpBKFGJMF7NUhgt0EbdlgqfxgYRL8Jrs7steGgQ4HnyF3KTgQzyLKAjDAcfreMDRx1IPd6TheZfiTSCmuhxII/2oBAvjLpC0qAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6) by IA3PR11MB9256.namprd11.prod.outlook.com
 (2603:10b6:208:57f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 17:29:27 +0000
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263]) by LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 17:29:27 +0000
Message-ID: <7b90dd08-8568-48c3-9e0b-b80baf602564@intel.com>
Date: Wed, 23 Dec 2026 22:59:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/4] tests/intel/xe_ras: add CPER trace event helpers
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
 <20261223092807.2672026-3-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261223092807.2672026-3-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0117.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a7::14) To LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB155101:EE_|IA3PR11MB9256:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c4b2d27-f862-40d3-29bf-08df611a4b56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261022113327099003|261102123227099003|261026121527099003|261028144727099003|261022075727099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: RvDwmFPEX0w+oyvToIfgvgA3JuwXU6aBZ5cRig43Ioavmu1Lb4ShZoP0RW5tGj7AbRIsXEJLZVz4TAXXoWLBGbGEIC3NPUWNVBLVipDI2n0BFDijOCWqA7XRRrlw3hg5K9w3U5kRhP7wd8LNiLQCeigfNpsZqFx6YKwGI967TNjk542aIhT9svAn6dZhOtx4x3739zVOc42HsAdzHxhA63iMKuRhYeqAep2Oxh6hnkf5nod0+j+8yCJQHtnfgUP4WcG5B/DOuhwBUaS8TxhvR3UkBScJpk59FfkzWalDdEx8JrurYr277xwqIUWKzk+6d6GUiZdDHJt3JoGjqlyXL40ZNBrMhk+jhpFaHuaZNC9hkpS5XMhaUiaoturgGN2YXhLOkp1o3j+gYrig2tS9DywdoYglnCR7lpg2DbLFsRUBaAZxRR7tava9ix67Bl03nElTHCH3ANGI//vX8dWwK+xPwCeHJp3h7/o4iVFimaW1T3cchVdKnetMlM0vS5c4X+iQ60/QhJ8rhZY+5spnfYpifgXwy+u9qQ239I2QCIrLXCk/BrnaR7ORWLsx0nkPCd+ZH3mA3k955Ap2Iu1uifFzMwPNOrRJAfv3PDCu8+og/OscNmUM/JI9q3deAc/PNIljh4VCgTUD0apDH8oY5ZlMiHG6IliptTPnzPN13x4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB155101.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261022113327099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022075727099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZDcxY2doS0hjNnpEVFd0a0lQOFIyRSszY1FoZlQzRnN4ampDeWJSV3JINHNs?=
 =?utf-8?B?b1FrUjFyVmtyazRpdUZxU0N3NUpQZWRYY0IyZEFHQVoxbzlmb25tZHk5NGJn?=
 =?utf-8?B?NXZNTWVidTZnNzlhMHpaVDVlZGlhbFJabEl3TzFGVitRSzcxaWxFbXMyaHA3?=
 =?utf-8?B?RTZER1QrZERuQ2ErSEowZldNMUJiOUlSaGswRXZ6K0lMTS8wZEVqNzBxVkJD?=
 =?utf-8?B?R04zNGEyVGRCdG44U1kwa2U5T3RkbExvREd5QUxMS2ltZUs2TUU0T1VoNkc0?=
 =?utf-8?B?clA2QzdYT1p0Y3VxWlpqdDRMY2F6K1VmWWVxVkZ0UTNqVjl0VTRGdjBRZ2tt?=
 =?utf-8?B?STRyT0tXSzlWcEMxSVgzdGVudlMyemhXV2dwZXg0UEtFNUtPQktlOTNWQ28r?=
 =?utf-8?B?cmdLOWhiNFhlVWhRbTltSlk0UVdGYldqbklSL01tb1hqanNFNVlseTU5VmNx?=
 =?utf-8?B?dUh3QTJBcjVQQXJFM3RzdC8wQU55Qm1PU0IrVE9kYnZMWUR6NlZ6d2w5ajV6?=
 =?utf-8?B?TVAxTmhFR0RTTVZEL3IrMTJwZmFrT0xML3pNWUdjTEp5VlVzQ1ZvM0VDaXYw?=
 =?utf-8?B?NzVOS0NyamJiKzdFWWVWaG9RN0I2ZE95TE1lZngwcFpyS1JUQkhHamExVzYv?=
 =?utf-8?B?d2lmSjAyeDAzWW16dnZHRWZpTVJTRkVsWG91RG5FWnA3V2V1MlIySzBuNndk?=
 =?utf-8?B?MzNsZnUvTzRzYmVXeFMxQ1JEY2JXRGgxZFN0ZTlsYitFUHNldkRkNjhIWndD?=
 =?utf-8?B?cENMa21sRmJXQ1E0aUh5bEN5V3dmaWVyWXlhREkxcmhleHdjV2t6RDE2TEFY?=
 =?utf-8?B?MmtoZ3R4RjJmTmxNOTZTS3Nham1SdXJyS29UNFhtR1ZNeis1NGN0NXNEVkpj?=
 =?utf-8?B?K0FsUW1FTTZ5aWQ2WHN6eko5UGhIemYrSkQ1OXFxY0hnaVRkYnZkUmVTY2lr?=
 =?utf-8?B?YkpkNHZNZjBZWDQ1dnljdHNlRmFSOWtYWlVkV09WRFBTWmcwTDBGeWRabnlI?=
 =?utf-8?B?Ymk3MlEweHlKQmJ0bU16TkQrOUpibW5yU1JoblRNVUhtUE90d3loOVp1cHpu?=
 =?utf-8?B?WWxPZkNTZk92MVRSRSsyVXlqcmkvNkM5dzZISTNaeEtrWklaM0UvcUhjQWl4?=
 =?utf-8?B?OFh0ZzBwYlZoaHZRbUtrRGV6b2ZOYmg1Q3NMdnQra1QvTDE4TmJpTXlXb1pk?=
 =?utf-8?B?RVJLTDR2SHpQNDg1M2NsTm1lZCttb1NXL3d6Z005WGptUm9GK2kyeTZJcm1D?=
 =?utf-8?B?ZWdVY1FwS2h4R3F4S0FqYUdZLzNQdGphK1NhUG1SaDVlc0tvOUozVk5SbWNy?=
 =?utf-8?B?WEpHT3VsWGlIM0czbW5Za2dTM3EvaVRPK3ByZTNaRmxKT21YVVNCT290RnJ1?=
 =?utf-8?B?NWZCUnpvWDhJWVdFZmdtUkJlWXFaVDVNeXowQy9wTE9IUUVaMjJuZXJFNUNO?=
 =?utf-8?B?cWtMeUFZN25lcFlnZUtJLytGaEV0ZzlpZ3pzWEZhVERVWUxxQlV6dGMzLytz?=
 =?utf-8?B?QXNwUlYreHBGWWxPb2RoYlVMT251M04yZldGMkt6djV5WXhXbW9jdTBiTjZq?=
 =?utf-8?B?M2NrU2FCdGd6a1VtS05xSHM2RDV5UzNoK3o3bjg3Wnl0aW1uZWtnYjlkUHBU?=
 =?utf-8?B?WE5IKzdFRmNYd1A3OGV0V0RpS0hxZmlZZ2Jla3gwdllXN1pqcFNYOGN2ZTdt?=
 =?utf-8?B?T2F1dndCb204OVlwOTgvWGFLNmlWUFFFak81MHMzcHFrVkN0UGhsT1U5MUt4?=
 =?utf-8?B?SDBTMDYyNU4rMklXakN1L3p0dUtBM3Q4MnhIeFp4SVdCTFZydzhNRnM5NFhR?=
 =?utf-8?B?eFBvb0xwNGhzdTNYeFB0RkdHeWNxWWljazh5NTJXdmJxcEtRbGJiOTdqNlNS?=
 =?utf-8?B?YzJ5SUN4eWVzcW1xOThXU2NEWU44SzhZbnA2Y0hzMEN0YmpHRFFDcjlTbndk?=
 =?utf-8?B?Q0Y5Z1M4UGQzWHptcjU4RlBHaS91SHpaV0xvTUhyTTVTRDlvZDZiT2FuZEJV?=
 =?utf-8?B?dXhFSW5Pbk93ZDJQQU5VYWMzZzdsTFNIdFhtWDhxVkpLMjREcG5SV3dxV3BU?=
 =?utf-8?B?dEdia1RQclMrUjdvZDhjdytyQ2NGS0ZNeE41SDhreHN2UjJ2M3cxSFBtL3k5?=
 =?utf-8?B?U2YxenJ4L2dhTmhoTGlFdUhmeU9PZitiV1ZsL3lsYU5GdlNzR015SnFWZGJF?=
 =?utf-8?B?MW5wVlVpWTh2all1THJvRjBrWG1zYndLT25FU1psYzd2RGgvQmlFSFNWWGw0?=
 =?utf-8?B?aHZxZElNa3hpTGNCbVNmeUJtY0FqdWNrNFBXQ3RieVZZdUhmcWk0VnhuamdC?=
 =?utf-8?B?SktOY09yMWVjQjlWSGxYZURNT0J1eFFPQTNGdVh4Q3dySnlYalRsVzRCamdQ?=
 =?utf-8?Q?51AegoolhpqOz1X8=3D?=
X-Exchange-RoutingPolicyChecked: dfLnAYS88jSdoTUiWcsDOa7gKFYoK6Y8MuSDUpo9nZ3ncpxpX+TlBt2MsT6WciqCZlQrQLnOJPPcVgRmxBVuIyFaNtSbVYt9YRljkqom1iDet4c98tvutzEoe3jSH09G/S4sQE+gaaemj/RkVOdH8F8eRQJWI8R4IzBPgeaGE/ldaeeqR7WpKdvtakBudOR6OR5JomzDjQ3T4EosF/lCaSWcWBPsdqcHcUj5mF0RP3l0vs5iKIGJuiPgbuQxl67NPgUa+Nom2AptSmvV54FIaOlU13wubMyegCFepPOqnf90RIzzv5YS4fhe5q9QQZrqDqrEmL6G/xmKwPkYiqiOOQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c4b2d27-f862-40d3-29bf-08df611a4b56
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB155101.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:29:27.1836 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZtGqouLMsmNwsj9ib5bCUWWkBknUF9zk7So+/ODvfa1mGa8Z0HzhpqXtuqyozPbaHHlz6AUHUbd5qzk62rC6NA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9256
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 23-12-2026 14:58, Ravi Kishore Koppuravuri wrote:
> Add tracefs helpers to read and inspect xe_error_cper events, including
> CPER event polling, field extraction, and little-endian hex value
> parsing.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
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
>   tests/intel/xe_cper.h |   7 +
>   tests/intel/xe_ras.c  | 293 ++++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 300 insertions(+)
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
> index 9d634508d..5925ea698 100644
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
> @@ -59,6 +60,10 @@ static struct {
>   static char cper_on_query_attr[PATH_MAX];
>   static char cper_enable_orig, cper_on_query_orig;
>   
> +static bool cper_event_enabled, cper_on_query_enabled;
> +
> +static bool cper_tracing_handler_installed;

> +
>   static void restore_gpu_health(int sig)
>   {
>   	if (gpu_health_ctx.sys_fd < 0)
> @@ -173,6 +178,19 @@ static void configure_xe_cper_tracefs(bool state)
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
> @@ -301,6 +319,281 @@ static void save_cper_attrs(const char *on_query_path)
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
> +/* Exit handler for start_cper_tracing() if the test asserts midway */
> +static void cper_tracing_exit_handler(int sig)
> +{
> +	igt_debug("CPER tracing exit handler called (sig=%d)\n", sig);
> +
> +	if (cper_on_query_enabled)
> +		write_attr(cper_on_query_attr, false);
If the write fails inside the exit handler, the assert fails during exit.
> +	if (cper_event_enabled)
> +		configure_xe_cper_tracefs(false);
> +}
> +
> +/**
> + * start_cper_tracing - enable the xe_error_cper trace event and the
> + * cper_on_query sysfs attribute, and clear the trace buffer. Must be
> + * called before query_error_counter() so the resulting CPER dump is captured.
> + */
> +static void start_cper_tracing(int drm_fd)
> +{
> +	if (!cper_tracing_handler_installed) {
> +		igt_install_exit_handler(cper_tracing_exit_handler);
Instead of using multiple exit handle , why can't we can use a single 
exit handler with specific conditions ?
> +		cper_tracing_handler_installed = true;
> +	}
> +
> +	get_cper_on_query_path(drm_fd, cper_on_query_attr, sizeof(cper_on_query_attr));
> +
> +	configure_xe_cper_tracefs(true);
> +	cper_event_enabled = true;
> +	configure_xe_cper_on_query(drm_fd, true);
> +	cper_on_query_enabled = true;
> +	tracefs_clear_trace();
> +}
> +
> +/**
> + * stop_cper_tracing - disable the cper_on_query sysfs attribute and the
> + * xe_error_cper trace event, and clear the trace buffer.
> + */
> +static void stop_cper_tracing(int drm_fd)
> +{
> +	configure_xe_cper_on_query(drm_fd, false);
Does the original attribute value is getting restored?
> +	cper_on_query_enabled = false;
> +	configure_xe_cper_tracefs(false);

ditto.

Regards,
Soham
> +	cper_event_enabled = false;
> +	tracefs_clear_trace();
> +}
> +
> +/**
> + * wait_for_cper_event - wait up to CPER_EVENT_TIMEOUT_SEC for an
> + * xe_error_cper line to appear in the trace buffer. Caller must have
> + * already called start_cper_tracing() and get_counter().
> + * Returns a malloc'd copy of the matching trace line, or NULL.
> + * Caller must free()
> + */
> +static char *wait_for_cper_event(void)
> +{
> +	char *trace_buf, *trace_line, *saveptr, *match = NULL;
> +	int elapsed;
> +
> +	/* Poll the trace buffer until xe_error_cper appears or timeout */
> +	for (elapsed = 0; ; elapsed++) {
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
>    * SUBTEST: cper_validate_tracefs_event
>    * Description: Validate the xe_error_cper tracefs event format and its
