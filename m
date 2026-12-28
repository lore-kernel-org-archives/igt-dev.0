Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E019B606A697
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 11:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kmUjrVtF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9995910EDD0;
	Mon, 28 Dec 2026 11:10:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDF2C10E401
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 11:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798456146; x=1829992146;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ublZ5M5RhLUIj0GxiUJsMhcGxXdnX1frLmDD7ldjQ9U=;
 b=kmUjrVtFC34uAZToxM5ACKxB68bHd+YFZjYGMrh20CIc85qpcJZxClVy
 czcCku8MQlbdz16NyXEdrCJoyiPMSTvdD8GseyaMV3j27vx9Y5zbuZXYv
 AGpommNtu2Wg4GMe+yzUhw0uAU+dtvMzYmFvzbCUHze6QluBGdzn30+QX
 I/3fMSEU3qNA9AsTuFJc4+wJVBVsLJBKgPbhXNvRBXwSVmJAgx+cAf4s6
 yK8xuAPPZ/JhH/t52knl8m1mb6CHwN08igiKUYCIH5vJ7uptHWvg8c3HN
 nPchFHLfS99NLlN2nWjIwazRXo6bWa/dpuXj//rx79U6QQj/wRQDdHMSU A==;
X-CSE-ConnectionGUID: 1PLhzh4+SJSLoYVCG21Rrg==
X-CSE-MsgGUID: jGAJAqFZQJWuVguKoYW9Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="6996559"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="6996559"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 03:09:06 -0800
X-CSE-ConnectionGUID: FKerMAyBR7y5+XG2WYV+gw==
X-CSE-MsgGUID: GvsOvu2NR8KuYIneldb9bg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="19987251"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 03:09:05 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 03:09:04 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 03:09:04 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.23)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 03:09:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wstC1NYICStOOzYzw9JgODLu9vftXDF1bXE/XbL8zV9Toou3ttbQadbFIXSBclkH8HVD/fNUPX9Okb+kF6UHXUHUX+yFMKJnM1YTidliJTWShCg3KYtnPANZ7eYhnBCHephk9xVFQX7ukbIDnlPgChp+kYHhCmJusKrZ1MyRBFEOuuRnNFJ3mOys3Fkb7vi/FEqLJt921v8f4h7ghj//md+BBh1gHgEVT/oHEZxvJCPO2R1BLGuRyT7rXBTocK5YK6fdrLxXzj++2ppYyWoLQ6cTINfPXY1aVT5zQs8o0+Hz/LxCa+hLb09Kd45H0CumbhNNRW3WMOS7LFM18gxOLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ublZ5M5RhLUIj0GxiUJsMhcGxXdnX1frLmDD7ldjQ9U=;
 b=HbZnAde2I+jXvEbaoWnn8aMmJA4pdswMnU4jIUKJyuGfpdps4zseButn2W5l8d4uRv60goNtt1BlxAN2xZLYh4XRqYmOFbqZsNn0YfVWQJAQwKVczYBL6+RXR8qhc0N5xhsv6EzA3GpAoz0wmSUMK06PA0vxvbcRvdIlZdW3EQXusRbjtIwN8iuh1ksefx6UIp+nubsfQbNJism0JBtRGGRVYKD1M/RJm2E/NTX/nVhgJlvjvyFzY1kKxtL0tCj8p3k6lj4847hQN8sXPTH1cdm5dxG2FF7N5vO3wH3PBSrZuEpHCTJgR+XvIOp616sK3gsXVPff84nrZcDEuVBrMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by CO1PR11MB5156.namprd11.prod.outlook.com (2603:10b6:303:94::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 11:09:01 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 11:09:01 +0000
Message-ID: <5b834e74-e035-43bc-8ed6-c2d4c1e8f2a5@intel.com>
Date: Mon, 28 Dec 2026 16:38:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/4] tests/intel/xe_ras: add CPER tracefs event format
 validation
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261226105806.1218346-1-ravi.kishore.koppuravuri@intel.com>
 <20261226105806.1218346-2-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261226105806.1218346-2-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0183.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a9::10) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|CO1PR11MB5156:EE_
