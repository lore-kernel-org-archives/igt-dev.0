Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3934606A32F
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 09:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QuMRrZm1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 651B71134D7;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EBA11134C9
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 09:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797584632; x=1829120632;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=PGPmuUwHoj/L3Z26zFpqmXNdnqtlKIk6OZjON1Sisdw=;
 b=QuMRrZm1iFbn/Exei6/iJcEOD5Jc/tqrcp4zle4Ytojr1G7nsR5yxSkj
 LGcvWkCo2Jsi4i3PExB+5ew4zqG4iPWg22xP1NRaFJBIgqbtIhsm8SgS7
 Pi5xrvWftoznW1NXFqVRH/e214QEnEFBVN95VXaZ+nhy4h8TxVIfH+kZA
 QA98cIjDTx/sVsRJJuxKXz0R9cY3W+2GCB+y5HeWyw/S7Z46ynp/MEXlo
 XS1i6HALbmga5V7K2IJMwCBiNC2NvSVgx/LXJXqIySi+5RIWhljevVLyh
 i01L3bMpyyFemDlPR9wVf2LZN9iQjt9hrPlQJnIfpoD9qHCr95ya2WEfo A==;
X-CSE-ConnectionGUID: HIuadk/cSV6y/QWLQXnCaQ==
X-CSE-MsgGUID: +z4YBL/XQByIZ+IQCWpR9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6656774"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6656774"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:03:50 -0800
X-CSE-ConnectionGUID: HasogEtFQw6pQq6rHcSpbg==
X-CSE-MsgGUID: BNGLHFydSViNTr+LMRIkFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18108429"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:03:49 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 01:03:49 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 01:03:49 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.51) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 01:03:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ggoh3pVjLk/dfPtGt+nVBVXTTiGDvq/zKy8s4MRgVeRC14ycKV6IjvEj/nAmoxTel3Zmcgs5Kk1xSiIAmMeLd/VvG/Osa1v8iK0eeoQzpAS/3U9kHWelD7d7fGbg8TA+tVOSpvPN50XHPGKbJAOoKybuNXEjRDE4RRY3TwAAs+GcIgs9R2RPJAc2VEZSWGZhnsc3XP5yD7VqTUi7hYKbBlXrDhqK9MLVOQS+mj/lQkjq9eIVqySWMXfnZCkPXUUhk+RFfM8gGDKsSTNfbOT4RpvZ/u0t8WluR7ahn614dWFyc0Dx2mUcKWe8pgBsN/j2d1spVIZ6f/mSKYCcoKg2ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PGPmuUwHoj/L3Z26zFpqmXNdnqtlKIk6OZjON1Sisdw=;
 b=fZ6UR7IdxzzX/uz0vd+Ya0yLTjKHFMHfjb4+I5x5PGaPbZxwQkBf1KcgPJAAEoBFLTmq85YN8b0V10soraZlV07c1x2vHs6zw0bXt14FOFiZUcAZQRQwourdG5Oz3TkCMSTa1gIdbN46z7EKekIWc78Gao7oaqVweFs+lPl7mOzFBVuEytcZ2Ut+qYPhE9EgrLxWlWh1tzVEFnh518T+2TJ0ezKjqDv0majqFLCrfbcB1n8wBvgbVHM5oCzqxUj2WU11xhLMj7N/sXaM//0wjJ1Ym0aq23Irkd7bVPgkSD82PJBBTqkRlY6E7zoy48dz+/voFU+VoRBj8RQoAzdPng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by SAWPR11MB9897.namprd11.prod.outlook.com (2603:10b6:806:54a::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 09:03:47 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 09:03:47 +0000
Message-ID: <718ce802-03b3-4dac-bb2f-51ded5f2f3cb@intel.com>
Date: Fri, 18 Dec 2026 14:33:38 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/4] tests/intel/xe_err_injection: add CPER trace event
 helpers
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <anshuman.gupta@intel.com>, <raag.jadav@intel.com>,
 <mallesh.koujalagi@intel.com>, <sk.anirban@intel.com>
