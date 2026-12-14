Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B16A606A32E
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 11:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PLll6xbg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2ED5710E756;
	Mon, 14 Dec 2026 11:51:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9352A10E582
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 11:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797249002; x=1828785002;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=a89h61zLHNZmm5vQbLY6dKlksAbgBUldRaoPecTwV7A=;
 b=PLll6xbgKlyyU17Q6JgiIwCRS4HRu7wA4AXCxOr1TDUIu/OUzAx6NZF9
 AIDmQNwRg3IYMychUE4MmwECMruAVELw+VRvej4FZYYudCINzSmPwy4pH
 GOBQryiHR8UyKJ+32exiaDx0+O7gz2fYiDgJ/vjEVYRIXdrEu1g12Y3Il
 5J3Z/N5ejyKvbs9NDyIxzkSjxjQ7a/tpY1g4qIewpM5RFqrXdxQZi8Mm7
 pENKwWftB3/HAQAPUCRmZSgSB8wCbaRGoFgN4WJY/DVdOq/VhYP7E17hK
 td2vD2agmg6fG+odxCUfjdtqMl1AvvWfFPv7MzFtNAjvRWkVdXj//ihXb w==;
X-CSE-ConnectionGUID: dBbYXJArTSqmP2gjJy4ZoQ==
X-CSE-MsgGUID: hCFHTSmTRbS1SXBA7dQFNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6239652"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6239652"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:50:02 -0800
X-CSE-ConnectionGUID: TsPJTQr/S96N95lbf+cTXQ==
X-CSE-MsgGUID: 89PE2aBOQ0+xdLjeVjbYOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16813125"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:50:00 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:50:00 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 03:50:00 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.23) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:50:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v+LLFKPl1s/9HCSvvelQ9CXBxD0rblazmY9vCyd1keaH0eps27c/TYuFpxgUxvypoITXtWQXNpLgYx3GC8L/eRjSycblvTMnSkPsHnDQtY7lfhfSHbqlltOQUEtlOn1CfBnh59WG7yBnFB6WVF1ABpSViLit2an8C+WG24eh/LURVh8tn19Ws5m2yJnrJROZTnW/4U9+3zXRjFM77A0sUMOWMyzUjNniTPaecqu8VSbPtWnuhVA5nuDuOtbemDTBTgncqmqR7LGABgnc8QVSuqY1owdUl1jQKegjAXiDI6yp4SkuEBNaPchWdfsFxNKB4gFa8PVzeMinVidN5cnBKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a89h61zLHNZmm5vQbLY6dKlksAbgBUldRaoPecTwV7A=;
 b=vGwKgeFk/Y3r2T6Qd5KIu+n1fBGzqZ+Dc20kD1sYvkRd2wFPzhBCfylPmel9RE3m1F+gR/Zj8Nfqv9H3GS5/tb44GMI3wKAfFvgOIO4Awf1uV+U8j9g9U4ZtzQmGGiRJhK/AlU47VPzbM1/3dUqDXdc7Pkx6HzHaohQfxgjeoC23mZujPLlCqfeF++xCggQmu+C88ps0uIj7P3AI1+QVCZ+ko72LFh+tf5aPnGU6lwXQyQh0nFZDYVXJsuyZwZU7O4zu68JPufiV3P6iYRipwUT1eh6Gw4nvsj26DWgfQJ1q3WPUlvVjI7116jC99+W+H6RcUvILx8cDDIJKmwzF0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7651.namprd11.prod.outlook.com (2603:10b6:8:149::8) by
 CO1PR11MB4820.namprd11.prod.outlook.com (2603:10b6:303:6f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 11:49:56 +0000
Received: from DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f]) by DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f%4]) with mapi id 15.21.0688.011; Mon, 14 Dec 2026
 11:49:55 +0000
Message-ID: <2142f534-e4ce-4b28-b154-37241182e5f3@intel.com>
Date: Mon, 14 Dec 2026 17:19:48 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] tests/intel/xe_ras: Introduce error threshold
To: Raag Jadav <raag.jadav@intel.com>, <igt-dev@lists.freedesktop.org>
CC: <riana.tauro@intel.com>, <mallesh.koujalagi@intel.com>,
 <soham.purkait@intel.com>
