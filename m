Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08FB606A31A
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 18:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dFCpTUv4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F46010E1CD;
	Wed, 23 Dec 2026 18:00:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD0EA10E1CD
 for <igt-dev@lists.freedesktop.org>; Wed, 23 Dec 2026 17:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798048749; x=1829584749;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:mime-version;
 bh=W8fmFvGjuzIw1PxCu97+y59kd85qB0W3utTCMDI+bRM=;
 b=dFCpTUv4v7qOfuJIWLI9fZbHClt+ECpA6r4b/dWI/rEBWEtXdtUH3TT9
 gGPFD4t5Qr6qo+j0g2PVtXD34M7S8amC8+G99Bka0xxbFLqc+xbp9ZFDr
 GSk7bOL/58xb26gS48+W02N4Dzz7igyV/STqd/VNHY4WTjm0BdXIJRIrN
 10z8k1OS94YhZbwl9PmCDGUBAS2ofNvt9rOa/AdKL5O6RHZGlDrkb2gpd
 ipgxYE+wrdEPse1x5qAasDJLU091K4rThMkZi/iTu+y67xGCYNLKkcidR
 6TkLvZyQpQiOlqUk7q3H7pAofGMvnC9Lb8IfojlNnK5agn0VOldnJkau5 g==;
X-CSE-ConnectionGUID: 3UItFz0AQk6j0XOURI7xJA==
X-CSE-MsgGUID: SFYJfgC2S7KVE5dnucxnwg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7106717"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208,217";a="7106717"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:59:03 -0800
X-CSE-ConnectionGUID: 4hIV0FG1Sl+eEdyZk8Bf6g==
X-CSE-MsgGUID: wfy65fBIRsyvl80IX+4ahg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208,217";a="19251111"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 09:59:03 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 09:59:02 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 09:59:02 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.39) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 09:59:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z3zses/Oejnpt1fSCcEZUwjUN2kcagDSiVjknHlQyDR4Lv+iuwa3P4MCGODsu19C87ySr3FBIJBOzZDTc/+LX3y8iNAMm2eHfebQ0YUQtHajCyq4zNd5AumlQB0OZqqIFXlN70DSTKbgOneUlXAThVlb628bdNHm14WU8nx2hH6DadaWXz59Rq5htCxlatDWpu3dRuA15I1+qa1E/82Ar2cMekdfexGB4zZdQb4KodZe5wyI0y2tIENNc2pOWAidVQ396eZweVLjQbCWGKkVTZd9BsMtgc5o2d3fTHsJmrZmv+DDCiod61fiRcF4YjJwcpaLeEhxQ6lpIOix5nbGMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W8fmFvGjuzIw1PxCu97+y59kd85qB0W3utTCMDI+bRM=;
 b=c8/LiQazz0PPkGG9cV8UDf4XTJxMVNkFpkbL+2qKbBJiyyEiXPiIFoZogtPsDRXEWJphW5RvuaSTkVaFFR1TqMtxvg1RpLqznGCcSW+qG46TY6V3+0n2jVla8H6uCFMX1W4AbYKfyVmUjT+8/Kb/YJQyPDjwxqRxSxGvNLHeD/iUxB8s3XWJCcT2lwXeHZoo5fFCVcg19JHbtHz8KzygjXsyIDKG1595TqshBSZv83EivK0KU7yoOh96UG2d4VI5sDERblTy40gCR5lsJoOWNjbL/7k8ZN83phv7pHFZCcoVCGiVUpOtx6DHE/9agq6MhL/5MMWLXiIULy9eUrNNGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6) by LV3PR11MB8505.namprd11.prod.outlook.com
 (2603:10b6:408:1b7::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 17:59:00 +0000
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263]) by LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 17:59:00 +0000
Content-Type: multipart/alternative;
 boundary="------------YAZ00vThFVK2qeo7CnxVQLQm"
Message-ID: <c89b1629-e71a-42ad-baf8-3b8d04305f23@intel.com>
Date: Wed, 23 Dec 2026 23:28:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/4] tests/intel/xe_ras: add CPER record header
 validation
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
 <20261223092807.2672026-4-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261223092807.2672026-4-ravi.kishore.koppuravuri@intel.com>