X-MS-Office365-Filtering-Correlation-Id: 75d239e5-4939-4c07-f09e-08df64d2fa0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|22082099003|18002099003|261102123227099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261022113327099003|261022075727099003|261028144727099003|261021121427099003|261009223027099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: dFzlPpb2dt5d0n4JpPckp7NBOKkWXhwtMxgTNwc7+zxIEJlXLC9chTLtHC/5DvrnppET+1XUTy6hY+7MXxGQiHqmETM453aSNBXTTIuJTJYrrFqxfBmCpIXT9Iv7vISrErqOne8ltQvb0cq+LQ13pN7Zg671uctz+t5c+zKNQ0V8dNp+NljGR12CZHOoOtL2oGIngVNTi4ZmNMszFAGTL5wkMOgJzpMmpn50+ZyiaAyaGulstDOno53jGgr6vl06Dudye6pKvBRWsM3t0YQqsZjHMRHbnvxRESSc6G+wvHTWB/sS2Zk6bZOhuz4YPq769vq7MwJwq+agRcKLQ+bt81rRz/6vVpwMWvQYozTHZL6Cj76jKDQx5SjH1bjKfxTwmGPPJNFUCrSJMeBy/z2gdSXmfvt4okzTTFFIh/gjZtHwgv7SPjFPHMuOhdsbR0SeX4iAP/HoRuBAFPqqLXxM3ERd3ZhzJ4fCDjyK4OULNKirLPZQtdFR3rwP+vi1gbnAudQ72+4PUoM/NWeQVj/rdL/nT7lXq9pLUb/ad+ts5NNESXZMcCnCrDDa5nkHvvkpmFgT4vIrHJu5ZKqUbEXIsCTysBcWKJ/bhttk/Mn6iD1vWPQMOyJr4pA+BqcnM2NPsVqJGdC+aT4sDYPEu6arXkhu/BRUlGvQto700W9iNp4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(261102123227099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022113327099003)(261022075727099003)(261028144727099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RVl0RWlaL2EwalMxRjRiME5nL0VxMHpmSVhveHF3Vlk2d2FBTWJkZHZqa3pX?=
 =?utf-8?B?VFVMNDlRYThxN0FsRVZTYmlSWFdhR3FhWFBkVGxZL3N4cnVnU3VOUGFqWkhK?=
 =?utf-8?B?anJneXFlOXFESG5BUmZCUU03REowSGpXcGhGc2tWY0wwZTM0S1Bpa3Q4UElJ?=
 =?utf-8?B?OTQ0bzE3clExYkVNQ25pQlZUZC84d3Z0eWR4RFR1OVJOVGZScTROZDliK1ov?=
 =?utf-8?B?d0xCUFBSOWNQa0srNnRiTWl2NXRHdStsRUtwVUp1NTdzV1ppRGc3NWxWS2NR?=
 =?utf-8?B?aFJsazFkNEoxS3JRKzh6THp0V2hFRjQ2RENmT0FENCt3cEVucjdWQUgvNmRt?=
 =?utf-8?B?R01EdFZzRStpWGVFcjJISlRvckJzZFB4NXlwVzNLYzJsKzU4SEVWVGZhSVk2?=
 =?utf-8?B?ZXl4OXI5L201Z0VUQWVjUkc4cCtwc1VyODBBcUI2ZjFJK0xqZHpma0ZnSVh5?=
 =?utf-8?B?cTYzbzJtRE45RHVRKzRaN3h6aTI5MnVwbzZjcm5WcG5zTVp3MTFWQ2RPRVgr?=
 =?utf-8?B?UytSR3pjM2lvY3ZHUVRtdElON0JtQ2tQNG9zYVBFOGhqOXpSa1p2VkFWMjIw?=
 =?utf-8?B?aDdmdTRDZVJTSkorblpKWEpQWDQ1anhSRFVGcVkvNDUxZElwWVlxVjh6RDhs?=
 =?utf-8?B?dmE2amlkbmg3R0VBNUdOZmFoem45RmpLTE56dmJGQW5kaEM4TDFWU3JRVkta?=
 =?utf-8?B?SWpMaDF6ZDFNbkw1bi9ZVW9Rb1JKSWQvNENRQXBwWFRwbWdVZ3hmUldkckNX?=
 =?utf-8?B?ckwrZitDb3BYdVRPRU1PN2JvQ2MrWC83VkdUd3Btd0RtaXFaWW5aOTQyTVg2?=
 =?utf-8?B?UWNGUnhTVDA5WUplVXNMVXFHNTZ6SUx0R2lGWVdOd29SczZhQ2VpN1ozYXFm?=
 =?utf-8?B?THFNOENhb0xJYTYzOUF0ZnNCckRCZVArYTgySGxoUzlWVm1TUkZZV1VxWHh6?=
 =?utf-8?B?R0NWZ0p3NmxmVFdOQWYxckdPYXQ1QVdoMEFaTTlqZkRvY1RsbXYrcXd5UlRW?=
 =?utf-8?B?b2dZajlSK3RvM1VYK2NSV0FYbU5aR2RLUzZlcWFzVTg2TUpVcllZRThuaEtm?=
 =?utf-8?B?NERNOUthUjVKd01yR3UxOEN6TWZlUG5DbVBTMndTRUU1Q0xjSk05MlQyMjJt?=
 =?utf-8?B?d0FpZCtQTURaQXg1bmgvNzNQZnczampKaTRoOW9uV0dNdGxQZmtVdlhuM0dv?=
 =?utf-8?B?YXVJMTVPSHJnWWRwbmlPM1N5WE8zcUJTOHRJK2ZPYjB5V0hwQm0xRi9iUDY5?=
 =?utf-8?B?SEF3Rms5SEZUZjQ0NE02a0JHMU9HRWllUWxmQjF2TGJNUjExSTFLbzdNQlF6?=
 =?utf-8?B?R0hXeEcvK1pGeEtoRUhGRnI2cllXcFRBOXoxWmQyNHRjYTkyTnpYREc0Y2FY?=
 =?utf-8?B?SDFpUzFxR2t4RWNPTFBNekpJUkExVGx0Q0ZBVFVIaFp4TjlxNHZ0NDBBU1Rn?=
 =?utf-8?B?ZzZ1aC9OUFBmZ0JOVGprYTBWUklVYStUSUwyZ2Y5cDhsWnJlbHRZb1NMVGFz?=
 =?utf-8?B?SmkxUHFiaVFlOHQzQUJxMG1PdkRvVUR1RVA5bm9xMkxlL2xQZ0hURjdyenM4?=
 =?utf-8?B?ZGNNUVRtUWxxc0JsbXJOT1JNZG84TkFqekc0cldweGlPVmpPV3dVdVJ2bm5Q?=
 =?utf-8?B?WmdpeUF5MFlkZFdGckliSEFjSDVoS2FuMEpTMDlvWk1uanFCb09GeW9VRXpQ?=
 =?utf-8?B?VGRIRUx2M1Jkbk9yWUdRcEc4dGxoRkk4aVNveWhIWkNNb0FiemlXUi9GSXYy?=
 =?utf-8?B?ZVhZa1JFbDRCUHZDRzdsdDh4SjlLejhXeUpRb0ZOcVBkV2VOR3pvNzZER2ph?=
 =?utf-8?B?TUNLeVVHTmRyQ0J4Wk0xQ1JUUjh0Vk9QdG5QaVpHNi9pWlRJMlpqemF2TW94?=
 =?utf-8?B?MXFDcXo1djRwQXN0ZWRxMktweG9XSzh6Q2dHRXQ0bitlMUVrYUpuaG9tYUVl?=
 =?utf-8?B?Q1lXUzdjZDl5YnNETFN6Z2RlUEZCVm9aRmVpaHJ4Qm1LVHozM1pKck9BL2Jq?=
 =?utf-8?B?eVlwSGNDeDhvTVFyS3dIMnpCODg4MHlMRStXYUtvaHdwL01OS2NaSGQrVEZN?=
 =?utf-8?B?SGtNdzVidmhkWTBIdzdhMVNjWnFFTEJSVDdWZHcvYkFmY1Q0V1lYeVZXWitR?=
 =?utf-8?B?d3NIL1FwZHgwYmlxTWtQbWI4T3I4bS9aWEZ0Nm5tUnVaV29GR05KVDQ2ZHlo?=
 =?utf-8?B?N201QkVjS044QWFHa0cvaTVpblFIVk9EbURNTDVDdmpYM2tZenAvYWRlVkw5?=
 =?utf-8?B?TEtDdkI2OGt6Zmp1SGFnbU0wNlhRNjFUQzR6b3pXWEN4dG5COXVQdzRqUmtz?=
 =?utf-8?B?SEtia0NlK29yOEFnOVM3K3FoZkgzVm9DT1E3TzVaelYxVndyeWNmcmNTY0VX?=
 =?utf-8?Q?lKVdr3uBHW5bSPVY=3D?=
X-Exchange-RoutingPolicyChecked: UVxaY+UBw1nuCaLetbwdQCp25vPof96pCOOIIu8og9gE3HCpBGM3nGf7Noa2OLDSzKBeWgs84MUxfrX2VIr8ykrW6ycm+iuszXH+FjPg0ZoldaTW7VkBMRd5nkYndSg+YubNK7xliYoVPcDxC6L6onnbLzi8ZUNRsg0gHgqaFvBp1ynQwtQUq/UTPzdn6CzX1ifri8hu42D0C3SMtMgXvgHfOfDvJrfeAok7dUhg0W6LcD5Z0bskzSxNhafdGt0cSl3+BuTjuaHFmbsvdsk6DpDPERb2gyG4GazpWjozZ/+nHwOe/dY4467bcC1QP0M+n7W160pDPfTu2HqjNcJqbg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 75d239e5-4939-4c07-f09e-08df64d2fa0b
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:09:01.1957 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XcnQJUowa7jAMvPODim826JZyOAj2QmXeLPghvAqeB/1Sb5WlMKAJZEASobv1mWFMsp1C+OQ5l5hqqJNc3Ri8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5156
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
> Add Common Platform Error Record (CPER) tracefs paths and verify the
> existence of xe_error_cper event and cper_on_query sysfs entry, exposes
> the expected format fields, and supports enable/disable through tracefs
> and sysfs
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v6:
>    - Restore CPER attributes without asserting (Soham)
>    - Cosmetic changes (Soham)
> v5:
>    - Moved the CPER tests from xe_err_injection.c to xe_ras.c (Soham)
>    - Added write_attr() and read_attr() as helpers for configure_xe_cper_tracefs(), configure_xe_cper_on_query() and assert_attr_value() (Soham)
>    - Saved the original event and cper_on_query values and restored them through an exit handler (Soham)
>    - Read the format file in a loop with handling for read errors and buffer increased from 4096 to 8192 bytes (Soham)
>    - Cosmetic changes (Soham)
> v4:
>    - Removed redundant macro TRACEFS_TRACE_CLEAR (Soham)
>    - Replaced is_dir_exist() with access() (Soham)
>    - Handled error handling scenarios before asserting on failure (Soham)
>    - Created assert_attr_value() and get_cper_on_query_path() to avoid code redundancy (Soham)
>    - Cosmetic changes (Soham & Kamil)
>
> v3:
>    - Introduced validation of configuring cper_on_query sysfs entry for CPER records
> ---
>   tests/intel/xe_cper.h |  19 +++
>   tests/intel/xe_ras.c  | 281 ++++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 300 insertions(+)
>   create mode 100644 tests/intel/xe_cper.h
>
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> new file mode 100644
> index 000000000..74003eb2d
> --- /dev/null
> +++ b/tests/intel/xe_cper.h
> @@ -0,0 +1,19 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef XE_CPER_H
> +#define XE_CPER_H
> +
> +/* CPER: Common Platform Error Record, the UEFI-defined format for reporting hardware errors */
> +
> +/* tracefs paths */
> +#define TRACEFS_ROOT		"/sys/kernel/tracing"
> +#define XE_CPER_EVENT_DIR	TRACEFS_ROOT "/events/xe/xe_error_cper"
> +#define XE_CPER_ENABLE		XE_CPER_EVENT_DIR "/enable"
> +#define XE_CPER_FORMAT		XE_CPER_EVENT_DIR "/format"
> +#define TRACEFS_TRACE_PIPE	TRACEFS_ROOT "/trace_pipe"
Include only when being used
> +#define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
Same as above
> +
> +#endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
> index c98a10f00..350184c68 100644
> --- a/tests/intel/xe_ras.c
> +++ b/tests/intel/xe_ras.c
> @@ -4,11 +4,17 @@
>    */
>   
>   #include <errno.h>
> +#include <fcntl.h>
> +#include <limits.h>
> +#include <stdio.h>
>   #include <string.h>
>   #include <unistd.h>
>   
>   #include "igt.h"
>   #include "igt_sysfs.h"
> +#include "lib/igt_device.h"
> +
> +#include "xe_cper.h"
>   
>   /**
>    * TEST: Test Xe RAS (Reliability, Availability, Serviceability) functionality
> @@ -48,6 +54,9 @@ static struct {
>   	int orig_health;
>   } gpu_health_ctx = { .sys_fd = -1, .orig_health = -1 };
>   
> +static char cper_on_query_attr[PATH_MAX];
> +static char cper_enable_orig, cper_on_query_orig;
> +
>   static void restore_gpu_health(int sig)
>   {
>   	if (gpu_health_ctx.sys_fd < 0)
> @@ -131,6 +140,274 @@ static void test_gpu_health_state(const char *state)
>   	free(health);
>   }
>   
> +/**
> + * try_write_attr - write bool to a tracefs/sysfs attribute
> + * @path: attribute path
> + * @state: 1 - true, 0 - false
> + */
> +static int try_write_attr(const char *path, bool state)
If it is only used by cper then would it be better to use cper_ prefix ?
> +{
> +	const char val = state ? '1' : '0';
> +	ssize_t ret;
> +	int fd, err;
> +
> +	fd = open(path, O_WRONLY);
> +	if (fd < 0)
> +		return -errno;
> +
> +	ret = write(fd, &val, 1);
> +	err = ret < 0 ? -errno : ret != 1 ? -EIO : 0;
> +	close(fd);
> +	return err;
> +}
> +
> +static void write_attr(const char *path, bool state)
If it is only used by cper then would it be better to use cper_ prefix ?
> +{
> +	int err = try_write_attr(path, state);
> +
> +	igt_assert_f(!err, "Failed to write '%c' to %s: %s\n",
> +		     state ? '1' : '0', path, strerror(-err));
> +
> +	igt_info("%s: %s\n", path, state ? "enabled" : "disabled");
> +}
> +
> +/**
> + * configure_xe_cper_tracefs - enable / disable the xe_error_cper trace event
> + * @state: true to enable the event, false to disable it
> + */
> +static void configure_xe_cper_tracefs(bool state)
> +{
> +	write_attr(XE_CPER_ENABLE, state);
> +}
Directly use the function. No need of this wrapper.
> +
> +/**
> + * require_cper_tracefs - skip the test if the xe_error_cper trace event is missing
> + */
> +static void require_cper_tracefs(void)
For calling the single function wrapper is not required.
> +{
> +	igt_require_f(access(XE_CPER_EVENT_DIR, F_OK) == 0,
> +		      "xe_error_cper trace event not present at %s\n"
> +		      "(kernel xe driver may not have CONFIG_TRACING enabled)\n",
> +		      XE_CPER_EVENT_DIR);
> +}
> +
> +/**
> + * get_cper_on_query_path - build the sysfs path of the device's cper_on_query attribute
> + * @drm_fd: DRM device fd
> + * @path: output buffer for the path
> + * @size: size of @path
> + */
> +static void get_cper_on_query_path(int drm_fd, char *path, size_t size)
> +{
> +	char pci_slot_name[NAME_MAX];
Use PCI_SLOT_NAME_SIZE+1.
> +	int ret;
> +
> +	igt_device_get_pci_slot_name(drm_fd, pci_slot_name);
> +	ret = snprintf(path, size, "/sys/bus/pci/devices/%s/cper_on_query", pci_slot_name);
> +	igt_assert_f(ret > 0 && (size_t)ret < size,
> +		     "cper_on_query path for %s truncated (size=%zu)\n", pci_slot_name, size);
> +}
> +
> +/**
> + * configure_xe_cper_on_query - enable or disable the device's cper_on_query sysfs attribute
> + * @drm_fd: DRM device fd
> + * @state: true to enable cper_on_query, false to disable it
> + */
> +static void configure_xe_cper_on_query(int drm_fd, bool state)
> +{
> +	char path[PATH_MAX];
> +
> +	get_cper_on_query_path(drm_fd, path, sizeof(path));
> +	write_attr(path, state);
> +}
> +
> +/*
> + * Match whole field names so that e.g. "cper" is not satisfied by "cper_len".
> + * Fields appear as "field:<type> <name>;" or "field:<type> <name>[<n>];".
> + */
> +static bool format_has_field(const char *format, const char *field_name)
> +{
> +	size_t len = strlen(field_name);
> +	const char *pos = format;
> +
> +	while ((pos = strstr(pos, field_name))) {
> +		if (pos > format && pos[-1] == ' ' &&
> +		    (pos[len] == ';' || pos[len] == '['))
> +			return true;
> +		pos += len;
> +	}
> +
> +	return false;
> +}
> +
> +/**
> + * read_attr - read the value of tracefs/sysfs attribute
> + * @path: attribute path
> + *
> + * Returns '1' for enabled, '0' for disabled.
> + */
> +static char read_attr(const char *path)
If it is only used by cper then would it be better to use cper_ prefix ?

Regards,
Soham
> +{
> +	ssize_t bytes_read;
> +	char val;
> +	int fd;
> +
> +	fd = open(path, O_RDONLY);
> +	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", path, strerror(errno));
> +	bytes_read = read(fd, &val, 1);
> +	close(fd);
> +	igt_assert_f(bytes_read == 1, "Failed to read %s: %s\n", path,
> +		     bytes_read < 0 ? strerror(errno) : "empty file");
> +
> +	return val;
> +}
> +
> +/**
> + * assert_attr_value - assert the value of tracefs/sysfs attribute
> + * @path: attribute path
> + * @expected: expected value
> + */
> +static void assert_attr_value(const char *path, char expected)
> +{
> +	char val = read_attr(path);
> +
> +	igt_assert_f(val == expected, "%s: expected '%c', got '%c'\n", path, expected, val);
> +}
> +
> +/**
> + * restore_cper_attrs - write back the values saved by save_cper_attrs()
> + * @sig: signal number when called as an exit handler, 0 when called directly
> + */
> +static void restore_cper_attrs(int sig)
> +{
> +	int err;
> +
> +	if (!cper_on_query_orig && !cper_enable_orig)
> +		return;
> +
> +	igt_info("Restoring original CPER attribute values (sig=%d)\n", sig);
> +
> +	if (cper_on_query_orig) {
> +		err = try_write_attr(cper_on_query_attr, cper_on_query_orig == '1');
> +		if (err)
> +			igt_warn("Failed to restore %s: %s\n", cper_on_query_attr, strerror(-err));
> +		cper_on_query_orig = 0;
> +	}
> +	if (cper_enable_orig) {
> +		err = try_write_attr(XE_CPER_ENABLE, cper_enable_orig == '1');
> +		if (err)
> +			igt_warn("Failed to restore %s: %s\n", XE_CPER_ENABLE, strerror(-err));
> +		cper_enable_orig = 0;
> +	}
> +}
> +
> +/**
> + * save_cper_attrs - remember the current event / cper_on_query values and
> + * install an exit handler that restores them if the test aborts midway
> + * @on_query_path: path of the device's cper_on_query attribute
> + */
> +static void save_cper_attrs(const char *on_query_path)
> +{
> +	/* To avoid saving values left modified by a failed subtest as the originals */
> +	restore_cper_attrs(0);
> +
> +	snprintf(cper_on_query_attr, sizeof(cper_on_query_attr), "%s", on_query_path);
> +	cper_on_query_orig = read_attr(cper_on_query_attr);
> +	cper_enable_orig = read_attr(XE_CPER_ENABLE);
> +	igt_install_exit_handler(restore_cper_attrs);
> +}
> +
> +/**
> + * SUBTEST: cper-validate-tracefs-event
> + * Description: Validate the xe_error_cper tracefs event format and its
> + *		enable/disable toggles.
> + */
> +
> +/**
> + * test_cper_validate_tracefs_event - verify the tracefs event directory and format
> + * file contain the expected field names emitted by the xe_error_cper
> + * TRACE_EVENT definition (TP_STRUCT__entry fields).
> + */
> +static void test_cper_validate_tracefs_event(int drm_fd)
> +{
> +	static const char * const cper_fields[] = {
> +		"dev", "platform_id", "fru_id", "sev", "ihdr_raw", "cper_len", "cper",
> +	};
> +	char cper_on_query_path[PATH_MAX];
> +	char format_buf[8192] = { 0 };
> +	size_t len = 0;
> +	ssize_t ret;
> +	int fd;
> +
> +	require_cper_tracefs();
> +
> +	get_cper_on_query_path(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
> +	igt_require_f(access(cper_on_query_path, F_OK) == 0,
> +		      "cper_on_query sysfs attribute not present at %s\n", cper_on_query_path);
> +
> +	save_cper_attrs(cper_on_query_path);
> +
> +	fd = open(XE_CPER_FORMAT, O_RDONLY);
> +	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", XE_CPER_FORMAT,
> +		     strerror(errno));
> +
> +	do {
> +		ret = read(fd, format_buf + len, sizeof(format_buf) - 1 - len);
> +		if (ret > 0)
> +			len += ret;
> +	} while (ret > 0 && len < sizeof(format_buf) - 1);
> +	close(fd);
> +
> +	igt_assert_f(ret >= 0, "Cannot read %s: %s\n", XE_CPER_FORMAT, strerror(errno));
> +	igt_assert_f(len > 0, "Empty format file at %s\n", XE_CPER_FORMAT);
> +	igt_assert_f(len < sizeof(format_buf) - 1,
> +		     "Format %s larger than %zu bytes\n", XE_CPER_FORMAT, sizeof(format_buf) - 1);
> +	format_buf[len] = '\0';
> +
> +	/* Verify that all TP_STRUCT__entry fields are present in the format */
> +	for (size_t i = 0; i < ARRAY_SIZE(cper_fields); i++)
> +		igt_assert_f(format_has_field(format_buf, cper_fields[i]),
> +			     "Missing '%s' field in xe_error_cper format\n", cper_fields[i]);
> +
> +	igt_debug("xe_error_cper tracefs format verified:\n"
> +		  "Below is the content of %s:\n"
> +		  "=========================================\n"
> +		  "%s"
> +		  "=========================================\n"
> +		  "\n", XE_CPER_FORMAT, format_buf);
> +
> +	/* Verify enable/disable toggle */
> +	configure_xe_cper_tracefs(true);
> +	assert_attr_value(XE_CPER_ENABLE, '1');
> +
> +	configure_xe_cper_tracefs(false);
> +	assert_attr_value(XE_CPER_ENABLE, '0');
> +
> +	/* Verify cper_on_query sysfs attribute can be toggled */
> +	configure_xe_cper_on_query(drm_fd, true);
> +	assert_attr_value(cper_on_query_path, '1');
> +
> +	configure_xe_cper_on_query(drm_fd, false);
> +	assert_attr_value(cper_on_query_path, '0');
> +
> +	restore_cper_attrs(0);
> +}
> +
> +enum xe_cper_test {
> +	XE_CPER_VALIDATE_TRACEFS_EVENT,
> +};
> +
> +static void run_cper_test(enum xe_cper_test test, int fd)
> +{
> +	switch (test) {
> +	case XE_CPER_VALIDATE_TRACEFS_EVENT:
> +		test_cper_validate_tracefs_event(fd);
> +		break;
> +	default:
> +		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
> +	}
> +}
> +
>   int igt_main()
>   {
>   	int xe;
> @@ -153,6 +430,10 @@ int igt_main()
>   		restore_gpu_health(0);
>   	}
>   
> +	igt_describe("Validate xe_error_cper tracefs event format and its enable/disable toggles");
> +	igt_subtest("cper-validate-tracefs-event")
> +		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, xe);
> +
>   	igt_fixture()
>   		drm_close_driver(xe);
>   }
