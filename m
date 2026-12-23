Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B190A606A31A
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 14:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BpiQDy6C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C61C10E118;
	Wed, 23 Dec 2026 14:50:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3593310E118
 for <igt-dev@lists.freedesktop.org>; Wed, 23 Dec 2026 14:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798037337; x=1829573337;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=rIcmFuaXEfwHrrSzncqd7D8uCN2zSyq2k0aMtmTnx6U=;
 b=BpiQDy6CKJfG7YK9ypIsCnXHTnwcfdy/c8rTiFgiIkaXTHADeXe8mQjg
 w/eDewEgnupHBeu/XNj1mHL3/vIHYvU6T4AE6XCsr3XJbCLRx9+wZmkcL
 ipnkWsGFl0QXn03/fh+f1LEXuogXEYEHbS6SvhdVkjqPnSZ5zWI/U///g
 R+aN4kcovwkNm2pjIFOjecp5YmdFxwJBTv+xfgcgHHYy4U/hzEm+OdpNa
 qTiUEKDvSG1fL5GKov82fH0LnalMVau4cGW6pT/RDC0y9PfV5jr580bCT
 wbLUntM5ciElADJ11JXlxxnOVwEjOv6VzJi5Q5vXDKxvLs9m/u8dUWSy7 Q==;
X-CSE-ConnectionGUID: oSlVi8uOSQOV5zIIBNvYRQ==
X-CSE-MsgGUID: otXSsxDzTw6QVC+uyy89kA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7049312"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7049312"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 06:48:56 -0800
X-CSE-ConnectionGUID: srCn0HJMQSqGiekcHhJPwA==
X-CSE-MsgGUID: Q4eJLfIDT2Gk/qCmK4hktQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16143381"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 06:48:56 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 06:48:54 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 06:48:54 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.15) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 06:48:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MvV7B92sC+YmMZGntqZAMQPAWgLEBR4tAxy6jUw8X4NmYnsQ9kKaMmPGffwXpyL8VecaB9QN5DF6WO9g8NcHvAAC/Cn6h+eAoaM8RxFltbePcYBmarOe15TCfC+0fHImTayv/UpJDuZl415myrNXOzgdLHuudsEipJkEFY9HtY1e8/uoGSvlwicffFBEzZNZThdNbb+oB1UbHBuNRpHFyWhpXMprnCBxg/qx84R6cEhs6Q1z3S2LuyzXJqF3EUt0ydd6tX/E2AaJGcEkFYlmEfAxeZrNaedYljbsha0Prk4uuI/7WoBaO4mmkLnSK3mAED2uTJHIWf3BvVZXIn6cvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rIcmFuaXEfwHrrSzncqd7D8uCN2zSyq2k0aMtmTnx6U=;
 b=wTL+Dtf+8KDY+GAZ1GI1QwRBSbZ0R4iTPcAUhb+IfTGSOqbldHdKuprksT/SY7dcjp+3lEa3tolNLRy8kqv4FL4DKwtfZ5R4VXmc6A6P56Y2U1OgLS8Qr2i3fF9Ln5g0LCxyeDBq7g15mjVVgQHKWtFS26Ea54KZRrYnuGnygIIGhb3dlw7Tc2M14ZPszL9STlKrTY8UfcMPqQMi7yGvTH00lydhIcVmu3LP+s5hr0KsvugkzAJNfrbBaCsKeN/jhEf+qki/K/jYYT5tbHbIiLCmKBJDD3OICVygmlUWsRwKCslnsvEoxJrtxfCdBBLWHtH6rQXIPwsVy8RG/RBpXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6) by SN7PR11MB8065.namprd11.prod.outlook.com
 (2603:10b6:806:2de::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 14:48:52 +0000
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263]) by LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 14:48:52 +0000
Message-ID: <4fb449e9-fd91-475c-9e67-b0036071955a@intel.com>
Date: Wed, 23 Dec 2026 20:18:43 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/4] tests/intel/xe_ras: add CPER tracefs event format
 validation
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
 <20261223092807.2672026-2-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261223092807.2672026-2-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0124.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a7::16) To LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB155101:EE_|SN7PR11MB8065:EE_