X-ClientProxiedBy: MA5PR01CA0272.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21d::16) To LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB155101:EE_|LV3PR11MB8505:EE_
X-MS-Office365-Filtering-Correlation-Id: fe67b1d9-3e52-47b2-fc74-08df611e6c4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|6133799003|18002099003|10067099003|8096899003|261009223027099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261022075727099003|261026140227099003|261022105027099003|261021121427099003|22082099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: NKEyLVE4uKwvEXlSTphKtjsiLPl2Js3Es/Zh2ATFJCoaj1zWiy0Pq/hrJBS05E8tSeM4vSDQML6rln5Lb35/dh+fl12kyrvNHRxdW6nKicsls0ePWaPWnOD5B/YsGfTQonugW7X8SLhxfz6Ua86H4Zf4DGYwjnDQDHXpDtq0MUi0/P9+c7Ncujcp5AZa9dJqIpTPa5X17H6C2QdWnvo7y2RsAksdgmzMTYtLazrdEZl7KKGAMv4BMuFsBttvlumMZ9h0Ra9DN8owN96okcyYtdtJdPzWUDy/suE/hwOn5iPgAhlhq4W/Ay7EdOn0ZzNlJaEu0xWpU92bzVgFEI8znuv2KKjTNnaqPEM4O7PAYkVwXOe04l4KDDtnh1/L6KRVSPLi+cbThbNcDbv5lys66Zw+NuJNfJ3DnSsyifPvgKKEvquuWgmz2GKMnf+1Q3oXB64kZi8NN1Mv6l6Dn68HR85idfEJYOg3Err6y0AD4WCQ7MwF+ZsEkmxU7jXoe2TUXm/90e9uYXxW7e5QrB7wycEnnrKzlb5c2oZtGy+uTTA60CBZtjylKQY2RGHisLIlwGr1A9fDxESdPEPvOjbI/c/BGD9ic/HelXT2MJEKyA0qrwGZ6tdasWZvTwmJT/PAGo8x5Pa8AgCaiceWmLM/hiTU/nH2GS06JLkXxpZGXMY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB155101.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(6133799003)(18002099003)(10067099003)(8096899003)(261009223027099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021121427099003)(22082099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VWZJR25QcWx6YlVIamRYczdCVTFLdDBqS2dVaVYvUGFOUEFRMS9iVTZjTmR2?=
 =?utf-8?B?ZFcxNndkVWFBL3VsZEVtU0F6elJIdzg0YjBCUXh2cXg1U3hiTzA1RDdwck1Y?=
 =?utf-8?B?VXpzejVaOVh6T3pSNmUwd2lWM3BhQW9FUU95Z1FEMW1rcFYxeTNYdk9VWFAx?=
 =?utf-8?B?Mk13RHB6WGlJaDJEekJnNGJ6WEFZSWt0eloyd1ZPcmpJd29nbGZVcDhpZitI?=
 =?utf-8?B?VFRaMHlzMWRWWXFtdDliUFVoVUs0dFdkUm80M1cyazd3bjMreS9tVTlNdk8x?=
 =?utf-8?B?bERSUFk1Qit2VnVLdS81akFFRFBibnVxemhERG94RFYxdEVPYytIbTdSVFRj?=
 =?utf-8?B?UTZoWDVLV3Nsb3RDRTNXSDREWXRWcXhxakxkNmxGcXJlVWwzejBvTk0zS0dW?=
 =?utf-8?B?SWJ0RlJYYy9kS1lqTkN6bi9Fc2FTT1FiQlFjU1pBMitsTERHRTlNVEtuVGgv?=
 =?utf-8?B?Tjdrc2VxNmZaaTlGNG5OTEFPZkN0bStEdVRIVnB3T3J5N1lTV0Q0U1lvUHBJ?=
 =?utf-8?B?WkxMTDRucVY5RHF5aUVJL3VYYnM1Z2RLd0RzSGIzbGs5ZGllTG9TdGNNRlZQ?=
 =?utf-8?B?TlIyOThsVStzY3ZZL3hCaU1oUkVrUGlCaUo2b3VlRU9XOUkrdTV0WGtsdHJu?=
 =?utf-8?B?T1ZXcUNzZkFDaWd1dDhWREc5SGMvL3IzNXI3UW9wMGtIUDRBQ3M2WC84cWJk?=
 =?utf-8?B?NEJHM2pGWWFOKzZJSm1rbVBqbmlmdmFsZG1sTzMzaHNCSWNrcjA3WklDQU1l?=
 =?utf-8?B?MzVkSS81bCt4U3hDTXdRMXgxKzA2VEI0NnNxRkVnSWJqQjB0Q0l2ZjQzWmll?=
 =?utf-8?B?bmRmc3BkcFJZZjZmZHpGL25XMG1NMWlkVHRWWCtHSUh5SW1VeDFIQjVxSCti?=
 =?utf-8?B?SVVnNHI1b25Lb3BsTjJlY2xreEg4QUFvS1NWaTRyNWJiaHRIcnhya3Z5aVFH?=
 =?utf-8?B?UEVwYWVKWVphTlMxOE9YZE9SbXcwUEE0b1NzeWQyNnFhaTM5K1Z4VWVCaVov?=
 =?utf-8?B?S0twZmVPTWRCL2dZN3ZCNzluTUdpUGdlVVc2V1BpeFIvOHYwbUpuS0hURnNW?=
 =?utf-8?B?N0wwWWxhN2JXUiszNExEbmI4Uzk4a3RFMzkvd2VmSFR6SVh5VERNK2tVbE9q?=
 =?utf-8?B?bGNOMjV3TmxEb2F5aEoyejZ6NUVPWVJFVEpucXEzV2RxR2l3TjVWeXpZNUpB?=
 =?utf-8?B?eXpTRXh4Qi9SbUV6Y2lad1k5bW11Q0xhdDUyd1o0R2Q1TlRIbkZBMXczS0Jz?=
 =?utf-8?B?MkhMZnZLWTl5SUU1WW5YNlN6d2VwTXJQNCtxOW9GaFM1c2V0SloyMHVHTTIz?=
 =?utf-8?B?RzRTeElmVTdGUFR1OGM3RDdCQk5iRXdXeG9tdk91dlViNDMvN0dUMHdSbnBK?=
 =?utf-8?B?cWxnR1lGMDJBTUlEcG1HQmhkUkRWWjlmdlB5Tkk1bXZQVTNWLzl1UUVIQlIy?=
 =?utf-8?B?QTNsV3pIOHF0ckkwdzdKUDMzbGVLWWNxeHhweUE3NWcyVGZGVFYwdDZRS1NV?=
 =?utf-8?B?RXNjS0twSEwvSkVXVndzY0RPQjdySkJYb2VkMnJPTzArNDJGcFp6S3M2YTdP?=
 =?utf-8?B?MlJ3ZjBMRlA0czVzRFk5V0JFb24vTTE5VngxRTJXZVpzQTMyNzBISStDYno5?=
 =?utf-8?B?K2htd00ySHIzQ0Mxa01iSkpSNzVVQ2pnTDQ5eHZ4RlpkOGdOYnFpMlgvUVFE?=
 =?utf-8?B?YzJYQnc5cmZaM0d4T2QyMVBJVjFvbTVmZGtnUVFZN0hXSmdCWWZFeTgxOEFH?=
 =?utf-8?B?Z3ZEMmUzMDVqeTdJOGNKaXIwNlgwWWROcTFGdVJvZ2Nzd2ZSNlFOVmw4SDVm?=
 =?utf-8?B?TUZJekpyQ1RTR25ac2xPMnQ1TTFOdXF2VUNCOURLdU83am1udVZHUjFYWkYy?=
 =?utf-8?B?ZGU0OHRsZ3FXcTZjWkc2bmEvMW1rZkR6cjZsRnJiR2FSSjd6a0NTbnVYT2hk?=
 =?utf-8?B?eGcwS1NYS2h1RkJNRGdZcXFMa2ZRS1JXMVU4ZWtXMWpMc3FpdzdsQnYwcjd2?=
 =?utf-8?B?MVEzVUhjRmhFN0hndy9HV2JqdjBNWXlHMzhhaExoM0ZiKzVFYk15NmNkRU5O?=
 =?utf-8?B?a2YycUEvOW9WVVVHOTNNbHZuTVVSRzhiaGdqVVlBREh1bmsxV1dWaTA4MjhE?=
 =?utf-8?B?UWdmbDB5U1d1ZUlsamdCV3FtZ29tZkJpR2RhQUhCV05YS3FoK1pVUzRvaXdJ?=
 =?utf-8?B?R1ROU2VBd0ZrbE9nK3RIQkdQbGNSL2h3REFyR2pDNER5S0FYaGxkMHZva21n?=
 =?utf-8?B?bmIxbDZvakFnbFhyei9ESWhOQ0lsTmRlUlgzU0NORkM3TmNKRjU4MXhkMVla?=
 =?utf-8?B?SEZzOHlQZFQvbWlyR3RXMXhBdDI1OTlIN09aUHN6Nk9xQThLY21OQT09?=
X-Exchange-RoutingPolicyChecked: PZBg1JrXXMhXNEUIKBsF/91mWX/KzIZVZmjXbvSfyugaYGMiCu6LRDehdp6AIMDBGobCdS7yEgq+x3RGf/EMcr0qvcoLn8YWTGpvZZOWW521aq1aHeVBla4HdQWEbiL32VEkkEwgoOxAcNSmx+IN4I/fk0sqwkqzIHBq0/5T1Ov2R7/R3nahbM+b9UzY7EXDma8qHaR1zC0KKhyLQqwymtU+A7YYpIPf6LISxnbTHdK1ICYAQvMZUdk6iwB5NJWgWteAnHtwsAK/DDZSiZ8tneRi0dH9TtB8N6anVkQ7yghbAHFO33p0rJnbEBe0EdbyI0e5B21jRjT5w5e2cDeuZA==
X-MS-Exchange-CrossTenant-Network-Message-Id: fe67b1d9-3e52-47b2-fc74-08df611e6c4b
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB155101.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:59:00.7507 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /rro/F6nt49YuKRMEpu7F1I2BoEg9Y0lR4ZMyVVcFfXXtNuv+CcFbntpaiaQ5yjapX/ovdEOCbF2nEZgDq26BQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8505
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------YAZ00vThFVK2qeo7CnxVQLQm
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Ravi,

On 23-12-2026 14:58, Ravi Kishore Koppuravuri wrote:
> Add the cper-record-header test to capture the xe_error_cper trace
> event and validate the CPER signature, revision, signature terminator,
> section count, severity, and record length.
>
> Signed-off-by: Ravi Kishore Koppuravuri<ravi.kishore.koppuravuri@intel.com>
> ---
> v5:
>    - Moved the CPER record header test from xe_err_injection.c to xe_ras.c
>    - Made libnl optional for xe_ras: libnl detection in meson.build now
>      comes before use and sets HAVE_LIBNL in config.h
>    - Added get_counter() to xe_ras.c; added guard to check libnl availability in get_cper_raw_bytes()
>    - Cosmetic changes (Soham)
> v4:
>    - Move the common CPER record capture functionality out of the subtests into
>      a get_cper_raw_bytes() helper (Soham)
>    - Release acquired resources on error paths before asserting on failure (Soham)
>    - Replace numeric constants with macros
>    - Align all assert messages to a common pattern
>    - Cosmetic changes (Soham)
>
> v3:
>    - Added support to read the error counter before waiting for the CPER trace event
>    - Cosmetic changes
> ---
>   meson.build           |  11 ++-
>   tests/intel/xe_cper.h |  40 +++++++--
>   tests/intel/xe_ras.c  | 187 ++++++++++++++++++++++++++++++++++++++++++
>   3 files changed, 226 insertions(+), 12 deletions(-)
>
> diff --git a/meson.build b/meson.build
> index 820a732ae..74649222e 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -258,6 +258,13 @@ endif
>   have = cc.has_function('memfd_create', prefix : '''#include <sys/mman.h>''', args : '-D_GNU_SOURCE')
>   config.set10('HAVE_MEMFD_CREATE', have)
>   
> +libnl = dependency('libnl-3.0', required : false)
> +libnl_genl = dependency('libnl-genl-3.0', required : false)
> +have_libnl = libnl.found() and libnl_genl.found()
> +if have_libnl
> +	config.set('HAVE_LIBNL', 1)
> +endif
> +
>   add_project_arguments('-D_GNU_SOURCE', language : 'c')
>   add_project_arguments('-include', 'config.h', language : 'c')
>   
> @@ -408,10 +415,6 @@ endif
>   build_testplan = get_option('testplan')
>   build_sphinx = get_option('sphinx')
>   
> -libnl = dependency('libnl-3.0', required : false)
> -libnl_genl = dependency('libnl-genl-3.0', required : false)
> -have_libnl = libnl.found() and libnl_genl.found()
> -
>   subdir('scripts')
>   
>   subdir('lib')
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> index c3f330915..3591f5624 100644
> --- a/tests/intel/xe_cper.h
> +++ b/tests/intel/xe_cper.h
> @@ -9,18 +9,42 @@
>   /* CPER: Common Platform Error Record, the UEFI-defined format for reporting hardware errors */
>   
>   /* tracefs paths */
> -#define TRACEFS_ROOT		"/sys/kernel/tracing"
> -#define XE_CPER_EVENT_DIR	TRACEFS_ROOT "/events/xe/xe_error_cper"
> -#define XE_CPER_ENABLE		XE_CPER_EVENT_DIR "/enable"
> -#define XE_CPER_FORMAT		XE_CPER_EVENT_DIR "/format"
> -#define TRACEFS_TRACE_PIPE	TRACEFS_ROOT "/trace_pipe"
> -#define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
> +#define TRACEFS_ROOT			"/sys/kernel/tracing"
> +#define XE_CPER_EVENT_DIR		TRACEFS_ROOT "/events/xe/xe_error_cper"
> +#define XE_CPER_ENABLE			XE_CPER_EVENT_DIR "/enable"
> +#define XE_CPER_FORMAT			XE_CPER_EVENT_DIR "/format"
> +#define TRACEFS_TRACE_PIPE		TRACEFS_ROOT "/trace_pipe"
> +#define TRACEFS_TRACE			TRACEFS_ROOT "/trace"
>   
>   /* Timeout waiting for a trace event to appear (seconds) */
>   #define CPER_EVENT_TIMEOUT_SEC		10
>   
>   /* Initial trace buffer allocation; doubled on demand up to CPER_TRACE_BUF_MAX_SIZE */
> -#define CPER_TRACE_BUF_INIT_SIZE		65536
> -#define CPER_TRACE_BUF_MAX_SIZE		(16U * 1024 * 1024)
> +#define CPER_TRACE_BUF_INIT_SIZE	65536
> +#define CPER_TRACE_BUF_MAX_SIZE	(16U * 1024 * 1024)
> +
> +#define CPER_RECORD_SIG		0x52455043U  /* "CPER" */
> +#define CPER_RECORD_SIG_END		0xFFFFFFFFU
> +#define CPER_RECORD_REVISION		0x0100U
> +
> +/* Byte offsets of CPER record header fields */
> +#define CPER_RECORD_SIG_OFFSET		0U
> +#define CPER_RECORD_REVISION_OFFSET	4U
> +#define CPER_RECORD_SIG_END_OFFSET	6U
> +#define CPER_RECORD_SEC_COUNT_OFFSET	10U
> +#define CPER_RECORD_SEVERITY_OFFSET	12U
> +#define CPER_RECORD_LENGTH_OFFSET	20U
> +
> +/**
> + * CPER error_severity values (UEFI spec Table N-3)
> + * CPER_SEV_RECOVERABLE		0
> + * CPER_SEV_FATAL			1
> + * CPER_SEV_CORRECTED			2
> + * CPER_SEV_INFORMATIONAL		3
why include all if not used ?
> + */
> +#define CPER_SEV_CORRECTED		2U
> +
> +#define CPER_RECORD_HEADER_SIZE	128U
> +#define CPER_SECTION_DESC_SIZE		72U
>   
>   #endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
> index 5925ea698..c242664dc 100644
> --- a/tests/intel/xe_ras.c
> +++ b/tests/intel/xe_ras.c
> @@ -16,6 +16,9 @@
>   #include "igt.h"
>   #include "igt_sysfs.h"
>   #include "lib/igt_device.h"
> +#ifdef HAVE_LIBNL
> +#include "lib/igt_drm_ras_nl.h"
> +#endif
>   
>   #include "xe_cper.h"
>   
> @@ -594,6 +597,105 @@ static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t o
>   	return byte_arr_get_le(byte_arr, len, offset, 4);
>   }
>   
> +/* Node types for error counters */
> +#define NODE_ID_CORRECTABLE_ERROR 0
> +
> +/* Error types for error counter */
Either use "counters" or "counter".
> +#define ERROR_ID_CORE_COMPUTE 1
> +
> +#ifdef HAVE_LIBNL
> +static int get_counter(uint32_t node_id, uint32_t error_id)
> +{
> +	struct igt_drm_ras_nl_context ctx;
> +	uint32_t error_value = UINT32_MAX;
> +	int ret;
> +
> +	ret = igt_drm_ras_nl_init(&ctx);
> +	if (ret < 0) {
> +		igt_warn("Failed to initialize socket for get_error command (ret=%d)\n", ret);
Should it be get_error_counter?
> +		return ret;
> +	}
> +
> +	ctx.node_id = node_id;
> +	ctx.error_id = error_id;
> +
> +	ret = igt_drm_ras_nl_get_error_counter(&ctx);
> +	if (ret < 0) {
> +		igt_warn("get_error_counter failed from error command path (ret=%d)\n", ret);
> +		igt_drm_ras_nl_cleanup(&ctx);
> +		return ret;
> +	} else {
else is not required after return.
> +		error_value = ctx.error_value;
> +		igt_info("get_error_counter: node_id=%u error_id=%u value=%u\n",
> +			 ctx.node_id, ctx.error_id, ctx.error_value);
> +	}
> +
> +	igt_drm_ras_nl_cleanup(&ctx);
> +
> +	return error_value;
The function return int but error_value is initialized with UINT32_MAX.
> +}
> +#else
> +static int get_counter(uint32_t node_id, uint32_t error_id)
> +{
> +	igt_assert_f(false, "libnl is required to read the error counter\n");
> +	return -1;
> +}
> +#endif
> +
> +/**
> + * get_cper_raw_bytes - trigger a CPER dump by querying the error counter,
> + * capture the xe_error_cper trace event and decode its cper_raw field. The
> + * byte count is stored in @len. Caller must free() the returned array.
> + */
> +static uint8_t *get_cper_raw_bytes(int drm_fd, size_t *len)
> +{
> +	char cper_on_query_path[PATH_MAX];
> +	const char *cper_raw;
> +	uint8_t *byte_arr;
> +	char *event_line;
> +	int counter;
> +
> +#ifndef HAVE_LIBNL
> +	igt_assert_f(false, "libnl is required to read the error counter\n");
> +#endif
> +
> +	require_cper_tracefs();
> +
> +	get_cper_on_query_path(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
> +	igt_require_f(access(cper_on_query_path, F_OK) == 0,
> +		      "cper_on_query sysfs attribute not present at %s\n", cper_on_query_path);
> +
> +	start_cper_tracing(drm_fd);
> +	counter = get_counter(NODE_ID_CORRECTABLE_ERROR, ERROR_ID_CORE_COMPUTE);
> +	if (counter < 0) {
> +		stop_cper_tracing(drm_fd);
> +		igt_assert_f(false, "Failed to read error counter (ret=%d)\n", counter);
> +	}
> +
> +	event_line = wait_for_cper_event();
> +	if (!event_line) {
> +		stop_cper_tracing(drm_fd);
> +		igt_assert_f(false,
> +			     "No xe_error_cper trace event received within %d seconds\n",
> +			     CPER_EVENT_TIMEOUT_SEC);
> +	}
> +
> +	igt_debug("Captured trace event: %s\n", event_line);
> +	stop_cper_tracing(drm_fd);
> +
> +	cper_raw = parse_cper_event_field(event_line, "cper_raw", NULL);
> +	if (!cper_raw) {
> +		free(event_line);
> +		igt_assert_f(false, "cper_raw field not found in trace event\n");
> +	}
> +
> +	byte_arr = hexbuf_to_byte_arr(cper_raw, len);
> +	free(event_line);
> +	igt_assert_f(byte_arr, "Malformed cper_raw hex dump or allocation failure\n"); + + return byte_arr; +} + /** * SUBTEST: 
> cper_validate_tracefs_event * Description: Validate the xe_error_cper 
> tracefs event format and its @@ -670,8 +772,86 @@ static void 
> test_cper_validate_tracefs_event(int drm_fd) restore_cper_attrs(0); } 
> +/** + * SUBTEST: cper_validate_record_header + * Description: 
> Validate the CPER record header fields in the xe_error_cper + * 
> tracefs event. + */ + +/** + * test_cper_validate_record_header - get 
> the raw CPER record with + * get_cper_raw_bytes() and validate its 
> record header fields: + * bytes 0-3: signature == "CPER" (0x52455043)
> + *   bytes  4-5:   revision  == 0x0100
> + *   bytes  6-9:   signature_end == 0xFFFFFFFF
> + *   bytes 10-11:  section_count >= 1
> + *   bytes 12-15:  error_severity == CPER_SEV_CORRECTED
> + *   bytes 20-23:  record_length >= CPER_RECORD_HEADER_SIZE + section_count *
> + *                 CPER_SECTION_DESC_SIZE, and <= raw dump length
> + */
> +static void test_cper_validate_record_header(int drm_fd)
> +{
> +	uint32_t sig, sig_end, rec_len, min_len, sev;
> +	uint16_t rev, sec_cnt;
> +	uint8_t *byte_arr;
> +	size_t len;
> +
> +	byte_arr = get_cper_raw_bytes(drm_fd, &len);
> +
> +	if (len < CPER_RECORD_HEADER_SIZE) {
> +		free(byte_arr);
> +		igt_assert_f(false, "CPER raw dump too short: got %zu bytes, min %u\n",
> +			     len, CPER_RECORD_HEADER_SIZE);
> +	}
> +
> +	/* Decode all header fields */
> +	sig = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SIG_OFFSET);
> +	rev = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_REVISION_OFFSET);
> +	sig_end = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SIG_END_OFFSET);
> +	sec_cnt = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_SEC_COUNT_OFFSET);
> +	sev = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SEVERITY_OFFSET);
> +	rec_len = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_LENGTH_OFFSET);
> +	free(byte_arr);
> +
> +	/* signature: bytes 0-3 LE == "CPER" */
> +	igt_assert_f(sig == CPER_RECORD_SIG,
> +		     "CPER signature mismatch: got 0x%08x, expected 0x%08x\n",
> +		     sig, CPER_RECORD_SIG);
> +
> +	/* revision: bytes 4-5 */
> +	igt_assert_f(rev == CPER_RECORD_REVISION,
> +		     "CPER revision mismatch: got 0x%04x, expected 0x%04x\n",
> +		     rev, CPER_RECORD_REVISION);
> +
> +	/* signature_end: bytes 6-9 */
> +	igt_assert_f(sig_end == CPER_RECORD_SIG_END,
> +		     "CPER signature_end mismatch: got 0x%08x, expected 0x%08x\n",
> +		     sig_end, CPER_RECORD_SIG_END);
> +
> +	/* section_count: bytes 10-11 */
> +	igt_assert_f(sec_cnt >= 1,
> +		     "CPER section_count too small: got %u, min 1\n", sec_cnt);
> +
> +	/* error_severity: bytes 12-15 */
> +	igt_assert_f(sev == CPER_SEV_CORRECTED,
> +		     "CPER error_severity mismatch: got %u, expected %u\n",
> +		     sev, CPER_SEV_CORRECTED);
> +
> +	/* record_length: bytes 20-23 */
> +	min_len = CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE;
> +	igt_assert_f(rec_len >= min_len,
> +		     "CPER record_length too small: got %u, min %u\n", rec_len, min_len);
> +	igt_assert_f(rec_len <= len,
> +		     "CPER record_length too large (truncated record): got %u, max %zu\n",
> +		     rec_len, len);
> +
> +	igt_info("CPER record header OK: sig=0x%08x rev=0x%04x sec_cnt=%u sev=%u rec_len=%u\n",
> +		 sig, rev, sec_cnt, sev, rec_len);
> +}
> +
>   enum xe_cper_test {
>   	XE_CPER_VALIDATE_TRACEFS_EVENT,
> +	XE_CPER_VALIDATE_RECORD_HEADER,
>   };
>   
>   static void run_cper_test(enum xe_cper_test test, int fd)
> @@ -680,6 +860,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
>   	case XE_CPER_VALIDATE_TRACEFS_EVENT:
>   		test_cper_validate_tracefs_event(fd);
>   		break;
> +	case XE_CPER_VALIDATE_RECORD_HEADER:
> +		test_cper_validate_record_header(fd);
> +		break;
>   	default:
>   		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
>   	}
> @@ -711,6 +894,10 @@ int igt_main()
>   	igt_subtest("cper_validate_tracefs_event")
>   		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, xe);
>   
> +	igt_describe("Validate the CPER record header fields in the xe_error_cper tracefs event.");
> +	igt_subtest("cper_validate_record_header")
Use hyphens.