References: <20261207075524.2423739-1-raag.jadav@intel.com>
Content-Language: en-US
From: "Koppuravuri, Ravi Kishore" <ravi.kishore.koppuravuri@intel.com>
In-Reply-To: <20261207075524.2423739-1-raag.jadav@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN5PR01CA0025.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:25e::14) To DS0PR11MB7651.namprd11.prod.outlook.com
 (2603:10b6:8:149::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7651:EE_|CO1PR11MB4820:EE_
X-MS-Office365-Filtering-Correlation-Id: a692b142-2dbd-4964-e241-08df59d85f33
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261021123027099003|261022113327099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261022105027099003|261028144727099003|261102123227099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: +8XwQ1nyzNgpyYSGVSzfEocMD9V2bUsF0CLzujiCZEw1QS5efsahWN3/BRY35WMhVdlpA1tg3NtIet+/l7c8wjb6V4JdHEDVHY4IpyvOFVUenXh+tlCCts1H3CdahBxR9hTh5NQbaIgvHFN7zhK4x91WbirUXcFK7ywSt38lQwAiTvOZ/qpRRkcldpvHNqkFHCMeoY6mJ90fD6EMXkIVld3Ia1lWHNFJvt7rIUp8gG4BBWQ4zTBq2F3wUTYSm8BIIhG5vkYiDCnCJ0m97CzCWv2lc7hurnYIbTF4clFmbd3eZsCtQobU1D3VS69zmvqGU5o1kTBAZ1DqfnzCPbphZ9H6W5ErEni6RbQkEzMTHsF5qh2/s0LOEjmvMPb2rho8mtyEzn/d9x07KZvnGcgiobhxSaDoJXsUpMwCvKZoYdrb19Lvf3l7lKb0LFldiQxudrqCBf1bSDupvlgU2PJoE35YdOjF3TOUXVJwk/i0nkyJZZp+YIpj9LQmfHOsQcCWxb7HAyZs0sCXXp0o7kDd4sCT6F4ZnP6a/7eMrTtOWZjrirrxdXYK3Na5+ZcAN0ijfM4QCPJfgX7yYPZbK32YSMPEdF0FtN70jrt1KCrhtndYU913BE2b7j4D5SG1JStzBXr7BY7cpjx3ajxsAzPLvhSRPLt/5eGMqKhq7b8uQNU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7651.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261022113327099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eGVUSE9wSXdNRmxXbWNVTUN0elk0NFBuU0psM091UVU4a2ZxWjB5NW9FWGNr?=
 =?utf-8?B?eUhVQVZUUTRpSFpLVjhabTNrWmNGdUJldmNEK0JUeE81M1ZpOHhjbThMaTVH?=
 =?utf-8?B?cHAxYk5raW9scHpNZ1l1VklucXNIWXM1NURLdVhsZmdhbC8rN1hka2hBYWxV?=
 =?utf-8?B?MnBjSEN5azN0alF6QWs3dUFwdGxubVBlcWo3aFlhdisrSDlhd08zd3NiMS9j?=
 =?utf-8?B?cW9YblBhRkpVR013WjJvNTVzbk95cEhkUmF6UWJuYTFuUmRNb0J3VkFrQStl?=
 =?utf-8?B?bVZFMTRSRUVPa0tUY2xQRHQwcWwreWZiRU53VTQ3ZGI1V0ZJcm4xbVZmSEpW?=
 =?utf-8?B?U2d4MGRMS3lMUkNoU1JNYVVEdTJuakpMSVU2WUI0ekFQN1hyUmNIV2s1QkpB?=
 =?utf-8?B?eXhRVExIUGNtN0EzcWU0OXpGODFqVDR4Ri9IbHBkSFF1VlM5QlRnS2dQL2pv?=
 =?utf-8?B?bDdPUklBWjRrbXNPQmdrSnduZWxRODJzZVYzYm5ZcElXTmxUUmcyUGNDRUhw?=
 =?utf-8?B?RkpzdnhIaXdZN2JpblJXL1NJVHJwWFRKQWIvUEphaVpYVTBBb0NaYVk5Zm51?=
 =?utf-8?B?QitXMnJIMUZCVU96WmRUViswQUwrMXJpUlpaYzNMY3hlUmVwOCsyMDdOV09W?=
 =?utf-8?B?bzVCbnY0OG8rYlFhZUpWZmRFSFZZQ1RhcExlVkdqSnUvUUdTR2luMjJXaGFk?=
 =?utf-8?B?RHNDK2Z5amhOSWtHK01aekc2UGQreFY4dU8xVWQ0MEhmblNDY3RiNmcvKzBu?=
 =?utf-8?B?WDBvVjBnTjRXc1ltMFFEMGxkZkFvMmdyUmY2aERMd25OTWZMVGViOHBEcWwx?=
 =?utf-8?B?bjdsOVBabGliN0xZWFQyRzY5YmhDQjNSdk11RzhsQmdwcFBPcHA3TnpmWUxa?=
 =?utf-8?B?QlpvQWVCdGl0eWZ1RGFjWnBuM1R0Z0puNngvcEt0WlRtMnRpZlR6cnpmVkJp?=
 =?utf-8?B?UTlxcnRQbWx3Y3J3aEJzbXYrQmo3VGR4Z1NBVytOUFZnL2pSQWw3RXBwcmZh?=
 =?utf-8?B?NkVQTnY0cUhIeHRvbXRFaHBSZ09zVGdHUEJnQUgrQmhCSWM3cXVhZEM1dGNq?=
 =?utf-8?B?bDhwdEtsZUZhMVJKUHBpV1dyOGt3SEg0Q3EvZVBQRW8rdU1zRkdNYk16c1Jo?=
 =?utf-8?B?UFA1Y0dobnJLZ2NJNE5MWndVb2p5S1IwUG9pdkVFVXNxUndRb1VFNlNSa29G?=
 =?utf-8?B?NVVreU45VGFxZno3ajJmR0JKSWFKMmh4L1Fqdlp4NXh1TFJqWkZ2UUxPYlp2?=
 =?utf-8?B?NU02WGxKb1lvaGpyamF1bVRyZHZ2V0hyUEE0MWJoVXVDOFJmcnVZaGw3MXJR?=
 =?utf-8?B?QnloWkRsSm1heGhlTHluQ25ydjFidFFLR040eWNRWUZ5UUJ2Z0xFUTZ0TjVi?=
 =?utf-8?B?aWUrRVd3VnhwTTFod1JCaThNVDgvZVlhb1JGb0IzbXZySGlqbVh2SGpSaVdG?=
 =?utf-8?B?a1hISWVjRjBIME54cXFJazRweUxNYUM3MmErc2Q3ZUhkbkg0N05vczVVejdx?=
 =?utf-8?B?RXlhOU1OQnlWaGhOL1QvQWJYcXhKWWdVQjVtMmtuQVVURWV2MEs3WTdIQnVo?=
 =?utf-8?B?U2d5Z2lnZFdJVkhEMC8wV0ZYREV3WHU5Wm9UaDNsZlZYajBKdFNCSzFPQW1Z?=
 =?utf-8?B?THhiS3VNamkwaEVUMGxwMTB4YU0zOVlDUzViNVpsY0puL0l0czdzOWN6dEVZ?=
 =?utf-8?B?SEpodnpBc1VEYU5kK09VMCszN1pXSXlLekV6dS9VeDhTNkVXWXh0ZkROV3dn?=
 =?utf-8?B?emxidy9HVHg0bjZjTWl2S3JDemNDV2FtUndDb0ZBb1drUDhxN2h1akhoOXVZ?=
 =?utf-8?B?S2N3czhrbXlTdzJJY1lHdTIzcWVxQ1FyV080MGZ6K0k1QWREUjRtWWhPZ2dp?=
 =?utf-8?B?Y09DWTlLTXNUa1E0SEpKdlN6SHU3VkRhT2JmM1B0S21YQ0FtRjZTTHEraEZT?=
 =?utf-8?B?ck1RZmlBOVNVQ2JGN2NJNDludlkya3hWbzRjcnBtVFZkTkYyeUV3TXY2NVVT?=
 =?utf-8?B?cVVtSkFiQTJNY0Vka0dPNmZkQ1FCcDgremZnTG5zUkxpbkxSVUwwR0Yra0hF?=
 =?utf-8?B?THJaRU9XNmNmSlBaSk85Zjh4NEI3Q2tITTg2OWMzeXNOakpML3crZU94dmVZ?=
 =?utf-8?B?L0NBQ3BhQS9IZVFITlBuTzFUSEFwc0VEcGdxcjBISlpLSXJ4RU5Zbnp0WmJB?=
 =?utf-8?B?a0N0K3dDRkZHMnJ1YVZvc0hBOWwzbDFGMVhiajl1OWFLazdLZ1BPYmF4ekdr?=
 =?utf-8?B?MUpOaGcwTEh2cXFxeVd1UzNmL0JjQzBwbEVkVWVLemZUUVBsWThSNFdmZ0ln?=
 =?utf-8?B?dExPRTdJVEY0QzNpWjhINHFieHVKbWg3M2lqWmJQNVB4WTJmcEovbGYza0FP?=
 =?utf-8?Q?8wX01A/pDcCnRzzEXxSWGTQlh6lxpA/s1JK/H?=
X-Exchange-RoutingPolicyChecked: juNs3mdNYvXimyXbo4G2q0qlV7P4nCYjACmSInkRs9azVIxESEd/niYwdOKM8uPcHGxj3hGF9p47b3IN4QTR83R33lMezTHoQwTBQEG0F+Emo2JePe4Hek6CXxVM8aojs4hJhKNFzwfj+jyWuXuWxj1GulKUc+M+jpTKHzKDe+FuNGSwteAt7LJVgRliZJ2YWGvdAGaT3EeR5PKUwcfCdSqKDPxIhPdf/LWcSCtfB3OfPXhXOef4qQogXKdylBGTX7/z8/ecvOT3BghQitf0MG4xb0om6dOTUPoaeUFy9OmuCy7ucBG84G3hsBkASymq3ivKzZdbFm1YAQk5mA/RfQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a692b142-2dbd-4964-e241-08df59d85f33
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7651.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:49:55.6388 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qLQc0CDCipFtNNghj7khUSngnTRcPDTx5w9mExVkM7t63kewY97YzWV5r/PFAYQ6NZKh9K0rZ0/nydwEfhHYI/sDLor4VaTCiaiX/c0uvynQF+ObiYbNxLpFNR7XCQRt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4820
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Raag,

On 07-12-2026 13:25, Raag Jadav wrote:
> Test get/set error threshold of the netlink error counter.
>
> Signed-off-by: Raag Jadav <raag.jadav@intel.com>
> ---
> v2: Reuse igt_drm_ras_nl library (Ravi)
>      Replace dynamic error counter parsing with static (Ravi)
> ---
>   tests/intel/xe_ras.c | 102 +++++++++++++++++++++++++++++++++++--------
>   tests/meson.build    |   6 ++-
>   2 files changed, 89 insertions(+), 19 deletions(-)
>
> diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
> index c98a10f00..9aecb5fa3 100644
> --- a/tests/intel/xe_ras.c
> +++ b/tests/intel/xe_ras.c
> @@ -8,8 +8,12 @@
>   #include <unistd.h>
>   
>   #include "igt.h"
> +#include "igt_drm_ras_nl.h"
>   #include "igt_sysfs.h"
>   
> +#include "intel_chipset.h"
> +#include "xe/xe_query.h"
> +
>   /**
>    * TEST: Test Xe RAS (Reliability, Availability, Serviceability) functionality
>    * Category: Core
> @@ -28,6 +32,9 @@
>    *			   operational.
>    *		critical - The gpu is in a critical state and may not be
>    *			   operational.
> + *
> + * SUBTEST: error-threshold
> + * Description: Test get/set error threshold of the netlink error counter.
>    */
>   
>   IGT_TEST_DESCRIPTION("Tests for Xe RAS");
> @@ -46,22 +53,24 @@ static const char * const gpu_health_states[] = {
>   static struct {
>   	int sys_fd;
>   	int orig_health;
> -} gpu_health_ctx = { .sys_fd = -1, .orig_health = -1 };
> +	uint32_t orig_threshold;
> +	struct igt_drm_ras_nl_context nl;
> +} ras_ctx = { .sys_fd = -1, .orig_health = -1 };
>   
>   static void restore_gpu_health(int sig)
>   {
> -	if (gpu_health_ctx.sys_fd < 0)
> +	if (ras_ctx.sys_fd < 0)
>   		return;
>   
> -	if (gpu_health_ctx.orig_health >= 0) {
> -		igt_sysfs_set(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR,
> -			      gpu_health_states[gpu_health_ctx.orig_health]);
> +	if (ras_ctx.orig_health >= 0) {
> +		igt_sysfs_set(ras_ctx.sys_fd, GPU_HEALTH_ATTR,
> +			      gpu_health_states[ras_ctx.orig_health]);
>   		igt_info("Restored initial gpu_health to '%s'\n",
> -			 gpu_health_states[gpu_health_ctx.orig_health]);
> -		gpu_health_ctx.orig_health = -1;
> +			 gpu_health_states[ras_ctx.orig_health]);
> +		ras_ctx.orig_health = -1;
>   	}
> -	close(gpu_health_ctx.sys_fd);
> -	gpu_health_ctx.sys_fd = -1;
> +	close(ras_ctx.sys_fd);
> +	ras_ctx.sys_fd = -1;
>   }
>   
>   static bool valid_gpu_health(const char *s)
> @@ -83,19 +92,19 @@ static void setup_gpu_health(int xe)
>   	char *health;
>   	int i;
>   
> -	gpu_health_ctx.sys_fd = igt_sysfs_open(xe);
> -	igt_assert(gpu_health_ctx.sys_fd >= 0);
> +	ras_ctx.sys_fd = igt_sysfs_open(xe);
> +	igt_assert(ras_ctx.sys_fd >= 0);
>   
> -	igt_skip_on_f(!igt_sysfs_has_attr(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR),
> +	igt_skip_on_f(!igt_sysfs_has_attr(ras_ctx.sys_fd, GPU_HEALTH_ATTR),
>   		      "gpu_health sysfs attribute not exposed by driver\n");
>   
> -	health = igt_sysfs_get(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR);
> +	health = igt_sysfs_get(ras_ctx.sys_fd, GPU_HEALTH_ATTR);
>   	igt_assert_f(valid_gpu_health(health),
>   		     "Unexpected initial gpu_health value: '%s'\n", health);
>   
>   	for (i = 0; i < GPU_HEALTH_VALID_STATE_COUNT; i++)
>   		if (!strcmp(health, gpu_health_states[i]))
> -			gpu_health_ctx.orig_health = i;
> +			ras_ctx.orig_health = i;
>   
>   	igt_info("Initial gpu_health: %s\n", health);
>   	free(health);
> @@ -107,7 +116,7 @@ static void test_gpu_health_state(const char *state)
>   	int ret;
>   
>   	if (!valid_gpu_health(state)) {
> -		ret = igt_sysfs_write(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR,
> +		ret = igt_sysfs_write(ras_ctx.sys_fd, GPU_HEALTH_ATTR,
>   				      state, strlen(state));
>   		igt_assert_f(ret == -EINVAL,
>   			     "Writing invalid value to %s returned %d, expected -EINVAL\n",
> @@ -117,11 +126,11 @@ static void test_gpu_health_state(const char *state)
>   
>   	igt_info("Setting gpu_health to '%s'\n", state);
>   
> -	igt_assert_f(igt_sysfs_set(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR, state),
> +	igt_assert_f(igt_sysfs_set(ras_ctx.sys_fd, GPU_HEALTH_ATTR, state),
>   		     "Failed to write '%s' to %s\n",
>   		     state, GPU_HEALTH_ATTR);
>   
> -	health = igt_sysfs_get(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR);
> +	health = igt_sysfs_get(ras_ctx.sys_fd, GPU_HEALTH_ATTR);
>   	igt_assert(health);
>   	igt_assert_f(!strcmp(health, state),
>   		     "gpu_health readback mismatch: wrote '%s', read '%s'\n",
> @@ -131,13 +140,67 @@ static void test_gpu_health_state(const char *state)
>   	free(health);
>   }
>   
> +static void restore_error_threshold(int sig)
> +{
> +	struct igt_drm_ras_nl_context *nl = &ras_ctx.nl;
> +	int ret;
> +
> +	if (!nl->sock)
> +		return;
> +
> +	nl->error_threshold = ras_ctx.orig_threshold;
> +
> +	ret = igt_drm_ras_nl_get_error_threshold(nl);
> +	if (ret)
> +		igt_warn("Failed to set original threshold (ret=%d)\n", ret);
> +
> +	igt_drm_ras_nl_cleanup(nl);
> +}
> +
> +static void test_error_threshold(void)
> +{
> +	struct igt_drm_ras_nl_context *nl = &ras_ctx.nl;
> +	uint32_t new_threshold;
> +	int ret;
> +
> +	ret = igt_drm_ras_nl_init(nl);
> +	igt_assert_f(!ret, "Failed to initialize netlink socket (ret=%d)\n", ret);
> +
> +	/*
> +	 * TODO: Fetching node_id and error_id dynamically is pending to implement.
> +	 * For now, using node_id=0 (correctable_errors) and error_id=1 (core_compute)
> +	 */
> +#define NODE_ID_CORRECTABLE_ERROR 0
> +
> +	nl->node_id = NODE_ID_CORRECTABLE_ERROR;
> +	nl->error_id = DRM_XE_RAS_ERR_COMP_CORE_COMPUTE;
> +
> +	ret = igt_drm_ras_nl_get_error_threshold(nl);
> +	igt_assert_f(!ret, "Failed to get original threshold (ret=%d)\n", ret);
> +

if in case, igt_drm_ras_nl_get_error_threshold() fails, the exit handler 
function restore_error_threshold() assigns ras_ctx.orig_threshold to the 
error_threshold; which is not a valid value.

Incorporate a guard / flag to check if the threshold value is modified 
in the exit function before assigning ras_ctx.orig_threshold to 
nl->error_threshold and restore it only if it was modified previously.

> +	ras_ctx.orig_threshold = nl->error_threshold;
> +	new_threshold = (ras_ctx.orig_threshold % 16) + 1;
> +	nl->error_threshold = new_threshold;
> +
> +	ret = igt_drm_ras_nl_set_error_threshold(nl);
> +	igt_assert_f(!ret, "Failed to set new threshold (ret=%d)\n", ret);
> +
> +	ret = igt_drm_ras_nl_get_error_threshold(nl);
> +	igt_assert_f(!ret, "Failed to get new threshold (ret=%d)\n", ret);
> +
> +	igt_assert(nl->error_threshold == new_threshold);
Can this be replaced with igt_require_f() and include a message while 
exiting here?
> +}
> +
>   int igt_main()
>   {
> +	uint16_t dev_id;
>   	int xe;
>   	int state;
>   
>   	igt_fixture() {
>   		xe = drm_open_driver(DRIVER_XE);
> +		dev_id = xe_dev_id(xe);
> +		igt_require(IS_CRESCENTISLAND(dev_id));
Can this be replaced with igt_require_f() and include a message while 
exiting here?
>   	}
>   
>   	igt_subtest_with_dynamic("gpu-health") {
> @@ -153,6 +216,11 @@ int igt_main()
>   		restore_gpu_health(0);
>   	}
>   
> +	igt_subtest_with_dynamic("error-threshold") {
> +		igt_install_exit_handler(restore_error_threshold);
> +		test_error_threshold();
> +	}
> +
>   	igt_fixture()
>   		drm_close_driver(xe);
>   }
> diff --git a/tests/meson.build b/tests/meson.build
> index f543e955e..592ac65ed 100644
> --- a/tests/meson.build
> +++ b/tests/meson.build
> @@ -338,7 +338,6 @@ intel_xe_progs = [
>   	'xe_prime_self_import',
>   	'xe_pxp',
>   	'xe_query',
> -	'xe_ras',
>   	'xe_render_copy',
>   	'xe_vm',
>   	'xe_userptr_pressure',
> @@ -363,7 +362,10 @@ intel_xe_progs = [
>   ]
>   
>   if have_libnl
> -        intel_xe_progs += 'xe_err_injection'
> +	intel_xe_progs += [
> +		'xe_err_injection',
> +		'xe_ras',

libnl is not required for other functions present in this file such as 
gpu health. Keeping xe_ras under "have_libnl" would block gpu health 
commands as well in the absence of libnl library

Thanks,

Ravi Kishore K.

> +	]
>   endif
>   
>   chamelium_progs = [