X-MS-Office365-Filtering-Correlation-Id: 07518436-727a-42f5-7824-08df6103dc72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261021121427099003|261022113327099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: hymkZta/bkCDukIy23lEVQNyUx7jRG6O9kgTFrJm47vzerVakdmxGOBfAxkvSDLnsfPbOPmqVfkxiV8+2aHs53EkX13t9OZyocBRz3TquBGKmCz8amQ8470pHJCGHKo/y9wZSdIG87+4w2z761f6R6UD7xTpmTZqnl9ZdFNS1X+6h6lVyEQtroBxqgLh/wYfFHnJ3yyYMvuUtIfj+U5BdJNwC5K4zLDccGEERd+LuSv1gH2Sn6m/U7jnayYHNPRQOK/tsi0MxzoIg3HJ57dcyWXKkpvbes6W+kjueGb5D1ZTyubXMYqPX8wPMlNSjA+4qvGer8mUKQ7c5cxn+Yi/XBRQ/GYvVZzOn24aVA0F5RMXgn2EtwxMMgY0eI+5fZhCaaGqwiioaaYSPild8OxhxgDLpF5IwKXpih5yawRCd2D2y13/B8EWXUDsb1huOsrHC/8xp/BU1+1vaX3TugEwIWrfqlU9/vX1tAHNAS78jauek3sA15rKIsB8Wgy2WdSHc9eZfrrXFTpBNP/hRpVIZ02BzeOccUlYK0NTTULfrjYMX03kapGDqQoXEf6DC9B0DXmphNuOb6VpwAXQTHXPij/y/Z9tq7JphfCJYvbYj/E0vGReh/ddNWYLSaYAtoCIgVmF6aP34ZPorYVjbWI/KSH2IJYb5o1hcLYB1/OJRIA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB155101.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022113327099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MWI2VXJiRmZ6TnFyY2ZsMk9LODdqd2c0UE9mNktMNWtUS0NsaittYi9ScU1v?=
 =?utf-8?B?RlEwbk92MWppZVhjMUxmSzFiTTZSKzZlUmtHT2dweGxQenhOQ3djYk1GTDlx?=
 =?utf-8?B?QWN3cEhMK2xGZjZYZm9GcDBoT3dqcndFV0U1MkRWUTZ2aU94UGlLOGlVQndx?=
 =?utf-8?B?dmN3NVdRNnkrYnh4SEdGTzRNSG5pYm1XZDhiYmQxaUxzVGtlNm9YTlF1VFpl?=
 =?utf-8?B?WkZRTWswM3Jaak9rYjNidGsyajBvVWlnMml4eW1FSThMSHlvN0lvNjRzYXVw?=
 =?utf-8?B?OTNXUWc4Ti9oRE9LTG5YNjY4Q1oxMlo4Y2tFTy94dXU4bzR6Z0EyWmQ2SWRK?=
 =?utf-8?B?K09TRkFwMjRwK29KQWhMMXBwVzNyZzZZaUdBMCtici9KY2xKUS8zMHNUbXBP?=
 =?utf-8?B?dzNGQ05PQUNicG15aHhwdG44Z1picVUrdlFzcFRSVWlSUFdJUmNwdlNxZ0Q5?=
 =?utf-8?B?Nk4wUmJTNDhzN05JRXJBcUg4Zkc1S2o5MkNzaVR0ajhNNEFNeXYxd0xLTHJM?=
 =?utf-8?B?VU5XMG54czRlSmhodDRqUkhCYUVxenBuTU5Qdnc3WG9mV1JkQTBUWDFwaWtQ?=
 =?utf-8?B?WUxYejFkR01vZ0J3Z0drd2VQQ2xwZXIrSm1GdHJTQVJrZytvV1Nyc3ZJUkNN?=
 =?utf-8?B?SlhOUisrYlFibEdVcWtRWXRTVWE1ZCtUUGhFZ0VNNGRIcUwvd0dBSGZmQm1o?=
 =?utf-8?B?S2pjTWYyMEZjWFBLRDRIUStyaFFzTlVDb2ZNMWJUVTdsOWpJbEwvYzRiS3c4?=
 =?utf-8?B?eDd3QnFNSHlNZzdHSm1YcGl3NkZyc25jbENIbmkvdEJFQjdzTnNzbGtKRzNJ?=
 =?utf-8?B?Rm1odUVEcE85UlU5RklPd2Q1a1N2UWc5SG1QZ0dNRFM2QnA3WE9yNDdBU1RV?=
 =?utf-8?B?VzVqdVpoeHM4K1d2TDVoMkVGS2NqZHdudXh2SDF4Y1JHRU9TOXlQYkRCWWsv?=
 =?utf-8?B?VUR6bXM2RXZpT2pxRWpQMWY0RS9MTzFCZkpRYkpsUnBxUm95U2ZwNnFwaTBn?=
 =?utf-8?B?cG9UYnlMRndNUnRZSllkQjk3WXMwMXNrenBNR0dCYnNFSVlDdEdnTWJjanE4?=
 =?utf-8?B?em82ZkV6UkRaeE5uQm9GR2kySGhkZ3J2dDErSWtZZWpWU1NzS1FJRmJrU0E5?=
 =?utf-8?B?RWVQL0FmNFRNaUpKcFRoVy81U21JRk8xbDkwMXltZFEzcWVNdzhvdTJ0ZFBj?=
 =?utf-8?B?NFJpaC96NXRvYVNVbi85bEhraElhZDg5U2VRd0Z4bkg2SzBxTU84QkcveWpO?=
 =?utf-8?B?UHVNOEF4R2R3am0wQWlzNGlqL2lQUDFoOVdXZFlQdzdGV1BOd1R5WmdJM1hv?=
 =?utf-8?B?K29FT0xDNEZPTmNUN1owdEpnLzBCWWE2QVZSSWtqVXJRcTNqVDdvTFV2ckJP?=
 =?utf-8?B?RjZGcXdFcFNoSFBiY3BseEczUmFTeFpXUC91NXk5enB5Wmg1dmxUNzNKTkRh?=
 =?utf-8?B?WUFJNTlnWE5nU1BKWXFvNGxqdWhSeFEvUlhFNk9RdHIyNFNDNENDcEpCNWh5?=
 =?utf-8?B?ZWJqT0pTNXhjVldGT3NYMVJOcXQ1MU40UG5GQTNmanU3MlE3MlIwTVI4Mkpm?=
 =?utf-8?B?UFVxak5VS2s5UEVVeTFzSzY3TWY5S0lWL3RvaU5UK0pRQzFLQVAwWTVOK21X?=
 =?utf-8?B?cEh6NTlxendPSWdNMlBISUtNcmhXaGpGTjBsN1NBR1ZqUFNsMVpLT25Rb09E?=
 =?utf-8?B?NGFiTjJyTlp2a3RZMW5xR0JORUpKUGhKNlp1aytqNCtUSEpKOTYvMEsyems3?=
 =?utf-8?B?YlFEMmpXRjNnN1l2b05RUmM2L1ZPVCtpc0tIak8zamRTb1BvSTFGRlNNVml3?=
 =?utf-8?B?Zlh2V2dUV2JDaVVSK3doODk4d3VobHh0K1VkWmlJbHdocWhmWWFDMmUzSHhu?=
 =?utf-8?B?VS96UmxTblErUU5Gd1lUcWRrWG9HdXBxVGVINkN5M0wvaUtFeVlRU2IrU0RB?=
 =?utf-8?B?Z2VNamIxdVF6Vk9QNG1RZFNlSDBGb1dzMTZ0dm9zTGpDTXIzSkt4aDJRNm9l?=
 =?utf-8?B?VkpNaElxSmxBZ0lEdEI0bVZBelFQZ0xUU1ZMbUdvSHBMSk50NXRmMVd1V1E4?=
 =?utf-8?B?Q01UeWwxMm43VmJyRHBaMlpOV2hsbWdEQ2NmTGMzdHR5VzdZWmZmdFhteSta?=
 =?utf-8?B?NUpzcWgxWDdFZDBOWDdIUHpLb3ZkcGluODI0QjQ2UkhJQldtWnhHbElkV0Va?=
 =?utf-8?B?SzViVkF6a1NHbkRtSDNSV3FmVUs3cmRmSWpZcHJRZmJOSUt1dzRvcG5LZ3Nm?=
 =?utf-8?B?QTYzY1ViQktYeG9oSzlXVGhCbmVBYlZTOGRIOFZDcmhwYnpKZEI4c2FLbTQ0?=
 =?utf-8?B?eE5jVG1HTndDUndZVVpyb0xzNGpVUU0yL1p5UVVEWDcwblkxMHVaUnpGbGhO?=
 =?utf-8?Q?W6wpZLPG+9bHABko=3D?=