Regards,
Soham
> +		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, xe);
> +
>   	igt_fixture()
>   		drm_close_driver(xe);
>   }
--------------YAZ00vThFVK2qeo7CnxVQLQm
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p>Hi Ravi,</p>
    <div class="moz-cite-prefix">On 23-12-2026 14:58, Ravi Kishore
      Koppuravuri wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261223092807.2672026-4-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">Add the cper-record-header test to capture the xe_error_cper trace
event and validate the CPER signature, revision, signature terminator,
section count, severity, and record length.

Signed-off-by: Ravi Kishore Koppuravuri <a class="moz-txt-link-rfc2396E" href="mailto:ravi.kishore.koppuravuri@intel.com">&lt;ravi.kishore.koppuravuri@intel.com&gt;</a>
---
v5:
  - Moved the CPER record header test from xe_err_injection.c to xe_ras.c
  - Made libnl optional for xe_ras: libnl detection in meson.build now 
    comes before use and sets HAVE_LIBNL in config.h
  - Added get_counter() to xe_ras.c; added guard to check libnl availability in get_cper_raw_bytes()
  - Cosmetic changes (Soham)
v4:
  - Move the common CPER record capture functionality out of the subtests into
    a get_cper_raw_bytes() helper (Soham)
  - Release acquired resources on error paths before asserting on failure (Soham)
  - Replace numeric constants with macros
  - Align all assert messages to a common pattern
  - Cosmetic changes (Soham)

