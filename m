Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94546606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 09:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J/PHdpci
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 476261120B8;
	Wed,  9 Dec 2026 09:46:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 464FE1120B8
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 09:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796809505; x=1828345505;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=F3Ql89hcLSxNpH50okxu+3rxp7pMBCcTMoqnu490/8M=;
 b=J/PHdpciat1LCe0J+FywvPHvftcLQ0KG634t6PXElopN55UrNEd52OxT
 x2qIm2iG4sDEC5OsolmR2kgixFRdWGx78+SixBPtalpGkt/vsvyOeF9tk
 w9P02vIpWoXf0TdHAurHG8kHEE1PGQpWIwfaiWTaAQrtEKAdkXhXLdReQ
 O5zQrMQNpuIoOm2sJymjRaj3k9lMIgkVldjmvoDDP3oGuKApsQ5vnYvrU
 pF2K2LwzvOSFor6HuigivfYBSAWKkREHKhvJvpisK6Sm2uC84b2yj/BM0
 +qI0M0dtVSmVqvARNPWEE6r6+WbXS7aEBeMjVjAxPtOLSbIOCXCpLoaJS w==;
X-CSE-ConnectionGUID: Pcyu37cRRi2k3nO5beF2iQ==
X-CSE-MsgGUID: ad3GDFpTTuuy/HvbzM0Y4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5784203"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5784203"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:45:04 -0800
X-CSE-ConnectionGUID: uhIwMUAIScKgd0Be8fF7MA==
X-CSE-MsgGUID: EKHIsQ1dQAaNjrGCix1DxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16961636"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:45:04 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 01:45:03 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 01:45:03 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.56) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 01:45:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ov9My1GNEKZKFfrrmTTadFiuqE+yaIc67jGwzp76CysfXpieSIRVji3AnU9MFkZO6THrKGSnzFipYuINCzleBZmN4McS159ka5DZzfIFxGtRh44r5tJj5ACh4zZUeI7H5HEXfew8WrDA8D1Tpa3SLaIX/XhP1vSl61SdHtNi6CT9pJ25elOfN+kp6TDREzrTxGwBRUS0OcxHvMklaklHw58OKv7NyzakogfFmkB/K88fCzNzujQNOyv2ngroioqO9Km48PiCIC7l8SGIzG5XcD3hvsvPFMGeGXyarEaKDGNpbxowIdzLDueuGf+W0q5tY58SfpMUNAowzRArC76iqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F3Ql89hcLSxNpH50okxu+3rxp7pMBCcTMoqnu490/8M=;
 b=q0OPX85YKDAfBDYtxsmch+WVyUNI3XYShoA7Lmwh3oWiC7q64PLgtp2KwI0W3R2ghZm/DaJJdAXaqvOxxj+jHaBgEJED41pjiGoU1EI3yeMxwKpYZo4y9cRHiTKhn9sqRGAvaMMLqyGUwW2Us9kln6+d8lsq0coSCgGAhiWvazPYnoXXbrXdhED0HDmAcYHnpJE2TBZHWI9UivItmtO19qCnjvXjCek9GIJFXaWKGztYSEsFz4JDLlw2Bf/KMLMeJDY3ZAPxrBmW/VRIBbPeQFgrlLvts38rzZfV6kQhKFmftSF4IUn8jCGUhE+ikdAwhcCDXi7H+Zl7lUGD8N2cZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by CH3PR11MB8545.namprd11.prod.outlook.com
 (2603:10b6:610:1bc::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 9 Dec
 2026 09:44:54 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:44:54 +0000
Date: Wed, 9 Dec 2026 09:44:45 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 01/12] tools/gputop/xe_gputop: fix struct layout
Message-ID: <ps7w74cr2yxpuqypofmwez7jrk7kjbtzztioun365znfbxcee6@3dtx6oc3pm7r>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <c41407b1af3c1f1aad8f2e67059f00344c59bb00.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <c41407b1af3c1f1aad8f2e67059f00344c59bb00.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DUZPR01CA0001.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c3::10) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|CH3PR11MB8545:EE_
X-MS-Office365-Filtering-Correlation-Id: 88998c08-a75c-48ce-a35f-08df55d9145c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|261022105027099003|261021121427099003|261026140227099003|261021123027099003|261102123227099003|10067099003|261028144727099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: e5+3qA5eHcH0nEKkryBmKexsoqyei3uB2aPWCEG2TgWiE0xao/SQ5Hpu7IaslbzWUE4KbfF7UcpUzwHtYhMLHVtrbg4PxTHDV58bSc2u4Z2rP7Ugv4u94njFlfv68kGR9RCceaPKhOZQVjtOsDd8dV66aBSUj73V7ujrMNOo8riq8eZhkMJuh0fqGW98bAbSAeEHzjHWsI6BeKpY0XbUhnlfI8jktGhpD5aVw0fdH1UEO6uhZ6dNdZTWwoHNJ96Syh2FRJvDNaHSTiTgBmWszoNsgPEJVCJN09VI/WQQczWswc8dY93b0wu2TUJbiJ6qQhHHA2equoJ4Ae2PlqcTU/q4on3PCOGvdwM06jgSKIcnQIQZPQFzWlX+zoycrCsO33zH9ItVCyhf1Cd7hiEp1niEVzJHDOYjq/LnwF954W4atW73SX+lTqzdugq7wN0DLv9T+WDwWTorakxBX/V5fPLpXq4A2vap/toHWAP6dy6twyhChiOzQhcn92q6bkuZ5DD8JEuwPi6tiO1QvqHWFG1RsiMPymOLd/kMdh4CfVXYuDI3mOZa5ofbKd47OfWkSQbl+kmD6j95v5t8PsoOeI10Zw4Vto+za01fmmhIFnk+KTW2knVru3sCabMv2Vz/m0aIKScP1Y0EPszd1jK4SYQ4Lhs6gzLUFOhgs6Wfeng=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(261022105027099003)(261021121427099003)(261026140227099003)(261021123027099003)(261102123227099003)(10067099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VmcyY1ZJVkxOUVZVZm1CTVhiYStOQ1MrdXJub091WXc2UjB5SVRoeFJFa2J2?=
 =?utf-8?B?TlVJaVVpeC9BTHA4WnhXUUEyV0NTWWxIWlQvbHVkeWpIR1BPcFpPSWtPS0Ix?=
 =?utf-8?B?eFk5WkpBS205bUtoVEZqMmQrbHk0M01UZkZrVFIrY3ZjdExJWUNmcXZlQXp1?=
 =?utf-8?B?VGk2dm14MFZBeVZKZStNaENRaVVJNVdMTmZBT2NCa3VzUzNEVVd6aXppdlFw?=
 =?utf-8?B?K0E0SXBoWkNMM25tbUxzT1NaSDZaY3ZVVkQzb1RncURRaFZIWlVCM3JUMTFk?=
 =?utf-8?B?Ni9kTDFGUTNhRzREcEpNNnNMdVZYV3dVMGhhZEZHWnEydUh1Sk83SzM3SVl4?=
 =?utf-8?B?dldvT01acE5GZkJkV2tRSlhLUlBSb245YVBNU1FPVUt3UUZMdWErZ05tSXlT?=
 =?utf-8?B?YlFHUmIyc3NOaTRPTVdoTTdsMUVWWkpjTnRGNER2dUYrYlhqRVdoNFhNZWIz?=
 =?utf-8?B?Sys2SUNvNFlHTHlFZi9QZXcyYlRnRnVVVzl1MExqWkJKaUo0VWNwYjBLWWl2?=
 =?utf-8?B?M01CTWRUSkx2VkdIbnVYTUhyZWdEUHlRMmZXd0pEZkRDd1ZjUnhCd05QRHlL?=
 =?utf-8?B?bHdXVFFYcWM2RWZlbVdBQTBvaDhITXFENGsrRSt4QmRReHd1QkEzcEgvY2t6?=
 =?utf-8?B?aUNCOHluWFJTekVySGM2ZGJsdmtpczNWaFlvTUg4WTFrSVpDdHFWZm5HUmth?=
 =?utf-8?B?V04wT3p6bUdTam04N3UzT043bTdES0l0VWhMYWNJSWNudXZxZjBHcmJ3NFJ4?=
 =?utf-8?B?cWFaOFNqdURVUTlrSlBuNXB3bDcrRDlVblY4cWdEbzRPSm9wRkRYZHRDTjhs?=
 =?utf-8?B?SjgrU0tFbkU1UHdPS1hBRmVyZHJodm9JUjlwL1AvWEduNCtBUlBmV2k2SjFD?=
 =?utf-8?B?dlZsWjUxem8wQ2hBMkExSEE5dUo2cmx2dnJIQmxGdHVFK3QrZ1NaVHhieTk1?=
 =?utf-8?B?SlRMSHJmTkNsVnBkMTBIc1hzWXFQSFdwOHVBRDJOUGdIdUQ4dDJ5blphRDVK?=
 =?utf-8?B?czdvZlVwVGRvd2pMVGtBQ21FK2NpWlhwaXZlMmRSVGVyV1FGNU04MkZ2cjdT?=
 =?utf-8?B?ZDdFdTVsTUN1YmhqNEIzN1ZYQXRqUGdmMHB4clY2dWMxSzNrR2Z3WSsyM2l0?=
 =?utf-8?B?a3U3ZHFVQ25vcFRVQ21CSU1WZHlDUHFTZWRHRWRxNmdrVmFnaXVCeE1EdWYx?=
 =?utf-8?B?ZUVxcnNFNUY5NVZCT0YrUmQ3TW5LNjIybG84cGx2SEk4TmhvekE5Yk81QXhC?=
 =?utf-8?B?YXhjOGhOU1lXbklHeTZINnVXV3BmNkFmV2ZFNnBPek9DQzZ3dTBhdUhGOW9z?=
 =?utf-8?B?akZOOUNxWk9TdVFweWJIcVJEZVJFK1l5cGFoSSt6Q1RRMy9QaTlmY2xsZTJH?=
 =?utf-8?B?aTQ5KzdIc0huenorWlFHN3VrN2tpbGJyeHdMWG9WVHg4RU9JNkVSbDJwekFJ?=
 =?utf-8?B?bUE5S3grUEdDVi9BNUo0aUdBTCt5bWg1Y01qKzdST2lyQkFKcWpxSjdLVGpB?=
 =?utf-8?B?dHVQUGtBV1NlOUl5bVhVdkJOYkpxdS85eGFhQUVoYXU2dWtOOHBKSmJBVnhX?=
 =?utf-8?B?YWRTazNuWGN0Y1lYUk1iNzAyUTdnV1pmK1BqNFMwSTdKTFpGZjh4OVNEWStC?=
 =?utf-8?B?RUtuSU1mZmQ3S3BRbHd0SzJxMlloYW94YUdMd1lKUVlwYk5xZmIwMzVySWVi?=
 =?utf-8?B?emxLSkVqRGxLZXdSVGxXeU5rZnRXS2V1UWpCYmprcE1hNjJSTUwrdlVOck1O?=
 =?utf-8?B?dGhNZXRsWi9LSkdrVmV1dm8yZFRQdkVDQ1NGY3pYcDlZV0huaHhzcGZEWGNs?=
 =?utf-8?B?YlhneWlKdzZ5YVkyWnVoN0tTblFqSEVhQlZOb2FNbzVCM0U4MmVManNLR29s?=
 =?utf-8?B?NnV3b3pYbDY1NVZZTzVEeHIyRlZ4RGpYYnFrbkxBWjlHOHUwb2hPTVR0R0VR?=
 =?utf-8?B?RHdVREFXbjdjUVhhOGdTNi9aUVYxNmNXd0V0MlZOS21QVnBZMXZFOG1sVFZS?=
 =?utf-8?B?eG5rMUc3eEtWd25ucks2b1I1aEZMMk1qVjFZRXh4RHhOUks3REt3TWpHaElr?=
 =?utf-8?B?MzZCMlcva1R3VXNTREVQTWZOSFRCTWErMkM4STRzZ2YyWmFmdkcxQ0h2RGw5?=
 =?utf-8?B?d1p3Q25UNXFQb3Y2WGkweXIxeWEwOUE0cWdVSEg0cHorQ0FHK3BWK0ZWdGdo?=
 =?utf-8?B?ekpKRFYwbkZFcWt2dURrbFp3b3g0RXR5U3N0akJBdWk3SzJlUWxHRGZQd2Qw?=
 =?utf-8?B?WjVrVXlxY25taDBSUmlwZUtkVVJoM0s4dmFWR3hYa2lYclRtZldyRE5WcXg1?=
 =?utf-8?B?cE15eXFaOU1qSkpuaUlzL0lNaEFneFBmdkZzaGVhYTR6TmdBdzU3Ry9DWkpw?=
 =?utf-8?Q?cGjmzaJ/sK1TtY9Q=3D?=
X-Exchange-RoutingPolicyChecked: SOr0H5SLx5xJZ3IqjrAWz4uZVl4MdO9V/SpcJ7poKsXPXZPjIZ7vJ6dHOURU8nHwQP+Ws1w/dkQ2/z793j7zoR3YxB7FlRSmu65xz/ZXtx+l9ZjkJX9bFuEjdr634bsCRIyEYan2/VCQVHGUt9OSYLX5tBCoq8zyqzlK32rje9bJg3lhDLst+Ai11OxJIQgdwLpPM00T07+CoRSCs0m+zMwQ0UycqRi8Uk4DWvTU03zikR8Kw884NG3t6Gvx07qzASMY30mLXLPj5TOPpICnphPgKkBlAynt5VEc5PNCP358UEVkJJBQ8PvbW+DOwqRf2Z+fpUzQgoCcG+0yqxyTYw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 88998c08-a75c-48ce-a35f-08df55d9145c
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:44:54.8532 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BNg3ugjYQsuBTPDGWrgEWye7BUkPrzNdeOlgOjexIF6i8HIGA3OrCv60FCb+hAPV2DcdDWRk2i01dlWWMub0Zs4C1ggTvae34WVlJVQGWwE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8545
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-08 at 14:08:25 +0100, Sebastian Brzezinka wrote:
> struct xe_pmu_device ended with a plain 'struct xe_engine engine' member,
> but xe_populate_engines() allocates room for multiple engines beyond that
> member, which is undefined behaviour. Replace it with a C99 flexible array
> member (engine[]) and make engine_ptr() index it accordingly.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tools/gputop/xe_gputop.c | 2 +-
>  tools/gputop/xe_gputop.h | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/gputop/xe_gputop.c b/tools/gputop/xe_gputop.c
> index bb2caa6ea..0fdb7fe3f 100644
> --- a/tools/gputop/xe_gputop.c
> +++ b/tools/gputop/xe_gputop.c
> @@ -5,7 +5,7 @@
>  
>  #include "xe_gputop.h"
>  
> -#define engine_ptr(pmu_device, n) (&(pmu_device)->engine + (n))
> +#define engine_ptr(pmu_device, n) (&(pmu_device)->engine[(n)])
>  
>  static void __update_sample(struct xe_pmu_counter *counter, uint64_t val)
>  {
> diff --git a/tools/gputop/xe_gputop.h b/tools/gputop/xe_gputop.h
> index 1e3856071..c26db0e7e 100644
> --- a/tools/gputop/xe_gputop.h
> +++ b/tools/gputop/xe_gputop.h
> @@ -41,7 +41,7 @@ struct xe_pmu_device {
>  	unsigned int num_counters;
>  	int fd;
>  	char *device;
> -	struct xe_engine engine;
> +	struct xe_engine engine[];
>  };
>  
>  struct xe_gputop {
> -- 
> 2.56.1
> 

Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

-- 
Best Regards,
Krzysztof