X-Exchange-RoutingPolicyChecked: D1TeUX0btpBNPbjPwghoa8KDg4PUNkST642vOvNROfTvSsoRhf0bcceTPj6Nt25gjxGgj4d6RekKNqjiUdu9vxptFWKEGW+si/TcfDDPA96kaKez3k4abySlCgOWvykdjYiwFncfDsbM/JyNkK5TkOxIeQVg0Zh4efN3AI1PH+hEbKuF3PosOAWHRYSo/5x/Y0tGeoi3Y0slMDtboMZF9qjJbQDazw5KorAzq+2HHgeZdlBEguxOHaTEVcyU+0QmGu7lURat8nEKVZhRqpe5joKH3TbC2Y3qYQ5Gk9VQELye2drvab0ao5YHgjkzxsKLDmbFmHo4xQfb7+Mkfgr7SA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 07518436-727a-42f5-7824-08df6103dc72
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB155101.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 14:48:52.2088 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M9/OUctFAL1QGq7PuJqGOt+Nf+7NR6A/7sUwpVlcoc6bsigr5WcufJheaAR4UY06efKflOan6BhwpdY8DBkAAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8065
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
> Add Common Platform Error Record (CPER) tracefs paths and verify the
> existence of xe_error_cper event and cper_on_query sysfs entry, exposes
> the expected format fields, and supports enable/disable through tracefs
> and sysfs
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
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
>   tests/intel/xe_ras.c  | 265 ++++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 284 insertions(+)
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
> +#define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
> +
> +#endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
> index c98a10f00..9d634508d 100644
> --- a/tests/intel/xe_ras.c
> +++ b/tests/intel/xe_ras.c
> @@ -4,11 +4,19 @@
>    */
>   
>   #include <errno.h>
> +#include <fcntl.h>
> +#include <limits.h>
> +#include <stdio.h>
>   #include <string.h>
>   #include <unistd.h>
> +#include <sys/stat.h>
> +#include <sys/types.h>
Are these headers needed? Neither seems to be used.
>   
>   #include "igt.h"
>   #include "igt_sysfs.h"
> +#include "lib/igt_device.h"
> +
> +#include "xe_cper.h"
>   
>   /**
>    * TEST: Test Xe RAS (Reliability, Availability, Serviceability) functionality
> @@ -48,6 +56,9 @@ static struct {
>   	int orig_health;
>   } gpu_health_ctx = { .sys_fd = -1, .orig_health = -1 };
>   
> +static char cper_on_query_attr[PATH_MAX];
> +static char cper_enable_orig, cper_on_query_orig;
> +
>   static void restore_gpu_health(int sig)
>   {
>   	if (gpu_health_ctx.sys_fd < 0)
> @@ -131,6 +142,256 @@ static void test_gpu_health_state(const char *state)
>   	free(health);
>   }
>   
> +/**
> + * write_attr - write bool to a tracefs/sysfs attribute
> + * @path: attribute path
> + * @state: 1 - true, 0 - false
> + */
> +static void write_attr(const char *path, bool state)
> +{
> +	const char val = state ? '1' : '0';
> +	ssize_t ret;
> +	int fd;
> +
> +	fd = open(path, O_WRONLY);
> +	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", path, strerror(errno));
> +
> +	ret = write(fd, &val, 1);
> +	close(fd);
> +	igt_assert_f(ret == 1, "Failed to write '%c' to %s: %s\n", val, path,
> +		     ret < 0 ? strerror(errno) : "short write");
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
> +
> +/**
> + * require_cper_tracefs - skip the test if the xe_error_cper trace event is missing
> + */
> +static void require_cper_tracefs(void)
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
> +	if (!cper_on_query_orig && !cper_enable_orig)
> +		return;
> +
> +	igt_info("Restoring original CPER attribute values (sig=%d)\n", sig);
> +
> +	if (cper_on_query_orig) {
> +		write_attr(cper_on_query_attr, cper_on_query_orig == '1');
write_attr() asserts. Is asserting inside an exit handler safe? Could
the restore be best-effort, with a warning printed on failure?
> +		cper_on_query_orig = 0;
> +	}
> +	if (cper_enable_orig) {
> +		write_attr(XE_CPER_ENABLE, cper_enable_orig == '1');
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
> +	snprintf(cper_on_query_attr, sizeof(cper_on_query_attr), "%s", on_query_path);
> +	cper_on_query_orig = read_attr(cper_on_query_attr);
> +	cper_enable_orig = read_attr(XE_CPER_ENABLE);
> +	igt_install_exit_handler(restore_cper_attrs);
This installs a new handler on every call. Should be installed only once.
> +}
> +
> +/**
> + * SUBTEST: cper_validate_tracefs_event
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
> @@ -153,6 +414,10 @@ int igt_main()
>   		restore_gpu_health(0);
>   	}
>   
> +	igt_describe("Validate the xe_error_cper tracefs event format and its enable/disable toggles.");
> +	igt_subtest("cper_validate_tracefs_event")
Existing subtests use hyphens. Could the same style be used here ?

Regards,
Soham
> +		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, xe);
> +
>   	igt_fixture()
>   		drm_close_driver(xe);
>   }