v3:
  - Added support to read the error counter before waiting for the CPER trace event
  - Cosmetic changes
---
 meson.build           |  11 ++-
 tests/intel/xe_cper.h |  40 +++++++--
 tests/intel/xe_ras.c  | 187 ++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 226 insertions(+), 12 deletions(-)

diff --git a/meson.build b/meson.build
index 820a732ae..74649222e 100644
--- a/meson.build
+++ b/meson.build
@@ -258,6 +258,13 @@ endif
 have = cc.has_function('memfd_create', prefix : '''#include &lt;sys/mman.h&gt;''', args : '-D_GNU_SOURCE')
 config.set10('HAVE_MEMFD_CREATE', have)
 
+libnl = dependency('libnl-3.0', required : false)
+libnl_genl = dependency('libnl-genl-3.0', required : false)
+have_libnl = libnl.found() and libnl_genl.found()
+if have_libnl
+	config.set('HAVE_LIBNL', 1)
+endif
+
 add_project_arguments('-D_GNU_SOURCE', language : 'c')
 add_project_arguments('-include', 'config.h', language : 'c')
 
@@ -408,10 +415,6 @@ endif
 build_testplan = get_option('testplan')
 build_sphinx = get_option('sphinx')
 
-libnl = dependency('libnl-3.0', required : false)
-libnl_genl = dependency('libnl-genl-3.0', required : false)
-have_libnl = libnl.found() and libnl_genl.found()
-
 subdir('scripts')
 
 subdir('lib')
diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
index c3f330915..3591f5624 100644
--- a/tests/intel/xe_cper.h
+++ b/tests/intel/xe_cper.h
@@ -9,18 +9,42 @@
 /* CPER: Common Platform Error Record, the UEFI-defined format for reporting hardware errors */
 
 /* tracefs paths */
-#define TRACEFS_ROOT		&quot;/sys/kernel/tracing&quot;
-#define XE_CPER_EVENT_DIR	TRACEFS_ROOT &quot;/events/xe/xe_error_cper&quot;
-#define XE_CPER_ENABLE		XE_CPER_EVENT_DIR &quot;/enable&quot;
-#define XE_CPER_FORMAT		XE_CPER_EVENT_DIR &quot;/format&quot;
-#define TRACEFS_TRACE_PIPE	TRACEFS_ROOT &quot;/trace_pipe&quot;
-#define TRACEFS_TRACE		TRACEFS_ROOT &quot;/trace&quot;
+#define TRACEFS_ROOT			&quot;/sys/kernel/tracing&quot;
+#define XE_CPER_EVENT_DIR		TRACEFS_ROOT &quot;/events/xe/xe_error_cper&quot;
+#define XE_CPER_ENABLE			XE_CPER_EVENT_DIR &quot;/enable&quot;
+#define XE_CPER_FORMAT			XE_CPER_EVENT_DIR &quot;/format&quot;
+#define TRACEFS_TRACE_PIPE		TRACEFS_ROOT &quot;/trace_pipe&quot;
+#define TRACEFS_TRACE			TRACEFS_ROOT &quot;/trace&quot;
 
 /* Timeout waiting for a trace event to appear (seconds) */
 #define CPER_EVENT_TIMEOUT_SEC		10
 
 /* Initial trace buffer allocation; doubled on demand up to CPER_TRACE_BUF_MAX_SIZE */
