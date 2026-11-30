Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C37A606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BHJUYG1G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F26DC10E193;
	Mon, 30 Nov 2026 08:18:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D3DA10E193
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 08:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796026625; x=1827562625;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Suw/4yAyZzLMA1WqjA/aCaYZgCPLj9UFYaduhh+0jFE=;
 b=BHJUYG1G+AQtsEExIsQ2eJoGqXpzbnSDly6Uwl9vtVI/Mtj1Meify5kw
 Ypma8r/hUkLEnHDJIxln2mJlKx3B+gwLUgU0ZWzJVlk96QBNgb+N5eSRw
 rUaSpYRBATWij97syRQ79N67x+/21g1YX2RBXdQVwSFZcLgtdhS4U/UKl
 1bQ64xkFLAJJgz7Qvaafw0KRnWM3aOrTi49pEAm01FLIR4Suh2o3eBGk3
 e3bwSwVTH/fVaVu2tfYzXVk+fIK0Tq6BYoFQ8FUxESK/GVVFmOLyUiAg+
 iPCQYWmUNYNklzg8YB34o4BQfIZgtfjavhBH8Mr64wS71PRs9KL/LSYZY w==;
X-CSE-ConnectionGUID: KsIp9HtQT2SoXi7rsoUHoQ==
X-CSE-MsgGUID: VyBf5caFTjOk7ejTB4FsfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4758417"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4758417"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 00:17:04 -0800
X-CSE-ConnectionGUID: wXizKtyFQ/WjUsn3vCgPoQ==
X-CSE-MsgGUID: wrUOh35DQ0mLrdcTziWxOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="14624388"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 00:17:04 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 00:17:03 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 00:17:03 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.17) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 00:17:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sDkf8MYo80EjKzvPpBx7sjj18APxrur9wtZxR0BSW88b6UaB1Hq051dUbur3xrFLzpkBhSJvbYq4r97zz3wo0SiFNIqfhFFL9OOHcSEQQCM7xdfnCtIXXlvrnvdn2jfJNLRpK05qtgbFTMxapUAhi8vXAuP/83iM+GO99Q/nk1e3CC3ymidiQoxynIiQDmKa9uQ0Ni8RCYav93w0tE/YFhj671b90SArcd9hSRxfjyb+YUeVBRwv5P0GkWC0YXTnKpqG/FSvhKOIgAVQdW/EoslRL811fr7xddkRrJvgmvhb4BZHTr2385FuX/cdZjVBiZbM3Yh23mV5VJIsVP3jEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Suw/4yAyZzLMA1WqjA/aCaYZgCPLj9UFYaduhh+0jFE=;
 b=YC01l8uN2hLng6EnhLl6I+YayD9A1KEKOfqz/c5Wdzgzd8h55qssxP2sAv7BkH8+FjvzY4wJruyzg2CxZ09p4Ytwll+gMYh/RmOxeC+UOCDd4bWK/oAW+e6YTO27LhuJDbMXFeENI9PKrdwmCr1WesvR3MInw2zqyto/N8hGJUvJDUsAnQAE0PQvzh+wIEMUbbHmrR3JoyHGiC3mODatP1wqdS3qgvJvWqvBy6IHqjoEIBEQExIJ3Y7Q7J+ALncZWHS90PPHHXofkmwbT5voZ0/0hYfLRQDIti6ZkB+xi9vrcAP3rMOzPMxnEV4GY5vN3L+z5Zys3Sz7VrEOQ4Sz8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH0PR11MB5690.namprd11.prod.outlook.com (2603:10b6:610:ed::9)
 by MW3PR11MB4666.namprd11.prod.outlook.com (2603:10b6:303:56::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 08:16:55 +0000
Received: from CH0PR11MB5690.namprd11.prod.outlook.com
 ([fe80::d0b2:7271:ad7e:cb1a]) by CH0PR11MB5690.namprd11.prod.outlook.com
 ([fe80::d0b2:7271:ad7e:cb1a%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:16:55 +0000
Message-ID: <4fcef696-55a4-456d-923b-1f140810b96a@intel.com>
Date: Mon, 30 Nov 2026 13:46:49 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t] intel-ci: Block unsupported tiled plane scaling
 tests on NVL
To: Swati Sharma <swati2.sharma@intel.com>, <igt-dev@lists.freedesktop.org>
References: <20261130053013.2568740-1-swati2.sharma@intel.com>
Content-Language: en-US
From: Karthik B S <karthik.b.s@intel.com>
In-Reply-To: <20261130053013.2568740-1-swati2.sharma@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0244.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:223::15) To CH0PR11MB5690.namprd11.prod.outlook.com
 (2603:10b6:610:ed::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR11MB5690:EE_|MW3PR11MB4666:EE_
X-MS-Office365-Filtering-Correlation-Id: 07f25e0a-2e29-47d7-8a94-08df4eba4b9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|42112799006|10067099003|56012099006|261026121527099003|261022075727099003|261021121427099003|261102123227099003|261009220027099003|261009221727099003|261009223327099003|261009221227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: El2Lq0EWaVq8ig12Z/flluYIaBLYk+GY2gTvhRDi6Wf0x5GAyxTyDaZM0ZG7t0ziqv1DUgFn8HA8hUHheTq4IJVXlCAyDvNk7xhjEVabKR9xVqRyCQgcvxIyMK/cuRfQHRuZJ//8+2SfpHQ3eZqQyy0bAKeFL+IGkH6tghu5jgeYtVhzvNyIE8uiOo+EttbOmSekfH0St8k7t5Vut5HSMVC/godVQlm5ZRdC2kE+3OV0DLZ8PBE3rAdxwchya/yl5qQqzxUS33tUSQ8IQU0wKUIxJv0mH0gMEMYC5k+DBj0lX729ePnDjuPO5UPObNna8UbLxxWQw7koe3n0WPu1FiAXlU1nkabrHn1f13El/2AiTJY5tKdTSewlCf18cu1N8cbAeZvQcpF7UahfKMo/ifiFd3gOjh3XA4AtyxLEWWJm9ckYttYATdnQN7qkqt0ABw0WU+t22JUx2H2U2VSDEh5TAWFxoW5WaGLfx5Su90l9mnOQHQl8eAzZfG0WKzxY7gCwaSINXZPlWnp3arysGMHbMfLmMl27OrI5nvvBfRtEn4Zy38RqKSstrFhbX6NEjRhCvtvEsvJHYkYkQ6OKhBkXiaytxxvC/IRIMAvz4rZmtxxnp7nPL6UA5b+LXM4tqNJVaFM40SmWWy+Hw1LttPLjMKlqpZ0N07ZTB1buVrs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5690.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(42112799006)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009220027099003)(261009221727099003)(261009223327099003)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y1ZTL0tXb2tVemJkZE54d0FjN1I3VVQ3bElIc0NLQU5uSk5pUVdsalZOaTVm?=
 =?utf-8?B?UW9zYzhYRm5uZWVpSjhjTU9FTmw4RGxmZU5ObmtUT1lnZkRObGtzZTJodFUz?=
 =?utf-8?B?SnhJY3F6SnYxVDN4cGpMYzZMWUdxOThKZXRTMEJpSDVVMVlrdUQxNHhIYTB5?=
 =?utf-8?B?MWZnYmRjQnN4d0RleGlpdG5RZWFxa1M3Uml2Q0U5WEJFT0hkdCt3TmQ2QTBF?=
 =?utf-8?B?MnFodkhpNGlIemRscmloN2xYVVBaZXFFb05INzhxajE0UjJGQ2FlL0V0ZHhm?=
 =?utf-8?B?cUZjcWc1SlB6V1B2YWJWUUVBMjFqWWc1SnB4UkxMWldndkpMWnlNRFpadllv?=
 =?utf-8?B?UzNmSUlZMSs2SUZ6eVhUWjFFbElzUmdLTDJuRDFGM2YrQTRSNDNkTC9FVmhp?=
 =?utf-8?B?bVE1WkJNWFlBY1RLK0F2RmNaandMTXpBVlVKR1ozV1NndnE5ZE1xaXczL0Vy?=
 =?utf-8?B?ZWlYbStET1dxU2E0Qlo3MmkveXhiY3lOTFVKSVp5aDcwejczajRlNWxLQXRl?=
 =?utf-8?B?djBoajd1eWxhVlk0aGdYK1BlZXFpcmpJbVdrdkxlVnVuMlhFZ3NCN2xQMlRi?=
 =?utf-8?B?Y3kvTFUyWW55dEZLVS90VEptWWNKVHAzcHAyNEI3UUV0NzFiQTdOSG5jdlhO?=
 =?utf-8?B?QjQ3bWtHZnZEMGxWSkExejVrU1orNmhZSUVVazFLUlJmMGNCL1hjeFI5Zm9p?=
 =?utf-8?B?NXhQRmZadFp6ZlZNcndSVVlhT3BjYVlhZ3R6bGcwK2xGS2RsbmFvSlYxNWZD?=
 =?utf-8?B?U1R1cEhxcU8wdHF6dnFpWE5Hb2xQdWF0enhaTHBRY2ZISytkNjVpcUZmNHhI?=
 =?utf-8?B?SkhOcTlNN3J6RGoyeEJYdHlmQ0JNNjZTTWQ3OEJ0bGkxRVJid2VxOGE2QU9u?=
 =?utf-8?B?bWpJZWtIMDhudlVQZVBEalBERHNrSFRWS3NiRFcvRVBCYUQwQkliRXZ1UDU3?=
 =?utf-8?B?NzIzUUNSc0psMW1QRVpVZUdIcnZmNnRrbld3WklSc1djbHJvNzZIRGRDbEpH?=
 =?utf-8?B?UE9IaDc2RmlOanpkVk9Hc1hvMHVZT2ZjM2hnMC9hYTQ4dk13NkZKZkVoL3Mr?=
 =?utf-8?B?UktheGRRSmliYjlhTWgwS0ZLTnF5RkNRcVptL21zRDlpeW5JdFBuRWVhZ2xK?=
 =?utf-8?B?NUhpSnlOQUtYV1QzVDFCQkFldmJDbFZrdDFoaURIelRwRFVyOW9uMVNOSHRK?=
 =?utf-8?B?UXhKdUNGdUQvbnhvRTlrZHdpVWlhV3FPRWozbjJQUnFkY1labDFzUXdKdUUx?=
 =?utf-8?B?OStCWk05SWpKOFRCWXRjbkR5alhIdTZMT252TmtHb3BMdnAxVkNuc3FZditk?=
 =?utf-8?B?TjRxTjlKVVE0VVF5L1BiaUdVdS9veGg4OS9jT2Zock0zM2ZUekx6ZEE0OUpp?=
 =?utf-8?B?b2thb2NpK3krbXd3Z1JKL29xM2xJelEweGkzNEpXd3NLdndFUzNlSnFGYkRk?=
 =?utf-8?B?MWFPV2pCd0V5czZJalMrb3FzY1c2alZ3Yk11V0cydVpKOXBtdzVWUStOLzBK?=
 =?utf-8?B?UFVoNTVBVnBtdzd4UmI4MERjUjRCdjFkUE12WlArLzhIRFdjQmRoRVFIMjJv?=
 =?utf-8?B?NFptVzRBcE8xSmhvOWwxSHpTTkZ5eUJOZS9hT1ZOZ2ZFeFpNM0c5V0tENUls?=
 =?utf-8?B?NjF1Z2tYRkRtcDlNTU5tZ2I4NjlxNDJqTHJEblR5RGptaU9vNkcrSW1UZEtu?=
 =?utf-8?B?RURHQ2xkY1E4MERyOFcwaURFb1JuSjBXbSt5YVZ1S1ZjUyt6SGczNTlyV2xs?=
 =?utf-8?B?NTg3K05qK2w4aXVuMmx4TkZVSE9oMW9QSGY1aFFSVXBlVk42eFJCWXp2ZUdo?=
 =?utf-8?B?WWJtRzc1TWNaNnM4MVZEV216c0JYOVZDNzRETVhJSlVKU3Y3OGxpUjdkR3Ax?=
 =?utf-8?B?ZEgvbVlzVmNvdE5NeDV6Yng2MFFmeUpLRnVoVVJoSk16Y1VoNlNBd0xSTXI2?=
 =?utf-8?B?NUdJZFJOM3QvSTJ3OFRMVEkvZ0JUQ2lnZE1rZ3BsZ3hqZjVOQXZCakRpamVy?=
 =?utf-8?B?Y2luOUR5YjV1L0VhK1RtZ0dBRENzWUFpZjN2UjE3SE54ZUJ1NHl1OXJPdlVY?=
 =?utf-8?B?bk5reE4yYUF4U3EwNW0zUmZaR0FqdEtJeVc1bmpGNnZiYjllTmJwRFVOYk0v?=
 =?utf-8?B?YVhzY2lZOTNGYjhYTWJRVXFYT2NLMllBUlJWNUtrK2tRRFNnaHVYNThHRFNH?=
 =?utf-8?B?ajkyc1B0bENPZkVqdGtSUHV4MzZuTHV2UFNmdGxXT25mY3NGa2R5TmE1UFJS?=
 =?utf-8?B?QTd5SktJYis1aE5TQWtqckRzTG1ua2hNZ0V3cEcvV0ZENDBwbzhITUhJSkkx?=
 =?utf-8?B?elh3T2xWOVlYOHp2aklxekMweUU4emNYbFNDZmFWb0JIWVk3K2FnUT09?=
X-Exchange-RoutingPolicyChecked: A3SM7oZqLPaYhkk7MAhf6hGuNf0hOFGcuC3rQ096qi2ohOmKdIqIOje8xOqARiBa38AGeI6FYtgxOqHGuIxYBu/3wM+eel8rNHfSHY8gy0oHVbPVlQC3Lh7hYlQHOSoa7jj7jegTLj4m3hQwh4y2Ephclikhrm7KBtBkKCg49LJctL5tqcVjg7g2eTEQvyovMBEXQ9bcTW68LI9tcZzwt8TWk7BrBb4zWOAfzOiABGczxJJxNEg4R4rpKUXplwG512GUNdCm9XFFaO5VgLdYkrARuXamEfYsWCnxjs2kU/x6CvXF285dv0a1wS9FGM6SLZoPl7t4Q7wlrgSeC503AA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 07f25e0a-2e29-47d7-8a94-08df4eba4b9d
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5690.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:16:55.0450 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PufCxTrWJG7VP0Mg0k02DkSDnVknH/Jmj9Ku1TlOh6jIyzrl9NVTuzfcn+Gd5098hNQksTkp2Vs46RKFR7+R2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4666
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Swati,

On 30-11-2026 11:00, Swati Sharma wrote:
> Block plane scaling CRC tests using X, Y and Yf tiling, which
> are not supported on NVL.
>
> Signed-off-by: Swati Sharma <swati2.sharma@intel.com>
> ---
>   tests/intel-ci/xe.nvl.display.blocklist.txt | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/tests/intel-ci/xe.nvl.display.blocklist.txt b/tests/intel-ci/xe.nvl.display.blocklist.txt
> index 05c9f7f5c..571e2c759 100644
> --- a/tests/intel-ci/xe.nvl.display.blocklist.txt
> +++ b/tests/intel-ci/xe.nvl.display.blocklist.txt
> @@ -11,6 +11,7 @@ igt@kms_flip_scaled_crc@.*(yf|y)tile.*
>   igt@kms_addfb_basic@addfb25-y-tiled-small-legacy
>   igt@kms_pipe_stress@stress-xrgb8888-(y|yf)tiled
>   igt@kms_plane@pixel-format-(y|yf)-tiled.*
> +igt@kms_plane_scaling@plane-(downscale|upscale)-max-crc(-rotation-(180|270|90))?-(y|yf)-tiled$

Nit: Maybe we could just add like below to simplify, as rotation doesn't 
really matter here as we're having a blanket block for tiling?

igt@kms_plane_scaling@plane-.*-max-crc.*-(y|yf)-tiled$
igt@kms_plane_scaling@plane-.*-max-crc.*-x-tiled$

Could be updated while merging.

Reviewed-by: Karthik B S <karthik.b.s@intel.com>

>   ##############################################################################
>   # Valid skip: Test skip due to hybrid config requirement
>   ##############################################################################
> @@ -113,6 +114,7 @@ igt@kms_rotation_crc@primary-4-tiled-reflect-x.*
>   igt@kms_(plane_lowres|plane_multiple|rotation_crc|big_fb|flip_scaled_crc)@.*(x-tile|xtile|tiling-x).*
>   igt@kms_pipe_stress@stress-xrgb8888-xtiled
>   igt@kms_plane@pixel-format-x-tiled.*
> +igt@kms_plane_scaling@plane-(downscale|upscale)-max-crc(-rotation-180)?-x-tiled$
>   ##############################################################################
>   # Valid skip: DRRS not supported on LNL+
>   ##############################################################################
