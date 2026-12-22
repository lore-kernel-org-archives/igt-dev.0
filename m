Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AABB60A2637
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 03:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z8SvuUt+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D301310E232;
	Tue, 22 Dec 2026 03:18:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED59810E232
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 03:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797909418; x=1829445418;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=ptWteWsmIypqfg357TDLpjWbQzEsFE+yBdKIsR4Q/U4=;
 b=Z8SvuUt+qoTtNHT2lAMVLjVOQT9wKILhVb54fc7TayYNPI8ST3gCIwsJ
 wq6DGPM/8E/311gbtVSKY3ip/XWYz1oSurUzGRlk4k6Jgh75REEu1B8h0
 MOYkzPUA5bYehIPh61y+MlukUqupff1dXDyOMPUJAZFh2gvniQVypah/h
 r5dw5ZKNAfRRgfvqko0h1SWHjdNX/A2e/PtFx0LX4YbiTVgBTKgKI1oM2
 OONMj2qPvRr45Di5//J9EUBFO/0BR4az6VTjL0pzS+KWqn0hWjDLpOuW8
 ELWy6sO2IEwveT+BXSPbkdSxX+t0iNDjqnurA+A0i57HUUKJe8qHkHUhN g==;
X-CSE-ConnectionGUID: JX6EBb4wRtqQybceyL1yDQ==
X-CSE-MsgGUID: YO6aGdA2Q6mO+ZFD72g0Ew==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6896324"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6896324"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 19:16:57 -0800
X-CSE-ConnectionGUID: i0HA69iaS5mb4m5K+Iv0AQ==
X-CSE-MsgGUID: wyV0Qa2wT8OSiJftHmk+Dw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18840500"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 19:16:57 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 19:16:57 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 19:16:57 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 19:16:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qMrl75x+e9rTxdX+4m7T10hh7JiHNG7/tMlJxj/BriA7JNghWas3CqVIJ7+CgDeo7ccZf1aVaPgtHuHJA6ldK2KJBItQNnJWKow+AY3AUxHomr0FU3kI+0aCVzCnWFoxwqz3YkM8xAEuCuzMcXiW0nT47ANoRTIYUgNjk8yN5auG5B1NbaP5jR3nsrAWK/TlLyRbwIs9xR1URryG8mJRVyum/kweHJNJD7Bb37bPShVEgS4dRbZMGc8Cm+TMlC9vP3ckUqvLKagTfj5rX3XwBDT1HhehyEqC+HSxHDxS10hE0D+AiT5wnReqKw1r43WOfMJ9e7jwbqNY8f5C5ujkXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ptWteWsmIypqfg357TDLpjWbQzEsFE+yBdKIsR4Q/U4=;
 b=KuuV09vWKxeTsH/yu2usmK3zt0udbW5LGUeuCChZGw8JrVBXSxXjncf6h1bCh61thYDwjSyxhcSNE3DlhjPJq5/m168drOPt7+Crzbg5965cVEcVRRPwM8wAwXmdfarysJlTVw115QHYHoYTAXKQuuXv3ecv56DvxztFe8R4bnh1Zk0trDyAqHQwlwDaRs6XmnU41qJENlcaBbOKPbuon6yNeuggJWOlvNYhBukQa+T6wAtkVFGsezZy8H4U1Pg3K7e9J/e2zUQPVT8CwjsKiOt1X2LOfEcNTb1rpChCpgq41iVGWfxoYZFREg9Fy6WGVT7haZ/yqrcbf3f4aXin3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH0PR11MB5690.namprd11.prod.outlook.com (2603:10b6:610:ed::9)
 by CO1PR11MB4946.namprd11.prod.outlook.com (2603:10b6:303:9e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 03:16:54 +0000
Received: from CH0PR11MB5690.namprd11.prod.outlook.com
 ([fe80::d0b2:7271:ad7e:cb1a]) by CH0PR11MB5690.namprd11.prod.outlook.com
 ([fe80::d0b2:7271:ad7e:cb1a%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 03:16:54 +0000
Message-ID: <4f332206-0aa1-4686-8d7f-e04101a28087@intel.com>
Date: Tue, 22 Dec 2026 08:46:48 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t] tests/intel/kms_joiner: Initialize pipe used in
 dynamic subtest name
To: Jeevan B <jeevan.b@intel.com>, <igt-dev@lists.freedesktop.org>
References: <20261218053133.1186794-1-jeevan.b@intel.com>
Content-Language: en-US
From: Karthik B S <karthik.b.s@intel.com>
In-Reply-To: <20261218053133.1186794-1-jeevan.b@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0185.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ac::13) To CH0PR11MB5690.namprd11.prod.outlook.com
 (2603:10b6:610:ed::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR11MB5690:EE_|CO1PR11MB4946:EE_
X-MS-Office365-Filtering-Correlation-Id: 1521dd41-5166-47a1-0fb1-08df5fda074c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|42112799006|376014|23010399003|366016|11063799006|56012099006|18002099003|22082099003|3023799007|10067099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: RGzGnS5xSjbPHVsdaM5Gb4a43ly58zFeWZIJQt9zvh/sSOmRJSG68we9kmGRVfJxIyeiQ92sDNy55+6LK74rsGOybbpouk/bqKA4AV+tu9ZLLUQwSf5IjFc0nG9XNlKKI3dMKME0l3mDgrMYpgpXxLFpxjGFogoFImNa7I0p49MZLxNaveMtoPuxKkx7whh6OOnTWWe7qxMUcMw8hPVRqHmYNzjY+zmqt5XzplU1aEf1XdAbEavYSihtTUi+bqPKpvcnskMKIuY6oZT/Z14IUuOv3xxpAlrwO1nzpfSW4WVGy2OBDwzeourgLmwSVu1qQ96lQysEq/TAbYER8TbSdiy7XTUi63VTLURsvtuvCRt204Cw5tXYvvCQUKV9QIY0ilRfBMxTchE+6khFdaZmLbhns+AIK3Lh68zF4xRDLoUZL7hBFPYL+n0CapHZegwi8kYoMq+/wtRhW59JxY28bOIybMwlib03m9ZFDITeyAcIc66qaeEaoRsjutlmZrTklc8d+arlVasR0bfFiLcmazGnPszM4bqiPg+q5IWbjdxqBD5FJ3TQHvbUIPCYd/r8kxIbfPU89vcrJrm+PF9Cazk7g/0k3eqjLa04bMP6pVJJUOKWZ+gFiDfeWrbSvfhBiz4kBnfqE/EFnuYJDav4XBZY2dkuEzTnXsUONVtPwLk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5690.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(42112799006)(376014)(23010399003)(366016)(11063799006)(56012099006)(18002099003)(22082099003)(3023799007)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aEo0dXpGZnhBUVJWQlhaMG9wdGx3UjdFVnVUc0xVU0piMmJ0d2tncXh6ZjRv?=
 =?utf-8?B?NTlWOGIybThzbGlXbnVINmJQZ3VnNENjeWFUMG9pWlJhZERidEkwaVZuYktF?=
 =?utf-8?B?c2hlVUxMT1FaMExaYS9YOGhUa0hvMUUzNVVrMGdmUGFwWFEybHlKWlVXUHBK?=
 =?utf-8?B?ZXhrdDdua3hlUDhwNlRLUUlQdUpUL0VVNXdqTkFYZHl1UHlkYkxQektGQU9p?=
 =?utf-8?B?dDA1dTlQTldYQXZkK1p3UXBqUkRTZ2pFbzhnWllVd1RGQ0NzQ2h3MnRPNTB0?=
 =?utf-8?B?RW1od2dYMXVFcTEvbFZQQlhNRjlGL0dhTUl2dHFNMWdpd0ExZGFWWGxFUlh2?=
 =?utf-8?B?UEQrUDBsMFFHZmNKOUtPc2VaNnRUemIvWm1yVjBYR0dGWGd5YkhyOUtCblk3?=
 =?utf-8?B?TjZyaUFycnlhczB0aGhKNEpBU0NBQTlYMUt5eXBTcWNWY2E5dXlyclV2eUdE?=
 =?utf-8?B?ZzI0R00wZ2taU0JtOVFSWVRqVHVnVCt4UFppclJnZDNQU3FTa05oYnlyRU5z?=
 =?utf-8?B?eXhsVVhTT2Q1aXFDSmdieUNucXJmZUw0WkZUc1FTUFJVczJHZE4rYURTcktJ?=
 =?utf-8?B?Y0lYWnpGN2cxRkVwRm8rUklxZzZXQy9wWVB4c0haSXV3OE9yR1prK010KzFU?=
 =?utf-8?B?TUwwcWZIQWNESTVrT1J5MU5vbEhTYnR2RDZJWmdqcHFnejBOc1lqR2REcjRs?=
 =?utf-8?B?MWlkYXA1VmM0UDZLQnRZM21Dbmg5Ym5YSlVjQS93WnVNV215Y3JHcml4dnl2?=
 =?utf-8?B?RHF5TGpaZGdsR3FZNmtQbXUvSjlocU55aGpGQUZjNElyU1Nub3d5NTIwWEVo?=
 =?utf-8?B?VS9STGtmdkwxKzlkNFBNSTRScXlMVEJFR0hpN25WK1RYSnYzVVZzeElEZWhK?=
 =?utf-8?B?aG1aTkxzNkEvWFBYM0ZrYlkyWnM1T25ZZmFBQ205YW1hck9oVGVYeVFXUWJP?=
 =?utf-8?B?QUlsSnBiTlNSUWhVdnpyZktOV0ptdU9NV1hlQjlRKy9JLzRSbG9FaVRGUnVj?=
 =?utf-8?B?MXAzYW9WZUZzUkxRWlBDUmNQeHZHUzYvV0szSWcrZ2dBRGtHemwwTWhmaW4z?=
 =?utf-8?B?bVNGRWRHSDNadmRheUV1Z1hyUmVzYzduMHh6c2NJdlE5RUtZQ2FjV3hjdld1?=
 =?utf-8?B?Q1pHUVhKSXVQNm53eHhJZW5ZR2dUWFJFa0h4NEZuVTdxL2RycWlRbCt0TjJs?=
 =?utf-8?B?RmVXT2tNWGk1Qk51b2IydTJkL2c1cWZlVStsVkhTUGVocW1hSEIrYU9meDV2?=
 =?utf-8?B?UGFMV2piYmVBRlpHd29CZFhJTTBZYTB3OGdPYzNydW1STUJpdkVJTzlBaGd4?=
 =?utf-8?B?NEFaUys4MmJQd3dFV1JjYWowMkRKZUZXTWh1cnJzQ3RMa3ZaenRHRVZmcm8y?=
 =?utf-8?B?b0tmVjQzUDFGd3FvTGlCT0dJUG1qeHBEZUtaN3RpTXJLaDZiaEJNb2RYM2ZD?=
 =?utf-8?B?S0Q1Nnh2WUpTeENBR3dEZW5ycFg5UkM1N1c3ZjArMVdMalMvLzEzOU9kMGNZ?=
 =?utf-8?B?TUJ2bVRnUktFQTNYL3V4S3BxZFl0RGoxd3BDNnVUanV3S3pFb0Jaak0rU3lN?=
 =?utf-8?B?eG1QdUFibGhRbE5lRXFnMGIyd1UwTVpITDFQTEhWdHRCWFVGMWZ2WGJVRmdB?=
 =?utf-8?B?RWxMQmFnZzFJWFlEK0lFUCtLMGMrYUFyeG1YVjFDSTVMVkdiakhwM2RKTlRm?=
 =?utf-8?B?djFpMWRkV294MWRiazk0YUR2NXNXSHoyQUhjU0VncW9SdDJSOS9vcFlXeSs4?=
 =?utf-8?B?YjJUZksvOVlQNDZFenU2d3cxSWxxY3BuMU5CK0tkMFpST2gxalNFbDk5clcz?=
 =?utf-8?B?RlIxRlpsMjhROHpPV3NMUHB4ajJJVDd4TDcycHZwRVNwWGJCdGF5cTZZVEQ3?=
 =?utf-8?B?OFhoNFR4SG5uaFZXV2VmaTdiMWQvV0J3VEhmRXJkbnlHcDY1alZEMXpFV3dV?=
 =?utf-8?B?YVZkTHdtS2dzcnZENGNub3daYlVKL0cxaFF1dit6M1BzbndBSzVYYm0wUEVl?=
 =?utf-8?B?QU84TW1BNFJKVURPbTdqZ0xIM0t5a2NIUlBiaGVHbEFkWjA5UWJFQ2dPUXZY?=
 =?utf-8?B?dDRQRXFYYUtwNzRiTmsrY3ZVbnViWlBKUHExNittVG80WHM2ZmFlZFRINzRy?=
 =?utf-8?B?SjJEcENtQXJsV0dMOXdiQTNXYkNvK21EeGNiam9ZT1VvSXFtNU9iZ2FZT1RY?=
 =?utf-8?B?eGVORU10a3UzdjYyRW9OQ0sremxFcVNDaDJacWRNQ1NTMTFjTGNWZGx3Y2ha?=
 =?utf-8?B?NXRET2pKUkxBem1FMTBWUytXeFFhZ1FxOXBlMlQxUWdlbzZxbUZINDdURTdl?=
 =?utf-8?B?NkQvWE5LMlhtMUNnclhHL1M0MUlYUmgzWG1EM1hKRWtmYXp3VzB6QT09?=
X-Exchange-RoutingPolicyChecked: N99kV54EnCSZrnm87Gi3nGCvRm6YCb4g2kLERJz46G3PHU2/7DvLeaJvMpl42L7cp3kTRbSX43exAKMJZhlv2adsvoSytwHCGTlbXxqlL7Hbd9mPR6OMczTZOOijjklQG6L9q9Wmo/vD0AUyq5Sxw6qrnffQ/2Vfuh4FAA39mzblXl4k1hnE9dN4HgDsPTLRMRq4NbI4waYmWyOLlUNDNo2FgFQrKpP3Yu4osn1eI0NbOAucVt+l+3/GcwSDxUdBjqcO5THUBKjnfZjt1sjIyNyJQw11FBb90skElcbC1G0o1DodZNEe8vQeTx7pO5p9PQGLoSPJAdMYvOt1TOkvXw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1521dd41-5166-47a1-0fb1-08df5fda074c
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5690.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 03:16:54.4013 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IjkkIzDTs2/NpFyWXE07Yts2kJ+c9sYubnC/4dXhztk4U5eAUs/6M7ru63H412OkI2+zwOzguqcoSzx/On5Dzw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4946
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 18-12-2026 11:01, Jeevan B wrote:
> switch_modeset_ultra_joiner_big_joiner() uses an uninitialized pipe in
> the dynamic subtest name, giving unstable subtest names. The test always
> uses pipe A (see set_joiner_mode()), so initialize it to PIPE_A.
>
> Fixes: 11b187785ad4 ("tests/intel/kms_joiner: switch modeset between uj and bj")
> Signed-off-by: Jeevan B <jeevan.b@intel.com>
Reviewed-by: Karthik B S <karthik.b.s@intel.com>
> ---
>   tests/intel/kms_joiner.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/tests/intel/kms_joiner.c b/tests/intel/kms_joiner.c
> index fce24f2bd..aa7e67202 100644
> --- a/tests/intel/kms_joiner.c
> +++ b/tests/intel/kms_joiner.c
> @@ -223,7 +223,7 @@ static void switch_modeset_ultra_joiner_big_joiner(data_t *data, igt_output_t *o
>   	drmModeModeInfo uj_mode;
>   	int status;
>   	bool ultrajoiner_found;
> -	enum hardware_pipe pipe;
> +	enum hardware_pipe pipe = PIPE_A;
>   	bool force_joiner_supported;
>   
>   	drmModeConnector *connector = output->config.connector;