-#define CPER_TRACE_BUF_INIT_SIZE		65536
-#define CPER_TRACE_BUF_MAX_SIZE		(16U * 1024 * 1024)
+#define CPER_TRACE_BUF_INIT_SIZE	65536
+#define CPER_TRACE_BUF_MAX_SIZE	(16U * 1024 * 1024)
+
+#define CPER_RECORD_SIG		0x52455043U  /* &quot;CPER&quot; */
+#define CPER_RECORD_SIG_END		0xFFFFFFFFU
+#define CPER_RECORD_REVISION		0x0100U
+
+/* Byte offsets of CPER record header fields */
+#define CPER_RECORD_SIG_OFFSET		0U
+#define CPER_RECORD_REVISION_OFFSET	4U
+#define CPER_RECORD_SIG_END_OFFSET	6U
+#define CPER_RECORD_SEC_COUNT_OFFSET	10U
+#define CPER_RECORD_SEVERITY_OFFSET	12U
+#define CPER_RECORD_LENGTH_OFFSET	20U
+
+/**
+ * CPER error_severity values (UEFI spec Table N-3)
+ * CPER_SEV_RECOVERABLE		0
+ * CPER_SEV_FATAL			1
+ * CPER_SEV_CORRECTED			2
+ * CPER_SEV_INFORMATIONAL		3</pre>
    </blockquote>
    why include all if not used ?
    <blockquote type="cite" cite="mid:20261223092807.2672026-4-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+ */
