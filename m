Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B701F606A687
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ffsxmTXF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F23310F7A1;
	Tue, 15 Dec 2026 07:07:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A29BC10ED18
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 07:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797318394; x=1828854394;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=8fV2hZoXJdU40GgdB+OURIX4+OKnWwnNN0zWwoVGC58=;
 b=ffsxmTXFmunGpK3gYJ0F8WkM+F8rRBlQ2uFRGBlPpqlr24Ot9IhOT29Q
 4jb7RlzVgP/aL9tfU2F3ZcJDNwlrAQz5qmlVRE/GZwUniAfU4jU2/YEUy
 QGzvVRMMvsd4WFmb87JCuqSwIv68F9+C1ZjJPmtHyHMzGTm6WdSLL4iQQ
 joJojX6Zvxmh1CwPA19coQ7LjCqeUiqksqyS05r+4XjXX8vkOtE4dqCdA
 1qFexmfCrWwp9FdWUltrXhAZEuCo0q95zrFhW+7vQHQkTFr0VmO/tQf8B
 iWJWSViXhIyVR/jRCxR4IVi2S5t8FaqnOpf4/PV2eHmPiLs2kXx7X3rd5 A==;
X-CSE-ConnectionGUID: HyrU+hzsQFqmei8MgpwgsA==
X-CSE-MsgGUID: ZsvU2o89Si6fzbHHuP5lVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6348033"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6348033"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 23:06:30 -0800
X-CSE-ConnectionGUID: j2I5ID4JRxmNh2I7vJXf3w==
X-CSE-MsgGUID: 3rY/vZs+RDqjZAGiSsVa1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16798680"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 23:06:30 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 23:06:30 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 23:06:30 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.21) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 23:06:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bvWdW2enE3EcDeh1gfs0Fy0M5aixaAax/JsNT8O66BZHVcXWsm8lspK7mf386vYctqREVOGZZgLinczzrPyEjRIDHVbqgDbFWjS4CGe5FpdxfFmSOhIuk+GbC8u+tMI/CumoIqDlOb8cFxNu3MlzC/W1vXgP8U68mDpFx/fIu0LHkNfWKtlEH/O6aYI6gH284tfw9oKPFZfeD1rOVcLvIilSVbCfFjBFmUMVnaU7BILrN0xlahQizNXKJqo6XXlFOJGFtQTQjt0sQMIuk+OECo5ZEFanRbQiawFC16/tbXhMz0ZB8HsBY5OxIy7iRuTMDS3fIdI/2xs/f63zMudQzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8fV2hZoXJdU40GgdB+OURIX4+OKnWwnNN0zWwoVGC58=;
 b=KxpHHY8hRGBpahRMQZNFffQ+GGHj+NVT5Bq+oofO/SHWoJ2knEuAgAgm3M++jZqMzur2hIrp+toVUR1brf3ftw3gDS1AtMvHQK+cs2A1driTrpnIm7n1Ym1Jgi8neFSHFb0rvIGdycqjItlo4NYB3j81K8+M5PmeJGf/lAelNQtrC8UkYzQJstok3d+/S/RUih7xLwb2M/nK67mko+3STUdSECjosnVKhtyb+tOat5R7o85QMkcDM2gkcyfSbhlo2CwXHdhyCbUJJ534oF4EY27744Jf44raUil1CwBq8W9lDGI3CkUb/suzuE3RFwUKHN1DxrkqiAU+UxXnnXNURg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by SJ0PR11MB5038.namprd11.prod.outlook.com
 (2603:10b6:a03:2d8::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 07:06:27 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 07:06:27 +0000
Date: Tue, 15 Dec 2026 07:06:18 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 04/12] lib: add igt_gputop helper library
Message-ID: <ffkzedzky6gwnjvlsyhgdcowxigbo45zl7ryorgiqaeqtfnv3t@4x43y6qdep3h>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <82f7a386b84f82a574d84a1adb28363a2060dc85.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <82f7a386b84f82a574d84a1adb28363a2060dc85.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DUZPR01CA0092.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::27) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|SJ0PR11MB5038:EE_
X-MS-Office365-Filtering-Correlation-Id: 9dcb9011-5049-48d7-0d5c-08df5a79f001
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|5023799004|4143699003|11063799006|6133799003|3023799007|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261022113327099003|261009223027099003|261026140227099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: dZ8Z9C9ehg6+PyCLP4escYCvrO+h48jU1zMkFY1Y3OE3IoB3BZYdZjiKFhs0W76JQC8eib3pMffJfkG/LCKu5XVPHya9snq52FQCXZA0n2FD7nyg4sZlUmOuW6xWE9NE6BBLEgRB+qEc7ebwe5ZY7zohBEZ+GrkviwhHs83XlMLK1REQGVR3pR/Js86pLcX7loZVuiH7DBLYnkfjaUHLIZsdPuIO4gfAcqaRgiaCmqlEePdNdR9Phh3dhsVpeNDgB/if+PPS4e3ik7z0JfWfOjxQZB6gJDK/CpsqS0TBa8NEC2tFueAWNSi/d+a5il3twpnIPKOLCTJ9dhisaERzNCi6pKXbz2LFWZxXyAtZybTc/coeICKYYViX7mqomz7+mo5m/9ZsXMOmUdunPnrX14DLWgue3IhTdbHN9Cf0qOhTTw+wIA7BCT9fw96+4HxpLV6WbsEVyjRmsAT38dUOCu8vDsB1C4+pZQZX45bPOGU4Q4ds1r7cBT9prKQ9B2Z069rKkG9WW2oLoYs2i+Vb1Qiqu4ty/WXYMSoobj3/oOS8Uj0QRtUvieVOZ2pZOvQ8nyNvEYCJtaDs7fDJ/9+EaeIhiRRslyNTxWjCFmEJlCW0grNwzMOBTxyULTNEofFuADde6oguR3Epslu+jQd4u/1aCV2D6k7hYCFschIJrj0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(5023799004)(4143699003)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261022113327099003)(261009223027099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UERGQjl3MHB2YmkzNE9xNzZhRExCb0NXNGZReHVCUkx6NGhUcTJrMHpzU2g0?=
 =?utf-8?B?eXN2NmRpbEZJNVVaNk1vMk9wTFFZbzNhNXJvN3lGV1ZlcmVDQm16V25NRmhX?=
 =?utf-8?B?TkFQcm9YdW9HVGkxSm5LdjZTMUFhTkEydmJhMzczcExwZjhkRWdQNGk3d1Vv?=
 =?utf-8?B?Wkg4NFhZNjVkQk5DS0Z3S3BZRXNDZmpNQnYwNHNpRWgvNkcwSTFCVStkVjI5?=
 =?utf-8?B?TkdaZFJhUFNKY2diajdvNG1yWjdhdU4yNUV4ME05OUg0amh4VHVHZ0I0RnNm?=
 =?utf-8?B?V0ZIZW1KNTdMWS82cFppTlJNc0E2Y3phNzBud0gxS0llay9ma28yUmgxUmt1?=
 =?utf-8?B?bUgzSEpWcjdIdkx5a0p2cXl4RHVQL1FOczNFYnBSSlRFclhJTFlSS0IyMGcr?=
 =?utf-8?B?Tm9aYUUzWXg0K1VxcjFweVp1RkpjWVI3NnVzWURjbVU4VVlGNnUzaURUZkxS?=
 =?utf-8?B?RmtwbWswaGl1TnNORGlGWkJaaFRWakhOY01RWHJFMkovNE9MY05lUEdTRW9X?=
 =?utf-8?B?TzVjRmJ6cmpQbTJULzhtQ1ZNT1l4MXJYV3VnZk9HWXFjVW92c3FRb1U4TVcv?=
 =?utf-8?B?alVzd001dGQ0OWtRM0NDaHBweHAzRm1YWUhuaFdSYjQ2bEJLTkRNenNqSHlI?=
 =?utf-8?B?ZjN5by90NmZhNllKdS9NUDJQTHlCYkRBR3BmM0JCMWZUN1lOQ3dlSGtFODNS?=
 =?utf-8?B?NkVYUDJ5aXp2UmNHWXF3WlVXUWN2RU81Uk9BQTFlaDcxbnlERTIxam44aytQ?=
 =?utf-8?B?QWpUOWRTMWViYzc0ZjdqVS84YUV0TEw4ZktqRGYxQmxvSzNudTc0Mzc5QWt3?=
 =?utf-8?B?ZHNvQlpFNFNwMDRQTjBZTmdxYnRFSzhOR1lRSExmbUI2ZitYR3h6SkRrM0Q3?=
 =?utf-8?B?ZVNFNlorMklGN0UzVGpBblp5SjZ2cGFkRXlLaDhaMnBOMmluWEE5NFR6VXpU?=
 =?utf-8?B?MUVObFNUaEgrQVFYb2pKM0xTekZqODRMR3R0RG45dWtmUkFISXljZGp0dzRB?=
 =?utf-8?B?bnV0dElVbTFJei9VeHd1UnRiMW5EYmFBaFZyalBjNFlKQnZDeXo1RjBaQmNK?=
 =?utf-8?B?YWNFRjRqS3NXWDAzMGYreGVqUXlJMzVEbFFUR1daaEwzcnhPUzZlZkxuQjZH?=
 =?utf-8?B?N2t1QjZRZmlOU2hlcjhxYjh5SWcwak5PUGpHdFBrSytIaW5VNDkyUXg5d29p?=
 =?utf-8?B?eVhId3pIZlZoT1IrVTg1RUVyUWwwTnBaWFE0N2VIU3JyVklkekhlQlZia3hr?=
 =?utf-8?B?b2N4eVBvSnoyMkxOeEtSN3FyZm04RHNCcnZJakhJYjRIREZUbXBVQlRWcXZW?=
 =?utf-8?B?d08yRHZETHZ0Qnovdnk4M2F6UzU4V3NNU1VIOXFhRXRVMGt4U0JLVC8zeFNt?=
 =?utf-8?B?ZVcwalZGZFhlejBDOW1DLzQ3T0x2a1VWSjRIelpyUloybUJpZEpsdERnWlV2?=
 =?utf-8?B?Vzl0QnhmZEdXTmZvT1h6OFJ0UEVQWmtUZWFHR1podXJiak81YkVOc0NUNXN5?=
 =?utf-8?B?KzlJRHR6SVVQQ2IrVVdidURoR0lLcU9mcTJSc3k0V3VGS2oxYXp0UnRUa3d0?=
 =?utf-8?B?elRWUG5pR1RObjRrZWVKWC9tbEJidEZHRDRia1NoVUxETU9BS0pYUXdGMlRM?=
 =?utf-8?B?NUp0Mi9DZkE4eGc2MUxxR1BCSE9aVTNhcjZTWTdCOU9zREdZMVVQQ3ZJajhY?=
 =?utf-8?B?STFpTGIyOU4vKzFKUzJSalA5SzgxNWI2cDVKNGdDVGdlK05MNVgwL1dJUGlx?=
 =?utf-8?B?cjN5Rkd1VEw4ZlZtNDdXdkdoSm5tUVlKZkVJRlpCS3YxaG9SV0JyME9SaFBp?=
 =?utf-8?B?WnRUSjVjWTBXeEllTFEzdXB6bzV4OWxQOFFmRldTbmZBMG5SRUdwM3ZJQ2Zm?=
 =?utf-8?B?ejhlc0ZRWEJYdThhdy9JUXQ2blYzRWVpME5NVDU4QTQyLytMeGhoT2d4S0lZ?=
 =?utf-8?B?S2ZmLys3SmI5eFdDVzhWWVY5RTNObVFsb3d0RVpQazRCSFNWY1ZjU2VrcTho?=
 =?utf-8?B?VStxb0FhRXdDTEMwMmJ1cnJUYlVWRjZBMGdUcC9oM2pCM0NNVUdqdm9oanhj?=
 =?utf-8?B?UTdjNzZ1dVJVOGl2VjlZUS93M1F0cXA2Nno3K01tTGxtZlFOMVRzb09TSng1?=
 =?utf-8?B?Um5tdjBwVmhlTHExQkJ4RHh4d09zUHBuZ09OY1BoY2t0NVBiMVVuMHdHWFN0?=
 =?utf-8?B?UE1wUE1FL0ZibjJzN05JT2kramhFa3pBYVBlMk9MWGlha0V1V0VFbnVCVlAx?=
 =?utf-8?B?Rlo2cm9WMERUL3BpMlFqc0ZGak52REo2aFRtU1NTa2NNYXBHNnMvTEN2S3py?=
 =?utf-8?B?VGovU0hHVjZKMnpVTmJkenFmTGdYRmwrSUJQd3Z1Ynd5bG81aHVVOHNYUmFI?=
 =?utf-8?Q?Q1G3r4qUDU+gQYKc=3D?=
X-Exchange-RoutingPolicyChecked: YOogrF5i/5Wzpz8hDrUrb/asJZIFd2Xa5DNG5DszMNaYRfhu+sJPmCeTl0bv2PHScNFLM6VWCWQCfmXY4xNVazBojIOJmT/cMlfUSJ/7CObFCgHVLzFPFMoZQLxMpydrxPriTnl2Y0pQKfN0HUOTwjQpiH8gZw1uJBvhogrDn05P9NiQ5/j5C59Lkkh9s/N1WwDJ2zyKsbNsj5BINkfFsd+ZDcmtR8wG6GKszcueLj6enfTgtSOnOoQBHuoia86sSg9dN5uxDWZ6Ey2b+6kpQtry8LFZUH2EyYQwlU9cge0a9jYeYKFiyAHU27hyd6nnidBNieiyewfvJCQu3823oA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dcb9011-5049-48d7-0d5c-08df5a79f001
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:06:27.4672 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ifpTrJ2pVUomc8upcN7nAIlDHB9Y0xz0QE6Q8QNrBHabBuOlefU1eS3XNsawOVPIjHuSSykQ3eFuAYP0rx8Fp6Q7L0AvPgRMxmEuXiiNZGA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5038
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-08 at 14:08:28 +0100, Sebastian Brzezinka wrote:
> tools/gputop and tools/intel_gpu_top both open PMU counters as a perf
> group, read the group back, and print engine class names, and both order
> engines by (class, instance). Each tool carries its own copy of this.
> 
> Move these driver-agnostic pieces into a new static library so both tools
> can share one implementation: PMU group open/read/update helpers, engine
> class display names, and (class, instance) ordering. The percentage bar
> and footer helpers that gputop uses for rendering are included as well,
> so the xe and i915 gputop backends can share them.
> 
> The read helper reports failures through its return value and does not
> print anything, leaving error handling to the caller.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  lib/igt_gputop.c | 265 +++++++++++++++++++++++++++++++++++++++++++++++
>  lib/igt_gputop.h |  79 ++++++++++++++
>  lib/meson.build  |   9 ++
>  3 files changed, 353 insertions(+)
>  create mode 100644 lib/igt_gputop.c
>  create mode 100644 lib/igt_gputop.h
> 
> diff --git a/lib/igt_gputop.c b/lib/igt_gputop.c
> new file mode 100644
> index 000000000..040138f90
> --- /dev/null
> +++ b/lib/igt_gputop.c
> @@ -0,0 +1,265 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <assert.h>
> +#include <errno.h>
> +#include <math.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
> +
> +#include "drm-uapi/i915_drm.h"
> +#include "drm-uapi/xe_drm.h"
> +
> +#include "igt_perf.h"
> +#include "igt_gputop.h"
> +
> +static const char * const bars[] = {
> +	" ", "▏", "▎", "▍", "▌", "▋", "▊", "▉", "█"
> +};
> +
> +#define BAR_SEGMENT_WIDTH 8
> +
> +/**
> + * igt_gputop_counter_open - open and register a single counter within a PMU
> + * group.
> + * @type: PMU type id, as returned by igt_perf_type_id().
> + * @counter: counter to open, with ->config already filled in by the caller.
> + * @num_counters: running count of counters successfully opened in the group
> + * so far; incremented and used to assign ->idx on success.
> + * @group_fd: group leader fd; set to the fd of the first counter opened
> + * (caller must initialise it to -1 before opening the first counter of a
> + * group).
> + *
> + * Return: the counter's perf fd on success, or a negative value on failure.
> + */
> +int igt_gputop_counter_open(uint64_t type, struct igt_gputop_counter *counter,
> +			    unsigned int *num_counters, int *group_fd)
> +{
> +	int fd = igt_perf_open_group(type, counter->config, *group_fd);
> +
> +	if (fd < 0)
> +		return fd;
> +
> +	if (*group_fd == -1)
> +		*group_fd = fd;
> +
> +	counter->present = true;
> +	counter->idx = (*num_counters)++;
> +	counter->fd = fd;
> +
> +	return fd;
> +}
> +
> +/**
> + * igt_gputop_read_multi - read a group of counters opened with
> + * igt_gputop_counter_open(), in PERF_FORMAT_GROUP layout.
> + * @fd: group leader fd.
> + * @num: number of counters in the group.
> + * @val: output array of at least @num elements. Left untouched on failure.
> + * @ts: optional output for the group read timestamp (second uint64_t in the
> + * perf read buffer); may be NULL. Left untouched on failure.
> + *
> + * Return: 0 on success, negative errno-style value on failure. Nothing is
> + * printed on failure; reporting the error is up to the caller. Callers must
> + * skip updating their samples on failure: feeding zeros into
> + * igt_gputop_counter_update() makes (cur - prev) wrap and reads as 100% busy.
> + */
> +int igt_gputop_read_multi(int fd, unsigned int num, uint64_t *val,
> +			  uint64_t *ts)
> +{
> +	const size_t buf_size = (2 + num) * sizeof(uint64_t);
> +	uint64_t *buf;
> +	ssize_t len;
> +
> +	buf = malloc(buf_size);
> +	if (!buf)
> +		return -ENOMEM;
> +
> +	memset(buf, 0, buf_size);
> +	len = read(fd, buf, buf_size);
> +	if (len != (ssize_t)buf_size) {
> +		int err = len < 0 ? -errno : -EIO;
> +
> +		free(buf);
> +		return err;
> +	}
> +
> +	for (unsigned int i = 0; i < num; i++)
> +		val[i] = buf[2 + i];
> +
> +	if (ts)
> +		*ts = buf[1];
> +	free(buf);
> +
> +	return 0;
> +}
> +
> +/**
> + * igt_gputop_counter_update - push a freshly read raw counter value into
> + * @counter, shifting the previous "current" value into "previous".
> + * @counter: counter to update; no-op if it was never successfully opened.
> + * @val: counter value array as filled in by igt_gputop_read_multi(), indexed
> + * by @counter->idx.
> + */
> +void igt_gputop_counter_update(struct igt_gputop_counter *counter,
> +			       const uint64_t *val)
> +{
> +	if (!counter->present)
> +		return;
> +
> +	counter->val.prev = counter->val.cur;
> +	counter->val.cur = val[counter->idx];
> +}
> +
> +/**
> + * igt_gputop_counter_delta_percent - percentage represented by the counter's
> + * delta between the last two samples, i.e. (cur - prev) / divisor * 100,
> + * clamped to [0, 100].
> + * @counter: counter to compute the delta of.
> + * @divisor: normalisation divisor (e.g. elapsed time in ns, or a "total
> + * cycles" style counter delta computed separately by the caller).
> + *
> + * Return: the percentage, or 0 if @divisor is zero or the counter went
> + * backwards (e.g. after a reset).
> + */
> +double igt_gputop_counter_delta_percent(const struct igt_gputop_counter *counter,
> +					double divisor)
> +{
> +	double delta, percent;
> +
> +	if (!divisor || counter->val.cur < counter->val.prev)
> +		return 0.0;
> +
> +	delta = (double)(counter->val.cur - counter->val.prev);
> +	percent = delta * 100.0 / divisor;
> +
> +	return percent > 100.0 ? 100.0 : percent;
> +}
> +
> +/*
> + * i915 and Xe both number their engine classes the same way (render=0,
> + * copy=1, video=2, video-enhance=3, compute=4), so
> + * igt_gputop_class_display_name() can serve both. Assert that at build
> + * time so a future UAPI divergence fails loudly instead of silently
> + * mislabeling engines.
> + */
> +static_assert(I915_ENGINE_CLASS_RENDER == DRM_XE_ENGINE_CLASS_RENDER,
> +	      "i915 and Xe RENDER class values must match");
> +static_assert(I915_ENGINE_CLASS_COPY == DRM_XE_ENGINE_CLASS_COPY,
> +	      "i915 and Xe COPY class values must match");
> +static_assert(I915_ENGINE_CLASS_VIDEO == DRM_XE_ENGINE_CLASS_VIDEO_DECODE,
> +	      "i915 and Xe VIDEO class values must match");
> +static_assert(I915_ENGINE_CLASS_VIDEO_ENHANCE == DRM_XE_ENGINE_CLASS_VIDEO_ENHANCE,
> +	      "i915 and Xe VIDEO_ENHANCE class values must match");
> +static_assert(I915_ENGINE_CLASS_COMPUTE == DRM_XE_ENGINE_CLASS_COMPUTE,
> +	      "i915 and Xe COMPUTE class values must match");
> +
> +/**
> + * igt_gputop_class_display_name - human readable name for an engine class.
> + * @class: engine class; i915 and Xe share the same numbering.
> + *
> + * Return: a static string naming @class, or "[unknown]".
> + */
> +const char *igt_gputop_class_display_name(unsigned int class)
> +{
> +	switch (class) {
> +	case I915_ENGINE_CLASS_RENDER:
> +		return "Render/3D";
> +	case I915_ENGINE_CLASS_COPY:
> +		return "Blitter";
> +	case I915_ENGINE_CLASS_VIDEO:
> +		return "Video";
> +	case I915_ENGINE_CLASS_VIDEO_ENHANCE:
> +		return "VideoEnhance";
> +	case I915_ENGINE_CLASS_COMPUTE:
> +		return "Compute";
> +	default:
> +		return "[unknown]";
> +	}
> +}
> +
> +/**
> + * igt_gputop_engine_id_cmp - qsort-style ordering of engines by (class,
> + * instance).
> + * @class_a: engine class of the first engine.
> + * @instance_a: engine instance of the first engine.
> + * @class_b: engine class of the second engine.
> + * @instance_b: engine instance of the second engine.
> + *
> + * Meant to be called from a caller's own qsort() comparator.
> + *
> + * Return: negative if the first engine sorts before the second, zero if
> + * they are equal, positive otherwise.
> + */
> +int igt_gputop_engine_id_cmp(unsigned int class_a, unsigned int instance_a,
> +			     unsigned int class_b, unsigned int instance_b)
> +{
> +	if (class_a != class_b)
> +		return (int)class_a - (int)class_b;
> +
> +	return (int)instance_a - (int)instance_b;
> +}
> +
> +/**
> + * igt_gputop_n_spaces - print @n literal space characters.
> + * @n: number of spaces to print.
> + */
> +void igt_gputop_n_spaces(unsigned int n)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < n; i++)
> +		putchar(' ');
> +}
> +
> +/**
> + * igt_gputop_print_percentage_bar - render a "|NN.N% #######  |" style
> + * utilization bar in at most @max_len columns.
> + * @percent: value in [0, 100] to render.
> + * @max_len: total width budget, including the leading/trailing '|'.
> + */
> +void igt_gputop_print_percentage_bar(double percent, int max_len)
> +{
> +	int bar_len, i, len = max_len - 1;
> +	const int w = BAR_SEGMENT_WIDTH;
> +
> +	len -= printf("|%5.1f%% ", percent);
> +
> +	/* no space left for bars, do what we can */
> +	if (len < 0)
> +		len = 0;
> +
> +	bar_len = ceil(w * percent * len / 100.0);
> +	if (bar_len > w * len)
> +		bar_len = w * len;
> +
> +	for (i = bar_len; i >= w; i -= w)
> +		printf("%s", bars[w]);
> +	if (i)
> +		printf("%s", bars[i]);
> +
> +	len -= (bar_len + (w - 1)) / w;
> +	igt_gputop_n_spaces(len);
> +
> +	putchar('|');
> +}
> +
> +/**
> + * igt_gputop_print_engines_footer - print the trailing blank line after a
> + * per-device engine listing, honouring remaining console height.
> + * @lines: number of console lines used so far.
> + * @con_h: console height in lines.
> + *
> + * Return: the updated number of console lines used.
> + */
> +int igt_gputop_print_engines_footer(int lines, int con_h)
> +{
> +	if (lines++ < con_h)
> +		printf("\n");
> +
> +	return lines;
> +}
> diff --git a/lib/igt_gputop.h b/lib/igt_gputop.h
> new file mode 100644
> index 000000000..514c0c833
> --- /dev/null
> +++ b/lib/igt_gputop.h
> @@ -0,0 +1,79 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef IGT_GPUTOP_H
> +#define IGT_GPUTOP_H
> +
> +#include <stdbool.h>
> +#include <stdint.h>
> +
> +/**
> + * DOC: igt_gputop
> + *
> + * Helpers shared by gputop and intel_gpu_top:
> + *
> + *  - sampling a group of perf/PMU counters opened with igt_perf_open_group()
> + *    and computing deltas between two samples,
> + *  - looking up human readable engine class names for i915 and Xe,
> + *  - ordering engines by (class, instance) for display purposes,
> + *  - rendering a textual percentage/utilization bar.
> + *
> + * The library does not model a "device" or "engine": callers keep their own
> + * per-driver structures and embed struct igt_gputop_counter in them.
> + */
> +
> +/**
> + * struct igt_gputop_pair - current/previous value pair used to compute deltas
> + * between two consecutive samples of a counter or group timestamp.
> + * @cur: most recent sample.
> + * @prev: sample taken before @cur.
> + */
> +struct igt_gputop_pair {
> +	uint64_t cur;
> +	uint64_t prev;
> +};
> +
> +/**
> + * struct igt_gputop_counter - single perf/PMU counter tracked across samples.
> + * @config: perf event config value (as found in the PMU sysfs "events" dir,
> + * or built manually by the caller for parametrized events).
> + * @idx: index of this counter within the read buffer of its group leader,
> + * assigned by igt_gputop_counter_open().
> + * @val: current/previous raw counter value, updated by
> + * igt_gputop_counter_update().
> + * @fd: perf fd for this counter (equal to the group leader fd for the first
> + * counter opened in a group).
> + * @present: whether the counter was successfully opened.
> + */
> +struct igt_gputop_counter {
> +	uint64_t config;
> +	unsigned int idx;
> +	struct igt_gputop_pair val;
> +	int fd;
> +	bool present;
> +};
> +
> +int igt_gputop_counter_open(uint64_t type, struct igt_gputop_counter *counter,
> +			    unsigned int *num_counters, int *group_fd);
> +
> +int igt_gputop_read_multi(int fd, unsigned int num, uint64_t *val,
> +			  uint64_t *ts);
> +
> +void igt_gputop_counter_update(struct igt_gputop_counter *counter,
> +			       const uint64_t *val);
> +
> +double igt_gputop_counter_delta_percent(const struct igt_gputop_counter *counter,
> +					double divisor);
> +
> +const char *igt_gputop_class_display_name(unsigned int class);
> +
> +int igt_gputop_engine_id_cmp(unsigned int class_a, unsigned int instance_a,
> +			     unsigned int class_b, unsigned int instance_b);
> +
> +void igt_gputop_n_spaces(unsigned int n);
> +void igt_gputop_print_percentage_bar(double percent, int max_len);
> +int igt_gputop_print_engines_footer(int lines, int con_h);
> +
> +#endif /* IGT_GPUTOP_H */
> diff --git a/lib/meson.build b/lib/meson.build
> index 3848db03b..78375f454 100644
> --- a/lib/meson.build
> +++ b/lib/meson.build
> @@ -421,6 +421,15 @@ lib_igt_perf_build = static_library('igt_perf',
>  lib_igt_perf = declare_dependency(link_with : lib_igt_perf_build,
>  				  include_directories : inc)
>  
> +lib_igt_gputop_build = static_library('igt_gputop',
> +	['igt_gputop.c'],
> +	dependencies : [lib_igt_perf, math],
> +	include_directories : inc)
> +
> +lib_igt_gputop = declare_dependency(link_with : lib_igt_gputop_build,
> +				    dependencies : [lib_igt_perf, math],
> +				    include_directories : inc)
> +
>  lib_igt_tools_stub_build = static_library('igt_tools_stub',
>  	['igt_tools_stub.c'],
>  	include_directories : inc)
> -- 
> 2.56.1
> 

Looks good and the usage later on in the series is also fine:
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

-- 
Best Regards,
Krzysztof
