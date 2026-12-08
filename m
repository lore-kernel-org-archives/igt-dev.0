Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFE9606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 10:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ha6EvhrQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9D6710E339;
	Tue,  8 Dec 2026 10:49:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4607510E5DF
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 10:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796726899; x=1828262899;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=7lygKc1xROkXy4zb28fFujFZ1ZWqxmkrW8xzfTnTK3I=;
 b=ha6EvhrQIuNqsgc35CHMwVmr19dpg5Dse/MUD9aYs09j3kLjQdlu0KUA
 a9dX33bYMbz1TzloL7/OYKj8WsADdSgvlYNPkH7DnQFUpfl4pHw0YsR0/
 NuxAlZitgKJCnwVF9YfPiIVLeRMvQlZ0HGbbG7ZFPQcekfQKX2dSrBbhf
 SNqIo5s/SmTi7YjHKsYz/RkfTv1AHNt16vYYD0sneT4EOxQ24b6hmVjeY
 PwwqP/04ueACxJNFuAugaqOgdlSNEnWA3yhFRKB3opDq74xaSCuJiTllj
 fHBvWkfTTWqnSOcI/3PNWpOinUH/6M84RgJg+AvWNWGpJWfrutCw+elIU g==;
X-CSE-ConnectionGUID: PPjTdx4gQA25OSoO8mRhpQ==
X-CSE-MsgGUID: oQZczKt0Sfqursmg5IMSfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5648018"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5648018"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:48:09 -0800
X-CSE-ConnectionGUID: EfaWeLCsRnCdj3lfPlWmrw==
X-CSE-MsgGUID: pX9nDWA+SFm85+9lu8bUEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15245785"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:48:08 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:48:08 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:48:08 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.33) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:48:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PTv5fR4+bKEYPlZPpjw0ceWp6wQ+Le15UFR8GXDQyAqYsCr+CLwpHn2rX+SY6ldTCZiVvlii5d0v6HPeYTRNFF1MABCffz9yYOMWZ+vU1sFVS6ddMJ4R09DzLrQRY55eNw5lLE0vFPlrM8AU1APVTbng9QkQsKZKL6azelqJHn6AWxjeXmYQ5N3eRL8OepN8B8QzSJd/iudITRbH7qdjXiydZfelu95uVe1lUSZnrBxQEc6FxlsT+3ESGFqmRsTID2WJt9lZ1/sCy9gMXkhStcOSFf5BKcF3SV/xojfKqBY4lDV6kd8M5BeYwPgIM4Yh4PSLIkUSX6KTJCAX+Pgzlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7lygKc1xROkXy4zb28fFujFZ1ZWqxmkrW8xzfTnTK3I=;
 b=wVxBvh9uoYMVsn5MI+e3ffLgBvTSdP7SE8vbyCW8a8nhg+CNfbMtX4ZAHtaC7WpiMc7Gymyn9jsQEPgUrJ/ifmiwgPFLpwDf1VIsNSxGhTvePWqhVyNM1xsSCHjDvNmlsiqeQLt8+nw7JQC/5yh5vDXTx+zeE3AW4H2yHYXZo/R7yjzB49jqprd2n392LU08X2I30jEw42VhOJXQidAyvKKE61/dCZSs8lkyZr0lveEUfPJpxdcdDHbBi631E124pLyzV5nfeX4JJU/sEeWDyeSsnGbvFJEhJDir+D5x+5Ue+OMr5A27QfbJeICOoy1UErFxFxQXvTt1EsG4gw+L5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7768.namprd11.prod.outlook.com (2603:10b6:8:138::17)
 by PH0PR11MB9773.namprd11.prod.outlook.com (2603:10b6:510:398::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:48:06 +0000
Received: from DS0PR11MB7768.namprd11.prod.outlook.com
 ([fe80::1e3:2154:6739:a249]) by DS0PR11MB7768.namprd11.prod.outlook.com
 ([fe80::1e3:2154:6739:a249%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:48:06 +0000
Message-ID: <ed0aa690-7556-4bea-810d-9a770bfbdc5b@intel.com>
Date: Tue, 8 Dec 2026 16:17:57 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t v4 1/2] lib/igt_kms: Reset leftover COLOR_PIPELINE
To: Gil Dekel <gildekel@google.com>, <igt-dev@lists.freedesktop.org>
CC: Melissa Wen <mwen@igalia.com>, Chaitanya Kumar Borah
 <chaitanya.kumar.borah@intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Mark Yacoub <markyacoub@google.com>
References: <20261204233624.2091892-1-gildekel@google.com>
 <20261204233624.2091892-2-gildekel@google.com>
Content-Language: en-US
From: "Sharma, Swati2" <swati2.sharma@intel.com>
In-Reply-To: <20261204233624.2091892-2-gildekel@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0120.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d0::6) To DS0PR11MB7768.namprd11.prod.outlook.com
 (2603:10b6:8:138::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7768:EE_|PH0PR11MB9773:EE_
X-MS-Office365-Filtering-Correlation-Id: 90f38929-f8ff-46ef-c70a-08df5518bd7e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261022105027099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261009221727099003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|11063799006|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: xosbmxYP9nB6+Ppg0Mn62sie2kCBA59PO0JpDqQhndCT0PMksqmL6GQ8cEY9TwQSAGEJj+tHAJgpY+fVV7KckR5AySC7rjJPLNA8OChyxx3b1V9JyYUI9EMQSs7iYhVmqxPM0ofe4bbUYSl7CYQUy36uDqXoQw0bz8NsG8rbWcId4COkj0+5YAaX3VoU1AmgekOWhBiGqWComRSeZLKQv8lJV9Yxkjf93LAfFgKEPyu9mgkl9X5hZ1WrTH8RMtmDWEJUl08qULX8jNFPGHhKmlPdufQAQh2zsHvRFQQJ+t60zN/62fUjHnvl5GvZP1W6uKPy5W/tlgV2GD6ogoqQ0VJM/6kpFZNFJS0bwUIYs3GCaqyplSjVNwJh0qb5VFxGvciJmKUGyldJ1uSCYSAQpnVeDn3UkO4ozWNVhyEUEBgb/9fzQ9Zyx1yCy4kkrwly6XgryCmGMPR7p7FmcMqig2bSAUp+qNoU6yyd0WBN+0b4sZ09ODS52fQRjzmvI9h/5jx9Og8loqLDDNOCg81wxJNzpTLFHwmL069yAXDtlp0fuHqk3HKWYzzKLpTqBRkP8EzU0/POcoqu/3DXqakRGWH4dg2celfWEyqOqSmFzEtZdip9Wt+9mK0/E3/8W9TTEgTcC6CaiKtMbCIy/otw4y9+YONccxLCBX2wMAmAT/c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7768.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261022105027099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261009221727099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y045b1pZa3NmSGRoaXE4NHVzSjRMQUczNnJVdFN0Q1g3QjhUNk05Y2tnSDQ3?=
 =?utf-8?B?bElMWFA4WW1hRm82RGZEZ0p6SkhtNWxSejhPK3UzVE83d0RJRUtkdU1NZXhS?=
 =?utf-8?B?OS9Jc0FEeXoxUFpFSkxFMjcvNkRka2RrWUtJQ2V2TUg5dDNsN1c5Umg2WXk4?=
 =?utf-8?B?Q0ZSNW4xekUvUVFMTlkvMmxKSkdxN2hLa0hXZGVkcmJBS2VUK1pxc0V3bFhv?=
 =?utf-8?B?c0p3dEEwaUNMNTFlNHJVaGhCVGFkQVc1cG4yd2xoYVJEU2RSa0ZNNTNsNzJ5?=
 =?utf-8?B?dkd3a0hKdXgwMkh3TFlnaDY5dHlBb0IrOFI3TGh0KzVDenBHTU1LN3R2amc2?=
 =?utf-8?B?bUVjeXlTdlRrVzE4dFNla0l4VmMwOXMvYktWSGcyenNGVWRjajl2ZWZLNFkz?=
 =?utf-8?B?T3A0azRtb2JCRFFSRWZ1SVlpY1BteHRLSW4rNVJUUHYxOUZFbVBKalRHWEdk?=
 =?utf-8?B?UHpHM0FKWlRkMndFZEVvM1h3SnhLR3hSWHJDN3pZQ29TL1hrQ2JNY0FCSzFU?=
 =?utf-8?B?dFFwSWJoaWVzdDN3Z2ZTR05iY1g2eUxGKzUvS2liYTZXRTI5dEZyYnJSTzZh?=
 =?utf-8?B?UzZyZW15b01CdWFiSWtzenJUWmZ5MWdJUzFoVDN5bUtWL2E3M2JyeTdkRDdZ?=
 =?utf-8?B?dHZlcmdYL1pmME5zS1poK3dkY3pFdFM4eUxXRFBkd1c5R2dwSGFSZGdlamwr?=
 =?utf-8?B?UTFXblJDckUyNG9acTNHVWliRTlROGU1REFia0xnaEJ4a0JsaDN2MVdKcE1i?=
 =?utf-8?B?UW9oVVZiN3h1MlFpaUJpSXFUZXdtNTdJdGx4M3VabWZsUHF2clJobmp0aFE2?=
 =?utf-8?B?TEQ0TnVlNllaNUo5UUFJNk04cWZmVk9LeUZ2cmF0WEx0RjNYaG1BaTgvdlI5?=
 =?utf-8?B?cllESlBOVFhGVGtVazNUbDZNZHNZQTlsWmw2S203d0tRZW91bm1WdzY2YTlC?=
 =?utf-8?B?aFdKbk15eXl6L1BYUGtwYWk5SkZlRlpxVloyU1FkSEluVWN3SWJzVTdBYjNj?=
 =?utf-8?B?Zm9Ld2Q1czN4VnFPZ090N3dNeDExZWtXU0VNN0p1Zmx1Ym5PSXdnZFpDLzY3?=
 =?utf-8?B?T2Y4WUdyN0loUDdvRCtaSkpJR2VxTkttRnc3bTZ6cXZsTkx0ckNTZGdkMUpv?=
 =?utf-8?B?SDE3L0pjY3FPNkpMMTBVK3JFaEZEcFFvR3hJM0M3bjk3TjZkQXRaU1pnZFI5?=
 =?utf-8?B?cWdPNDlSY3lpc2J5ckVKdFdLVHJnbCswVThuaGlSZ2xtcHMyN0o3Y3pOcDBR?=
 =?utf-8?B?akdpZUk0S3IvclFxVDVSbGtTTE5IUlZPTUJ1NVJJMUxMRnhIT2hmWllXbGls?=
 =?utf-8?B?N0tPU3E3TVEvVm84VkhZQStzV3B2Lyt3Z1JTYkFzMHpWM1dFMkFDMDBkdVRr?=
 =?utf-8?B?V3dDZE1sVEtyOVlKZzdyYVdGdm9HZ0kwTi93NmVEbFh0S3g4Z3hzWnJuaTly?=
 =?utf-8?B?bkM3ZjVPbDdFY0g2dkh1aHdGZ2M0NlB4cUNlblIrbE5SQnJodzRNaldhWlo3?=
 =?utf-8?B?ZHUvOXNETUJZd2taY3hrQXBYWnJxRGlQdnBNRVhBVHNTQW4xaTM3ZXNmbjVR?=
 =?utf-8?B?N21IOC9lR0FDMWVuckJoOGQxenI1bmJ5YjN3ZnQ4cXhHbWRhNXZ3eHovNm1M?=
 =?utf-8?B?dTVPclJuWkxKMG1EUEV2R2F0QktHR05sMVJTTzdwMHBLbkcyS3JtTG5BaGZB?=
 =?utf-8?B?bjdieWJYaWlxVlRhMEJlL1lIWWtpd1NPV1dycTVXVXlYQkczbk9EekVLOXIw?=
 =?utf-8?B?VXA0SVZ6TmEydURyZTlxTXlhTTY2djJsWG9BU1AyaGlsR3kyRFpsN243K25z?=
 =?utf-8?B?dTIzSTZSSUtsRlhDSlpESlZKOHdGQ0hZdFJHU1pMZElSNHZVQjdlVWJtSWlx?=
 =?utf-8?B?eE9xci9rMTBJaGNvN0Z0eDUyK0QwN3BTREpQOTlGUTJVT1Z2Rkp0bWhTUk54?=
 =?utf-8?B?RWhFZ2RBWTRxTWNIckNuMGpUZ0EvQkFzUWVLVTJGUWxGZ2ZJc0JyclpYVjlR?=
 =?utf-8?B?T05rdy9zcEllRmRSemNnVkVrYTBWaGxIVFlXRGljd3JqRTBLVmhMMllzV2Nk?=
 =?utf-8?B?cmpVUU13UWFOU2VtN1lYKzF5Q0RNZkpWcXFGM2ZMR0FIYnBWQTNSTjlMNkpv?=
 =?utf-8?B?ZXUvckh6UUk5UUpZclQ5cDhvMGZPdTVaREZLV04zQnUwblpLa1FEYy9Ld2U3?=
 =?utf-8?B?K1lrSDFGZVFlQ2dpRnZXRFdSRUYzc0dLa0xlWWo5MGpvdWNtcUo0bmRmTUkw?=
 =?utf-8?B?S1VDYlc1ZmpsRnJ2RlBseUJ1UjdVSFY3TGVNTUJwRll3bk5EMG14Y0FoUTR1?=
 =?utf-8?B?VDg1TjUwZm1CRDlHSlFjL3dWQXkzZVdMRUhoQUs1dXJSQVdOcE4wdz09?=
X-Exchange-RoutingPolicyChecked: QZlAymbC6bHfWCCdDNE42fn8a6GE4wm1HgNEiOXxAx5onJDYC4qhS0eHWF+5MT/yID/6w/fgWLy07lxHDs9h4GzDx657J8r4XDxic+UU18WfVjF+qAxsqH6VJbWHztJHIXCitKY1fsNerP6ajJEDCr3n8WlIUX+dFv20cc5+Nc2SpIcNnZGxwXSr+x4qpNchFOB7vRzRleYvPl3oesFY+KOG/+IHjZeZX6D1QwP7ZI40EMcDGouHbKtJDF7+3rFCGA28YRQJoG+mJIDyQ3J0cfDkSDYoZzs0RPPCu0j7VfTzuEDHqV2goDwIsfwXWClwgE49e5ucx5+/iHJVZc/qNA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 90f38929-f8ff-46ef-c70a-08df5518bd7e
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7768.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:48:05.8560 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L+q/Jvbm227x0um4s5y9FYvWSmxbPO9pfT/2xm+C3LUJTVv/XxGGCd5vbnatBXDtEsH54NSqUFbzcsxi6UuISg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB9773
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

Series LGTM

Reviewed-by: Swati Sharma <swati2.sharma@intel.com>

On 05-12-2026 05:06 am, Gil Dekel wrote:
> The plane COLOR_PIPELINE property is only visible to clients that set
> DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE. Most tests don't, so a pipeline
> left active by the previous KMS client stays applied to every plane
> they scan out, and IGT has no way to see it. igt_plane_reset() already
> resets COLOR_PIPELINE, but only when the test enabled the cap before
> igt_display_require().
>
> The kernel keeps plane state when a client closes its fd, so a color
> pipeline a compositor selected stays active after it exits unless it
> puts the planes back to Bypass first. Anything a test then scans out
> on those planes goes through that color transform. On an xe laptop,
> two planes were still on non-Bypass pipelines after the compositor was
> stopped.
>
> In igt_display_require(), before the planes are initialized, turn the
> cap on for a moment and commit COLOR_PIPELINE = 0 plane by plane for
> every plane where it isn't 0, stopping at the first -EACCES if the
> caller is not DRM master. Warn on other commit failures without
> aborting so one bad plane can't block resetting the rest. Then turn
> the cap off again unless a plane already exposed COLOR_PIPELINE, which
> means the caller had enabled it: with the cap on the kernel hides
> COLOR_ENCODING and COLOR_RANGE from property enumeration, which tests
> that don't use color pipelines still rely on.
>
> Cc: Melissa Wen <mwen@igalia.com>
> Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> Cc: Swati Sharma <swati2.sharma@intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Mark Yacoub <markyacoub@google.com>
> Assisted-by: Claude:claude-opus-5.5
> Signed-off-by: Gil Dekel <gildekel@google.com>
> Reviewed-by: Melissa Wen <mwen@igalia.com>
> ---
>
> Notes:
>      v4: No code changes; rebased on master and added Melissa's R-b.
>      v3 (Melissa):
>      - Reset leaked planes plane-by-plane directly and stop on -EACCES.
>      - Log leaked resets with igt_info(), non-EACCES failures with
>        igt_warn(), and -EACCES with igt_debug().
>      - Correct commit message and comment: cap hides (not rejects) legacy
>        COLOR_ENCODING and COLOR_RANGE from property enumeration.
>      v2:
>      - Reuse plane_resources from igt_display_require() without helper
>        functions or temporary id arrays.
>
>   lib/igt_kms.c | 72 +++++++++++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 72 insertions(+)
>
> diff --git a/lib/igt_kms.c b/lib/igt_kms.c
> index 9c4c9b8ff..b88c33d99 100644
> --- a/lib/igt_kms.c
> +++ b/lib/igt_kms.c
> @@ -3126,6 +3126,74 @@ static int crtc_pipe_compare(const void *_a, const void *_b)
>   	return a->hardware_pipe - b->hardware_pipe;
>   }
>   
> +/*
> + * Put every plane COLOR_PIPELINE back to Bypass (0).
> + *
> + * COLOR_PIPELINE is only visible with DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE,
> + * so a pipeline left active by a previous client (e.g. a compositor that
> + * was killed) is invisible to IGT and alters every plane it scans out.
> + * Enable the cap just for this reset, then drop it again unless the
> + * caller had already enabled it: with the cap set the kernel hides
> + * COLOR_ENCODING and COLOR_RANGE from property enumeration, which legacy
> + * tests rely on.
> + */
> +static void igt_reset_plane_color_pipelines(int drm_fd,
> +					    const drmModePlaneRes *plane_res)
> +{
> +	bool cap_was_set = false;
> +
> +	for (int i = 0; i < plane_res->count_planes; i++) {
> +		if (kmstest_get_property(drm_fd, plane_res->planes[i],
> +					 DRM_MODE_OBJECT_PLANE,
> +					 "COLOR_PIPELINE", NULL, NULL, NULL)) {
> +			cap_was_set = true;
> +			break;
> +		}
> +	}
> +
> +	if (!cap_was_set &&
> +	    drmSetClientCap(drm_fd, DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE, 1))
> +		return;
> +
> +	for (int i = 0; i < plane_res->count_planes; i++) {
> +		drmModeAtomicReq *req;
> +		uint32_t prop_id;
> +		uint64_t value;
> +		int ret;
> +
> +		if (!kmstest_get_property(drm_fd, plane_res->planes[i],
> +					  DRM_MODE_OBJECT_PLANE,
> +					  "COLOR_PIPELINE",
> +					  &prop_id, &value, NULL) || !value)
> +			continue;
> +
> +		req = drmModeAtomicAlloc();
> +		igt_assert(req);
> +		igt_assert_lte(0, drmModeAtomicAddProperty(req,
> +							   plane_res->planes[i],
> +							   prop_id, 0));
> +		ret = drmModeAtomicCommit(drm_fd, req,
> +					  DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
> +		drmModeAtomicFree(req);
> +		if (ret == -EACCES) {
> +			igt_debug("Skipping COLOR_PIPELINE reset: %s\n",
> +				  strerror(-ret));
> +			break;
> +		}
> +		if (ret)
> +			igt_warn("Plane %u: failed to reset COLOR_PIPELINE %" PRIu64
> +				 " to Bypass: %s\n",
> +				 plane_res->planes[i], value, strerror(-ret));
> +		else
> +			igt_info("Plane %u: reset leaked COLOR_PIPELINE %" PRIu64
> +				 " to Bypass\n",
> +				 plane_res->planes[i], value);
> +	}
> +
> +	if (!cap_was_set)
> +		drmSetClientCap(drm_fd, DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE, 0);
> +}
> +
>   /**
>    * igt_display_require:
>    * @display: a pointer to an #igt_display_t structure
> @@ -3214,6 +3282,10 @@ void igt_display_require(igt_display_t *display, int drm_fd)
>   	plane_resources = drmModeGetPlaneResources(display->drm_fd);
>   	igt_assert(plane_resources);
>   
> +	/* Before igt_crtc_init(), so plane props are read with the caller's caps. */
> +	if (display->is_atomic)
> +		igt_reset_plane_color_pipelines(drm_fd, plane_resources);
> +
>   	display->n_planes = plane_resources->count_planes;
>   	display->planes = calloc(display->n_planes, sizeof(igt_plane_t));
>   	igt_assert_f(display->planes, "Failed to allocate memory for %d planes\n", display->n_planes);