+#define CPER_SEV_CORRECTED		2U
+
+#define CPER_RECORD_HEADER_SIZE	128U
+#define CPER_SECTION_DESC_SIZE		72U
 
 #endif /* XE_CPER_H */
diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
index 5925ea698..c242664dc 100644
--- a/tests/intel/xe_ras.c
+++ b/tests/intel/xe_ras.c
@@ -16,6 +16,9 @@
 #include &quot;igt.h&quot;
 #include &quot;igt_sysfs.h&quot;
 #include &quot;lib/igt_device.h&quot;
+#ifdef HAVE_LIBNL
+#include &quot;lib/igt_drm_ras_nl.h&quot;
+#endif
 
 #include &quot;xe_cper.h&quot;
 
@@ -594,6 +597,105 @@ static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t o
 	return byte_arr_get_le(byte_arr, len, offset, 4);
 }
 
+/* Node types for error counters */
+#define NODE_ID_CORRECTABLE_ERROR 0
+
+/* Error types for error counter */</pre>
    </blockquote>
    Either use &quot;counters&quot; or &quot;counter&quot;.
    <blockquote type="cite" cite="mid:20261223092807.2672026-4-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+#define ERROR_ID_CORE_COMPUTE 1
+
+#ifdef HAVE_LIBNL
+static int get_counter(uint32_t node_id, uint32_t error_id)
+{
+	struct igt_drm_ras_nl_context ctx;
+	uint32_t error_value = UINT32_MAX;
+	int ret;
+
+	ret = igt_drm_ras_nl_init(&amp;ctx);
+	if (ret &lt; 0) {
+		igt_warn(&quot;Failed to initialize socket for get_error command (ret=%d)\n&quot;, ret);</pre>
    </blockquote>
    Should it be&nbsp;<span style="white-space: pre-wrap">get_error_counter?</span>
    <blockquote type="cite" cite="mid:20261223092807.2672026-4-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+		return ret;
+	}
+
+	ctx.node_id = node_id;
+	ctx.error_id = error_id;
+
+	ret = igt_drm_ras_nl_get_error_counter(&amp;ctx);
+	if (ret &lt; 0) {
+		igt_warn(&quot;get_error_counter failed from error command path (ret=%d)\n&quot;, ret);
+		igt_drm_ras_nl_cleanup(&amp;ctx);
+		return ret;
+	} else {</pre>
    </blockquote>
    else is not required after return.&nbsp;
    <blockquote type="cite" cite="mid:20261223092807.2672026-4-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+		error_value = ctx.error_value;
+		igt_info(&quot;get_error_counter: node_id=%u error_id=%u value=%u\n&quot;,
+			 ctx.node_id, ctx.error_id, ctx.error_value);
+	}
+
+	igt_drm_ras_nl_cleanup(&amp;ctx);
+
+	return error_value;</pre>
    </blockquote>
    The function return int but error_value is initialized with&nbsp;<span style="white-space: pre-wrap">UINT32_MAX</span>.
    <blockquote type="cite" cite="mid:20261223092807.2672026-4-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+}
+#else
+static int get_counter(uint32_t node_id, uint32_t error_id)
+{
+	igt_assert_f(false, &quot;libnl is required to read the error counter\n&quot;);
+	return -1;
+}
+#endif
+
+/**
+ * get_cper_raw_bytes - trigger a CPER dump by querying the error counter,
+ * capture the xe_error_cper trace event and decode its cper_raw field. The
+ * byte count is stored in @len. Caller must free() the returned array.
+ */
+static uint8_t *get_cper_raw_bytes(int drm_fd, size_t *len)
+{
+	char cper_on_query_path[PATH_MAX];
+	const char *cper_raw;
+	uint8_t *byte_arr;
+	char *event_line;
+	int counter;
+
+#ifndef HAVE_LIBNL
+	igt_assert_f(false, &quot;libnl is required to read the error counter\n&quot;);
+#endif
+
+	require_cper_tracefs();
+
+	get_cper_on_query_path(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
+	igt_require_f(access(cper_on_query_path, F_OK) == 0,
+		      &quot;cper_on_query sysfs attribute not present at %s\n&quot;, cper_on_query_path);
+
+	start_cper_tracing(drm_fd);
+	counter = get_counter(NODE_ID_CORRECTABLE_ERROR, ERROR_ID_CORE_COMPUTE);
+	if (counter &lt; 0) {
+		stop_cper_tracing(drm_fd);
+		igt_assert_f(false, &quot;Failed to read error counter (ret=%d)\n&quot;, counter);
+	}
+
+	event_line = wait_for_cper_event();
+	if (!event_line) {
+		stop_cper_tracing(drm_fd);
+		igt_assert_f(false,
+			     &quot;No xe_error_cper trace event received within %d seconds\n&quot;,
+			     CPER_EVENT_TIMEOUT_SEC);
+	}
+
+	igt_debug(&quot;Captured trace event: %s\n&quot;, event_line);
+	stop_cper_tracing(drm_fd);
+
+	cper_raw = parse_cper_event_field(event_line, &quot;cper_raw&quot;, NULL);
+	if (!cper_raw) {
+		free(event_line);
+		igt_assert_f(false, &quot;cper_raw field not found in trace event\n&quot;);
+	}
+
+	byte_arr = hexbuf_to_byte_arr(cper_raw, len);
+	free(event_line);
+	igt_assert_f(byte_arr, &quot;Malformed cper_raw hex dump or allocation failure\n<a class="moz-txt-link-rfc2396E" href="mailto:);++returnbyte_arr;+}+/***SUBTEST:cper_validate_tracefs_event*Description:Validatethexe_error_cpertracefseventformatandits@@-670,8+772,86@@staticvoidtest_cper_validate_tracefs_event(intdrm_fd)restore_cper_attrs(0);}+/**+*SUBTEST:cper_validate_record_header+*Description:ValidatetheCPERrecordheaderfieldsinthexe_error_cper+*tracefsevent.+*/++/**+*test_cper_validate_record_header-gettherawCPERrecordwith+*get_cper_raw_bytes()andvalidateitsrecordheaderfields:+*bytes0-3:signature==">&quot;);
+
+	return byte_arr;
+}
+
 /**
  * SUBTEST: cper_validate_tracefs_event
  * Description: Validate the xe_error_cper tracefs event format and its
@@ -670,8 +772,86 @@ static void test_cper_validate_tracefs_event(int drm_fd)
 	restore_cper_attrs(0);
 }
 
+/**
+ * SUBTEST: cper_validate_record_header
+ * Description: Validate the CPER record header fields in the xe_error_cper
+ *		tracefs event.
+ */
+
+/**
+ * test_cper_validate_record_header - get the raw CPER record with
+ * get_cper_raw_bytes() and validate its record header fields:
+ *   bytes  0-3:   signature == &quot;</a>CPER&quot; (0x52455043)
+ *   bytes  4-5:   revision  == 0x0100
+ *   bytes  6-9:   signature_end == 0xFFFFFFFF
+ *   bytes 10-11:  section_count &gt;= 1
+ *   bytes 12-15:  error_severity == CPER_SEV_CORRECTED
+ *   bytes 20-23:  record_length &gt;= CPER_RECORD_HEADER_SIZE + section_count *
+ *                 CPER_SECTION_DESC_SIZE, and &lt;= raw dump length
+ */
+static void test_cper_validate_record_header(int drm_fd)
+{
+	uint32_t sig, sig_end, rec_len, min_len, sev;
+	uint16_t rev, sec_cnt;
+	uint8_t *byte_arr;
+	size_t len;
+
+	byte_arr = get_cper_raw_bytes(drm_fd, &amp;len);
+
+	if (len &lt; CPER_RECORD_HEADER_SIZE) {
+		free(byte_arr);
+		igt_assert_f(false, &quot;CPER raw dump too short: got %zu bytes, min %u\n&quot;,
+			     len, CPER_RECORD_HEADER_SIZE);
+	}
+
+	/* Decode all header fields */
+	sig = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SIG_OFFSET);
+	rev = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_REVISION_OFFSET);
+	sig_end = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SIG_END_OFFSET);
+	sec_cnt = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_SEC_COUNT_OFFSET);
+	sev = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SEVERITY_OFFSET);
+	rec_len = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_LENGTH_OFFSET);
+	free(byte_arr);
+
+	/* signature: bytes 0-3 LE == &quot;CPER&quot; */
+	igt_assert_f(sig == CPER_RECORD_SIG,
+		     &quot;CPER signature mismatch: got 0x%08x, expected 0x%08x\n&quot;,
+		     sig, CPER_RECORD_SIG);
+
+	/* revision: bytes 4-5 */
+	igt_assert_f(rev == CPER_RECORD_REVISION,
+		     &quot;CPER revision mismatch: got 0x%04x, expected 0x%04x\n&quot;,
+		     rev, CPER_RECORD_REVISION);
+
+	/* signature_end: bytes 6-9 */
+	igt_assert_f(sig_end == CPER_RECORD_SIG_END,
+		     &quot;CPER signature_end mismatch: got 0x%08x, expected 0x%08x\n&quot;,
+		     sig_end, CPER_RECORD_SIG_END);
+
+	/* section_count: bytes 10-11 */
+	igt_assert_f(sec_cnt &gt;= 1,
+		     &quot;CPER section_count too small: got %u, min 1\n&quot;, sec_cnt);
+
+	/* error_severity: bytes 12-15 */
+	igt_assert_f(sev == CPER_SEV_CORRECTED,
+		     &quot;CPER error_severity mismatch: got %u, expected %u\n&quot;,
+		     sev, CPER_SEV_CORRECTED);
+
+	/* record_length: bytes 20-23 */
+	min_len = CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE;
+	igt_assert_f(rec_len &gt;= min_len,
+		     &quot;CPER record_length too small: got %u, min %u\n&quot;, rec_len, min_len);
+	igt_assert_f(rec_len &lt;= len,
+		     &quot;CPER record_length too large (truncated record): got %u, max %zu\n&quot;,
+		     rec_len, len);
+
+	igt_info(&quot;CPER record header OK: sig=0x%08x rev=0x%04x sec_cnt=%u sev=%u rec_len=%u\n&quot;,
+		 sig, rev, sec_cnt, sev, rec_len);
+}
+
 enum xe_cper_test {
 	XE_CPER_VALIDATE_TRACEFS_EVENT,
+	XE_CPER_VALIDATE_RECORD_HEADER,
 };
 
 static void run_cper_test(enum xe_cper_test test, int fd)
@@ -680,6 +860,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
 	case XE_CPER_VALIDATE_TRACEFS_EVENT:
 		test_cper_validate_tracefs_event(fd);
 		break;
+	case XE_CPER_VALIDATE_RECORD_HEADER:
+		test_cper_validate_record_header(fd);
+		break;
 	default:
 		igt_assert_f(false, &quot;Invalid CPER test specified: %d\n&quot;, test);
 	}
@@ -711,6 +894,10 @@ int igt_main()
 	igt_subtest(&quot;cper_validate_tracefs_event&quot;)
 		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, xe);
 
+	igt_describe(&quot;Validate the CPER record header fields in the xe_error_cper tracefs event.&quot;);
+	igt_subtest(&quot;cper_validate_record_header&quot;)</pre>
    </blockquote>
    Use hyphens.<br>
    <br>
    Regards,<br>
    Soham
    <blockquote type="cite" cite="mid:20261223092807.2672026-4-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, xe);
+
 	igt_fixture()
 		drm_close_driver(xe);
 }
</pre>
    </blockquote>
  </body>
</html>

--------------YAZ00vThFVK2qeo7CnxVQLQm--