References: <20261216103500.2583912-1-ravi.kishore.koppuravuri@intel.com>
 <20261216103500.2583912-3-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261216103500.2583912-3-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0224.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f3::7) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|SAWPR11MB9897:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a468f97-9089-44df-29c6-08df5ce5d308
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|261022075727099003|18002099003|261028144727099003|10067099003|261021123027099003|261022115727099003|261021135927099003|261022113327099003|261021121427099003|261021130227099003|261021133027099003|261026135527099003|261026130827099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|6133799003|11063799006|56012099006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 34LLVU0W4wma1I4eGzM4al+H6+3M6Vu32YuN/iJFZWdwnuUTsP3oo/MwgwKWXQyAaKVL37WoU+WriQcHrom1wknmc+GUcvDvyZvFM2ZQ9rfOK0b4TcRLMzT6A9mtKv+vMe/zAdksG2sGTCxn+Lij9/I6UPDNN9sEofSBVIzrH/8gQaPHEGt0XmaroHZ9bt1YR+3jg/IlHkYZitVurrvReu5ldzL7IEUSOrc++vstIPV+LlKpem92ehhQir4tjSPjdHkCxKXsn9EhG51ZwRiRqiEWcXV+hjf1heepNJUFyYSC6e3njvkWnc8iQsVqvTxvQCInXlxwAkxK3QvlVk/H14yrFviECKnu76OODKXFsBqy12RMmDxeMnGNqxJRJ3M1XJVXGCV6cVymSZ1aVKwHnNrMN6ibqA6NukRLVlkkg0Ez7Rq0mY0MEa3mtdnA50E2eiELwJhvlPvzhJLmp2NrHeCA9VtVk8+CE4qdD0Pxym3c4f9wfz9yjq+/aDWU9VilSufv0MB5apKUwPnCGTs/Z2nXDmud1KqC8Pkt337CxOjqdWfh+uO04eQh2T51QC+mOELqEPHQSy8WpupFneRVVjSUcpQHXaBWVFBQFjccdtT42tlOuWpTWP3LT9r/P6jkptTIvCFkM7N7Q4UzBWmMPJv+WzuG3Jd/LKAfMpgomz8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(261022075727099003)(18002099003)(261028144727099003)(10067099003)(261021123027099003)(261022115727099003)(261021135927099003)(261022113327099003)(261021121427099003)(261021130227099003)(261021133027099003)(261026135527099003)(261026130827099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(4143699003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M0xLeWh5elZ5bGFCMzVjaGhyeHo5NlBoU0duVWU1Yy9PdFc2K0JzTG1OTE5z?=
 =?utf-8?B?L2xEM1dJbGNvTWhuZFJEUDZGcEVPTW5saW5IL2ZjZmY4VmhpbjFpd0REVStn?=
 =?utf-8?B?bmE0ZCs5bHFHbHdmQzJwUzY2WURheDh5SzlaQWREZTVZdmIrclo5Vll0V0dj?=
 =?utf-8?B?dEdldWtBQnFPNDRtQm1SN09yYlBrdzQrN0s0MktJMWdCeXkxRzBEbG9PaUp4?=
 =?utf-8?B?bDBTeEU5dHJvdEo0S3dqMHlNTlhWQU9ha2ZGYmtPd0hUbE0vUWJOYWlRbFNX?=
 =?utf-8?B?UzA4VVNYNHpsWUk2eHN4QStRakRUWFVjSmhIZDNpVmVHcE01VTZOR01oMWlU?=
 =?utf-8?B?TU1JVnAxVnhVTDBEVHZWdXFoQ3NGVndmTk96MnNFdDM0NXNqQm9xVjh4MFFk?=
 =?utf-8?B?Q0JYQVBlTVJyK280dThHSXZudDBjUitXZFBBYjFDMTNCbi83U2VpQVArYUt0?=
 =?utf-8?B?bTZwSGN3M0cvRWdXMHB1TlY1TDFDYmZ1VjZYaEdmSmNYalJieTA1dWtGelpP?=
 =?utf-8?B?WVRBYUtFcWdkVG14Y1pKSnNmMnFGU3YydUdYdU1FUDRwZTdGa1poVGhMejFZ?=
 =?utf-8?B?ejZDYnpObE9MV0E0YnJWYStsSTZyYmlmaUk3MjJLZ2tzTXRRMTh0R3l0Kzhk?=
 =?utf-8?B?YVlHZm1FQUdiRVhsRTNtbUpUY091ZFFIMGFKWk0wSkNyRE15dUVJbTRyQkFI?=
 =?utf-8?B?WFhtUHFrZVF6Zm5MNGhNYXhtVDFkUk1HOVl3Nno0WE1LMzI3ek5JMGJXcktx?=
 =?utf-8?B?WGVGZWlJcDJMblUvVDQ1eUNOTU9JalBtSHpPa2lVdVpFdWY4VXl0aDRXODJx?=
 =?utf-8?B?Q20yUTRiMDlxdFpmRHBaVTJLRE9YSkh5QnhyRndVWFo4Z3RObEdHSkJ4NWFi?=
 =?utf-8?B?aHhidmNQd2NRd0dnd2JERWNCbFFrS0lRRHFlVGt3SUhFZzV3MGJDeHNocFBC?=
 =?utf-8?B?aVhEQjFiK0hKUnNCTTd6SWYxVFVGMk5zdVJUT1U2OFZZM09qZ1FJOGlqYnpr?=
 =?utf-8?B?d0lVdCtLdGFpWG1sNjhqUi9OSEJrMVRMZnNpa29ZaUVubUp5UFgzRVlTLysw?=
 =?utf-8?B?V2JzU1NHN3VKRUNzaUQraEZwUlpNWWE4WUdLRjd6Q0doTjhzYXpVdDRkYjd3?=
 =?utf-8?B?RWY2anllVzIxV05sMVJmNFIwMThPUC8wVXRKQ2wwL3MwTU1naFFvM0RONVBE?=
 =?utf-8?B?emJLNWoySyswQVdJNHZzZ1BINFFnTzQvSWY0Y2VxbzlXbjlYaUh3ZXpVR3la?=
 =?utf-8?B?RWxvVTdHWFdFMVUzYkc2Q1RINWptS3ZNVWpVa1RXdWRGSWFCUHdsMzNITEQ5?=
 =?utf-8?B?eWpkNldIUGJkdXIrbThuV2VZdHB1SVQvaFIvS2VyV3kyTG1FS3QyQURoQTFs?=
 =?utf-8?B?MGpwNjZ0Y0JWZm9XOXlKTHJVWklJM2p3amtCeU9RSVlONHJrblg4VmlvalBY?=
 =?utf-8?B?cWlqNnIyMEl0dHVIUS9ua2p6QzJIU0V6QzdXNTlPamhESEtqcnovMVJaaU9F?=
 =?utf-8?B?Vm5uMngvWUlmelZDeHRmSWpqOFB3WjZCTUJrRHlOeThyNFdCaitaTm1hM3k2?=
 =?utf-8?B?YXNucHgvTzR4ZUt2QTNkM1JJWExqbmlhQkk0RTl2TlF2RFJmMGNuQm5qZlFB?=
 =?utf-8?B?alEwR0U2SHJ3WWRzajRhK29DVGhWMXhnU2t6aEJWbVRmWnRhOVd0ODRzUkt6?=
 =?utf-8?B?K0FnTUZuc3BqMUVVeUZsYThnbmlvSmxiZFgwRHprb3ZWdVZ6ditTMlh0OUs0?=
 =?utf-8?B?Ulk3M2tIZXdYZEYzQ1J4aEhWcGpGWjlPYlVFdVlyRnM1TUpLb20reGZENVAy?=
 =?utf-8?B?VGpFbnRlTlJ6cW0rU3VBclZyc3lHVWN4cGQ2UEhrcUhpLzhqREhDY3RNdCtN?=
 =?utf-8?B?bVBlTks0S3F3Q2tCSHhNVCtQc0VwU1Z3QnhYVHFlWVk0bFdBU1lwUVZiUzll?=
 =?utf-8?B?N0pwamZvMjliQm5HYlR2TEd3ZTRlM2YxT3BiM21ZaXlhNVVTZnRFM2ZEMnNK?=
 =?utf-8?B?TzhraUJONnAxSE9WRWlveWVRTU82Zyt6WGFFdDZrZkpvWEpNVExHd2xTVjE1?=
 =?utf-8?B?aHRETlZ3SVNWaFU5M2lpbUFhcSs1L0kyUGJ3R2MydVhEaDdoYkpNOUZ3TGhj?=
 =?utf-8?B?UWRXbVBJeEFvMG1meW1sdm5Gck0zL2JCTlQ0OVlQU2xUb2RUOERpckVSSWZF?=
 =?utf-8?B?Tk5oanJoOXZlUXJuWUp3SWdjQ2YzaXdTTFlzWE8yWnNwM3Y3aDYzTlA2TTQ5?=
 =?utf-8?B?TU9hK2VOdllaNWV0aW1Lb00xd21QdmIzbjNUdDBNNnRLMHNyWWhUUVhmZ0hY?=
 =?utf-8?B?b1pIbkNiMHM1eXRKeThMYzBoMXhraWg0RUFNT1NCN3BIdGJWS2dvZz09?=
X-Exchange-RoutingPolicyChecked: i5FBpq/ai5BPwsgNJZh75XpLlU2S9FlPEXJFbMHguQG+G+us4YmPB3jUAqSEhpk2PN0j9VqABKQ0kQsYbO52f2mZ9Qw5rpMIvAskDzG9zkoOdNPODvGEXPnBMPe27n/13QpINMv7VRugNuL1p3mUJlnNhlBMI1EjoyQLnDK3Sn7JQ0RqewFYfntJvz7pJIks/mBAxPoKsVc1ZTO1NeLvk/UCzudcajymlDUjxg9uBOz3YR1PXz5ag9lEA9ZHByhCAOi87KxMcP6SFBzDa0+L7NwCnV9YX+e01JRwhLu7K+bc82WhyRqty+7wTu56bVj1xrhsaPXrLbaRVpTNkQsaFQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a468f97-9089-44df-29c6-08df5ce5d308
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:03:47.0869 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E37yhFzWKfSyN+BTZesZIcceL/JoZYTaXZpN+W3k+nRyhWLhtEF5Dt168zZh9i+Km8oCAzSmPaUdTnN0G+7FvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR11MB9897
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 16-12-2026 16:04, Ravi Kishore Koppuravuri wrote:
> Add tracefs helpers to read and inspect xe_error_cper events, including
> CPER event polling, field extraction, and little-endian hex value
> parsing.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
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
>   tests/intel/xe_cper.h          |   9 ++
>   tests/intel/xe_err_injection.c | 237 +++++++++++++++++++++++++++++++++
>   2 files changed, 246 insertions(+)
>
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> index 74003eb2d..3ab780611 100644
> --- a/tests/intel/xe_cper.h
> +++ b/tests/intel/xe_cper.h
> @@ -16,4 +16,13 @@
>   #define TRACEFS_TRACE_PIPE	TRACEFS_ROOT "/trace_pipe"
>   #define TRACEFS_TRACE		TRACEFS_ROOT "/trace"

>   
> +/* Timeout waiting for a trace event to appear (seconds) */
> +#define CPER_EVENT_TIMEOUT_SEC		10
> +
> +/* Initial trace buffer allocation; doubled on demand */
> +#define TRACE_BUF_INIT_SIZE		65536
Other macros use the CPER_ prefix. Would CPER_TRACE_BUF_INIT_SIZE be 
more consistent?
> +
> +/* Max size of a parsed trace event field value, including '\0' */
> +#define CPER_FIELD_VAL_SIZE		512
> +
>   #endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> index 8ccfc476f..c00b06a21 100644
> --- a/tests/intel/xe_err_injection.c
> +++ b/tests/intel/xe_err_injection.c
> @@ -649,6 +649,243 @@ static void assert_attr_value(const char *path, char expected)
>   	igt_assert_f(val == expected, "%s: expected '%c', got '%c'\n", path, expected, val);
>   }
>   
> +/**
> + * tracefs_read_trace - read the current trace buffer into a dynamically allocated buffer.
> + * Caller must free() the dynamic memory.
> + */
> +static char *tracefs_read_trace(void)
> +{
> +	size_t trace_buf_size = TRACE_BUF_INIT_SIZE, trace_used = 0;
> +	ssize_t bytes_read;
> +	char *trace_buf;
> +	int fd;
> +
> +	fd = open(TRACEFS_TRACE, O_RDONLY);
> +	igt_assert_f(fd >= 0, "Cannot open trace file: %s\n", strerror(errno));
> +
> +	igt_debug("Reading trace buffer: %s\n", TRACEFS_TRACE);
> +
> +	/* trace file size is not known ahead of time; read in chunks */
> +	trace_buf = malloc(trace_buf_size);
> +	if (!trace_buf)
> +		close(fd);
> +	igt_assert_f(trace_buf, "Failed to allocate %zu bytes for trace buffer\n", trace_buf_size);
> +
> +	while (1) {
Does it require any upper limit ?
> +		bytes_read = read(fd, trace_buf + trace_used, trace_buf_size - trace_used - 1);
> +		if (bytes_read <= 0)
> +			break;
Read error and EOF should not be treated as same.
> +		trace_used += bytes_read;
> +
> +		/* If the buffer is full, double its capacity */
> +		if (trace_used >= trace_buf_size - 1) {
> +			char *temp_trace_buf;
> +
> +			trace_buf_size *= 2;
> +			temp_trace_buf = realloc(trace_buf, trace_buf_size);
> +			if (!temp_trace_buf) {
> +				free(trace_buf);
> +				close(fd);
> +			}
> +			igt_assert_f(temp_trace_buf, "Failed to resize trace buffer to %zu bytes\n",
> +				     trace_buf_size);
> +			trace_buf = temp_trace_buf;
> +		}
> +	}
> +	trace_buf[trace_used] = '\0';
> +	close(fd);
> +	igt_info("Read %zu bytes from trace buffer\n", trace_used);
> +	return trace_buf;
> +}
> +
> +static int cper_drm_fd = -1;
> +static bool cper_event_enabled, cper_on_query_enabled;
Move the global variable declaration at the top.
> +
> +/* Exit handler for start_cper_tracing() if the test asserts midway */
> +static void cper_tracing_exit_handler(int sig)
> +{
> +	igt_debug("CPER tracing exit handler called (sig=%d)\n", sig);
> +
> +	if (cper_on_query_enabled)
> +		configure_xe_cper_on_query(cper_drm_fd, false);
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
> +	igt_install_exit_handler(cper_tracing_exit_handler);
igt_install_exit_handler() limited to a fixed number of handlers. 
Calling it on every start_cper_tracing() could exhaust them across 
subtests. Make sure to install it once.
> +	cper_drm_fd = drm_fd;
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
> +	cper_on_query_enabled = false;
> +	configure_xe_cper_tracefs(false);
> +	cper_event_enabled = false;
> +	tracefs_clear_trace();
cper_drm_fd is not reset in stop_cper_tracing(). Is that intended?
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
> +	char *trace_buf, *trace_line, *match = NULL;
> +	int elapsed = 0;
> +
> +	/* Poll the trace buffer until xe_error_cper appears or timeout */
> +	do {
> +		sleep(1);
> +		elapsed++;
Better to sleep and increment after read.
> +		trace_buf = tracefs_read_trace();
> +
> +		/* Walk lines looking for "xe_error_cper:" */
> +		for (trace_line = strtok(trace_buf, "\n"); trace_line;
Is strtok() re-entrant ? What about strtok_r() or a strstr() plus copy 
up to '\n' ?
> +		     trace_line = strtok(NULL, "\n")) {
> +			if (strstr(trace_line, "xe_error_cper:")) {
> +				match = strdup(trace_line);
> +				if (!match)
> +					free(trace_buf);
> +				igt_assert_f(match, "Failed to duplicate xe_error_cper trace line\n");
> +				break;
> +			}
> +		}
> +		free(trace_buf);
> +	} while (!match && elapsed < CPER_EVENT_TIMEOUT_SEC);
> +
> +	if (!match)
> +		igt_debug("Timed out after %d secs waiting for xe_error_cper event\n", elapsed);
> +
> +	return match;
> +}
> +
> +/**
> + * parse_cper_event_field - extract a "key=value" token from a trace line.
> + * Returns a pointer into a static buffer; valid until the next call. Values
> + * longer than CPER_FIELD_VAL_SIZE - 1 are truncated with a warning. The
> + * exception is "cper_raw": it spans the rest of the line, so a pointer into
> + * @line is returned instead of a copy.
> + */
> +static const char *parse_cper_event_field(const char *line, const char *key)
> +{
> +	static char field_val[CPER_FIELD_VAL_SIZE];
The static buffer is overwritten on every call. Would a caller-supplied 
buffer and size be safer?
> +	const char *field_pos = line;
> +	size_t key_len, val_len;
> +	bool key_seen = false;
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
> +	if (!strcmp(key, "cper_raw"))
> +		return field_pos;
> +
> +	val_len = strcspn(field_pos, " \t\n");
> +
> +	if (val_len >= sizeof(field_val)) {
> +		igt_warn("Value of '%s' is %zu bytes, truncating to %zu\n",
> +			 key, val_len, sizeof(field_val) - 1);
> +		val_len = sizeof(field_val) - 1;
> +	}
> +	memcpy(field_val, field_pos, val_len);
> +	field_val[val_len] = '\0';
> +	return field_val;
> +}
> +
> +/**
> + * hexbuf_to_byte_arr - convert a hexbuf ("xx xx xx ..." hex string, e.g. the
> + * cper_raw field) into a malloc'd byte array. Parsing stops at the first
> + * non-hex token and the byte count is stored in @len. Returns NULL on a
> + * malformed hex byte. Caller must free() the array.
The doc says NULL is returned on a malformed byte, but allocation 
failure asserts. Is the mixed error handling intended?
> + */
> +static uint8_t *hexbuf_to_byte_arr(const char *hexbuf, size_t *len)
> +{
> +	const char *hex_pos = hexbuf;
> +	unsigned long byte_val;
> +	uint8_t *byte_arr;
> +	char *hex_end;
> +
> +	/* each byte needs at least two hex digits */
The comment does not match the code: single-digit tokens are accepted, 
since only more than 2 digits is rejected. Should the comment or the 
check be adjusted?
> +	byte_arr = malloc(strlen(hexbuf) / 2 + 1);
> +	igt_assert_f(byte_arr, "Failed to allocate byte array for hexbuf\n");
> +
> +	*len = 0;
> +	while (1) {
while (1) has no explicit bound. Would *len < max_len make the limit 
visible?
> +		while (*hex_pos == ' ')
> +			hex_pos++;
> +		byte_val = strtoul(hex_pos, &hex_end, 16);
Does strtoul()  accepts a sign, 0x and leading whitespace ? If so, would 
validating each token with isxdigit() be stricter?
> +		if (hex_end == hex_pos)
> +			break;
Parsing stops silently at the first non-hex token. A debug print would 
help when trailing data is ignored.
> +		if (hex_end - hex_pos > 2) {
> +			igt_warn("Malformed hex byte %zu in cper_raw\n", *len);
> +			free(byte_arr);
> +			return NULL;
> +		}
> +		byte_arr[(*len)++] = byte_val;
> +		hex_pos = hex_end;
> +	}
> +
> +	return byte_arr;
> +}
> +
> +/**
> + * byte_arr_get_u16le - read a 2-byte little-endian u16 from a byte array starting at offset.
> + */
> +static uint16_t byte_arr_get_u16le(const uint8_t *byte_arr, size_t len, size_t offset)
The u16 version uses inline shifts and the u32 version uses a loop. 
Would a shared approach (for example, one generic loop helper) avoid the 
duplication?
> +{
> +	igt_assert_f(offset + 2 <= len, "u16 read at offset %zu exceeds %zu bytes\n", offset, len);
offset + 2 <= len can wrap for a very large offset. Would offset > len 
|| len - offset < 2 be safer? (Same for offset + 4.)
> +
> +	return byte_arr[offset] | (byte_arr[offset + 1] << 8);
> +}
> +
> +/**
> + * byte_arr_get_u32le - read a 4-byte little-endian u32 from a byte array starting at offset.
> + */
> +static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t offset)
> +{
> +	uint32_t word_val = 0;
> +	int i;
> +
> +	igt_assert_f(offset + 4 <= len, "u32 read at offset %zu exceeds %zu bytes\n", offset, len);
Ditto.

Regards,
Soham
> +
> +	for (i = 0; i < 4; i++)
> +		word_val |= (uint32_t)byte_arr[offset + i] << (8 * i);
> +	return word_val;
> +}
> +
>   /**
>    * SUBTEST: cper_validate_tracefs_event
>    * Description: Verify that the xe_error_cper tracefs event exists, that its
