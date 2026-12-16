Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422BB606A321
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 09:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m+7X+DdI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED0B310E124;
	Wed, 16 Dec 2026 09:49:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C686B10E124
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 09:48:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797414503; x=1828950503;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Jjv4vBVtrRF6aRdwQoqJ9KAfHoqPwK6ILUT7FSX4pck=;
 b=m+7X+DdIookgmcJsZgFJC0Rw9xltVNy4I1jYitn6Hay/MCeQYj+f+ate
 X8nSFekl/ZgEN4KWpYep2l3CymU+bKhJDHAsh56/8twVkXPuTnD7Sp4Lw
 C6Qthr9uJ7FWnGa0nE/TfEbsTpFscOVowBGxstNg5r4C3fnTPWBZco+dt
 y7IoTyx0m6k4yh3iS1uQWKMsukTzsTUlGPtXO1ppsEOCgo7lq/fXA4lFw
 lLD+USK+DjXyKlYmGiHhTZyJ798GxQQKS71iX4GWazSxby4gfy/G4+d1j
 s/LYtcwGRe4fuwRIxMi4s3of/bUWV7q8TdHAC7DzUGxjiUi4DajVsMS0x A==;
X-CSE-ConnectionGUID: v20mTNvrQFG4EVBp/GZLjg==
X-CSE-MsgGUID: vTBrv6OQSvin2lSIPTkUwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6505599"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6505599"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:48:23 -0800
X-CSE-ConnectionGUID: hYmngUi1TY2t1XTWk9WfSw==
X-CSE-MsgGUID: K+QbkbUSQTyFjPwr0S1uqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17459984"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:48:23 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:48:22 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 01:48:22 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.48) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:48:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dJodOMSo0ElRXe3YB5qBpHepmFhstBRQwWSixBxIoWeCUKYpNRUxuAdyOYl87KxGsDbLzNKrKPZb5u8dGyfPGD8e7sw9iqG1O1p5A2GPH3OmG+OUSxJEAyp/UfeFl2K9vbQ1py5QGUqkSp/dgoyd5KU2jYUfNJRDS8rGSGbbIk7tLrX4PDyttYGXiCm2J4KQQAk3Icrxpn5NAYikVRv/JxE1kcvS1cy1HJR40lz+W6DaekDYF7S3z7H0HauCsovChKZJgf0FtC77fYXGCKGmn4EhAlweKe2Uxjfk6nPbWXdXln0OKvvww/4XZZrjg4/WYfFTnDRp2tRexU+2WA6JSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jjv4vBVtrRF6aRdwQoqJ9KAfHoqPwK6ILUT7FSX4pck=;
 b=muxlRr+Ywtdp7oARLLcHPS9DeEMn3qt9B7Rm7/NP2JJ5Akk7PG9E9Qhd8yXg3u8riGl3vWSsujXpwyBolAYaVorqDSeuDtBrHzCf+m0YBo6YOvuYw7HTWZLBwtktaEqrBZl2ioR1zQ0IwAjUBk5TTGBc48dq8W1uuLjbUsYOFGJ0fT6PncDGqEKtHcq2IjuhHaBshuaUg0Q0t0pB14lSgYOuqIA5a7RjgY/a7eqRr5RzV1WeNbMpYu588RpkChPnJJhPkzbmTJzbzigcVXHQH7U8+5CqAiE8mBlYu/AWDe7h7ALJGVXTCazQiKPRr+aV+zRD8uVzTK6BsDp+OB+YiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by DM4PR11MB7375.namprd11.prod.outlook.com
 (2603:10b6:8:101::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 09:48:19 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 09:48:19 +0000
Date: Wed, 16 Dec 2026 09:48:10 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v3 4/4] tests: Use ARRAY_SIZE() for sizeof(a) /
 sizeof(type) element counts
Message-ID: <clr7yvxtwv2chbdelprx5uigczbtw3lygft6xgijefa3sk4n4l@dnvg3b3rnz7o>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1797328495.git.sebastian.brzezinka@intel.com>
 <540141fbe2ed8440084e4b8f32c3cf653660dc21.1797328495.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <540141fbe2ed8440084e4b8f32c3cf653660dc21.1797328495.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: WA0P291CA0005.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::13) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|DM4PR11MB7375:EE_
X-MS-Office365-Filtering-Correlation-Id: 6af8fbe2-c163-4978-9068-08df5b59b705
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: dzYO0LLUSGURq82t74hKZifmLsmom+kV/+nsPFbt6KCX/aw1sd/HGLgijdAJm7yf8OG4okPE0jcd6yO5L/u1BiRcpiLHSmM6HpSOYXFie8+bbEUPC81Cx1Kpa0RHCmpQ8PogeKrk5sFSmzPzsYikPGVPohh1hY0lA7fqffqG9c0k+KBZZX8VnWLOvScyNN78iudVAaO41Um/UjiI0lpcfNs2bgE1P17hHuQmlHWX3Y5gcbWk+FMLf78DeyUosXpccl3JRcw/yOFJ5x8sMEFWAqgZDhZzHzfpmsb8J1isWpk7djj4UM2yrrMWgb9iFWWkZq2xLuydzD2ZjT8PkVxfYmf67ABba1a2f3Bz5wZBfyR1qSNtG7zA8Owbttfc2JfZf1r5m98BsJGktUlP/PyA0poMx/a7uU2Ol5tYJTmZx0mlMpBQPgO0cCdXyTjU0I2OgCZ8Q7gNAyq6p985bFwgAhoyQWJUZ+alxuHz7yq5qallfdz7aavPPGne4g8mIWIpjw8dnwkcaV1FWtcT3GOtuQf7EDiHdnqWmQts89IE8m+E3Je51h0yZLqFxnDmi8V9d/l1uzxvIp/igklTD4FSTUljNzQ943jRI9KgWjBsvoEO8yfbkJNvTnQRZOoG/s2a6JDOgiO1YYahKtyrW7zZsObl88CW6d8LgLLt5+EKJwQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZnRCSmVIMUZVeEswOENBa1ZJcFFRby84ZFB5YmZ5SjVhU1JCZjBDK25KNUxo?=
 =?utf-8?B?QXJmWmkzN2RKamhDcWsvc3FOWCsweVFZZFZmYTBja1daK2ptaTJBbVRZTjVC?=
 =?utf-8?B?cjU2V3kwdHlpdmkvZ25VUnYzWS9sdXBjTHVqZGlFS0NWRWtPVVBTWStNYjNT?=
 =?utf-8?B?V3NVeEdmM1lCQ2dwWGVhRHpuc2xqOUs0OGR0MXVYTnJiQnh5ekpMZnA3TnRn?=
 =?utf-8?B?NE1aandBc1pyS2dUNXBJRjNEUTJwZlFPSjljM3o2c0NjSVV4WU52WldQZ0cx?=
 =?utf-8?B?V2J6cW9EbjhkR3hRcmtOd3FXRHVSODFzS3VXdFdKc1BmY2J6OVgzb0lRMCs3?=
 =?utf-8?B?SnVxRHM5ajh2aG1peUZOVUxmbXZmUVJlc1dDKzhqWGdNYnVyYjVDbHNpSGJU?=
 =?utf-8?B?MlNCcGdqNGFWZmVVWmR3dW5RcDRHcnVqQSsrZGp6OEdxbmplM2t1M2YzZkRj?=
 =?utf-8?B?c0t2RDh0RytJZEdmSjIvT3hha0xuREZFVVpMVjgzTXo0TC9HMitYZklHZEVs?=
 =?utf-8?B?bkhySkZ1eEU0SUh5T3BvWkVCTnBhUkFNRW16VFRlMlY1RGJzZXh5TEpSMGFJ?=
 =?utf-8?B?eXNicUx5QnB0T1BYTDliYXQyVXlKeWlTRFdiZm9ub2NSZ0loMUZsRHZQRW5V?=
 =?utf-8?B?MzJ5WjV6UGQvdVZPT3NkU3RvKzE1T0FmOW9jUkRyOGkra0hQb3B4RmtXZjA3?=
 =?utf-8?B?OUo2S2tHbnVIa0NTUHo3R2toN2FjU2p4L2lPaG1rS0QxVEkzMjFkaE9Say9i?=
 =?utf-8?B?UUl1WG1pcGFvZ1p4L2FmQ3hLMEhhMkZsVzVvYTg3czI4TE5ONnovZGVQYTU4?=
 =?utf-8?B?Vm10aXJzTEFXUGNRMGlJOGoxMzBGNHNQYWdyWG92NjF6MkdkS0ZRbEtlVFVT?=
 =?utf-8?B?ZlF1eE1FZE5DbDZZbldPdkc1TFNIK0hML05iTFY2cnEwMHRhaDVKcTl0U1Y3?=
 =?utf-8?B?Y3RJQ2RzdWJjaG50QlJZQXpxbVlKSU93aGE3WXdHMXl4S2FRRzhiQzR3Qkxq?=
 =?utf-8?B?cHlNZi9NcUdMcEJNVml1c3lJYTcwZ2lBd0NCZzlyU1BJQ2xmQWdyRjBlQVhw?=
 =?utf-8?B?WDNHQWtUWElrM3k2Z0pMVnpVTkU3M0YyMG1uZENKOXJaKzQxZUtUYkxwcS9G?=
 =?utf-8?B?dnBDY1Y3Qlc4aVQ4YThMcENIQWtiL2VBaXNTcjdXeDk0TjBkWHFTeGJOMDda?=
 =?utf-8?B?V3JZM3VrZzNTSXJoQjRqMzFTZ0ZsTDNNV3hqRitlRTBaemlvVk0xakYwOVRZ?=
 =?utf-8?B?Sld6VHpGSGR1VHVHNGoxakswcE5hUFRVZzVraEdoYzZNWUpBK2V1SStER1pk?=
 =?utf-8?B?ZVpsdXB3a1ZobjZNQzJZNXlFZmQwUjhmajdQc3FQaXJEaUNSU1JUdloydXpP?=
 =?utf-8?B?VDhXVjdaejJyYXpSdjEwTC85M1R2UzRPMmQyazYrVTEwVnA4KzFxSjdhckFG?=
 =?utf-8?B?d0kvOC82cTJodVR2U2xoRllud3lrQVFWQ3ovcy80YlhOVDNCRmo0SEt3QUZT?=
 =?utf-8?B?aE42RU1HS2NuZmRxMnQ2YXlMTlM3bUNYMExWWjk5cU55a1p1bDd1WVJJWnlZ?=
 =?utf-8?B?TS9aK1pBak9OMDZ2aGNTaDZPZk14azdwUGJUY3NQWG1KRkpOekNSd0Q4YTlu?=
 =?utf-8?B?dTdMWm40Z1habmdUT3lUdnNPdGtTRkhndHZ2cGU1L1N0ZlMxNHhEeVdta21s?=
 =?utf-8?B?VzBMaWJFdDBMc3RqeTBvNGRtOGh2aC9FR2RPa3Y1THJhNzBVQ2NSbFo1VjFI?=
 =?utf-8?B?Qk84aWYrR0VLdFV1SjJiMG4wQWF2azVrRUhIKzRQcFpOVGdyQnl2SmkzUWlH?=
 =?utf-8?B?K0ptbzZBMGZJOEZOY0g0QjBDd0lCaVh4cUFVMlI5QnFGMzZGYlpnQXV6U0sr?=
 =?utf-8?B?SnB1RVFZQlpJa0pMRjVrU3lqazJIMXgyaXVDcytSNXNpYnQ3OWZCcTFIM055?=
 =?utf-8?B?NWthZklXQTJtTzNXbXRiRjUxTW14a3ErME5xSGJoWXZmYWp4a0pObGVxWnE3?=
 =?utf-8?B?NEYvQnZoYUhPd1NDVGQwb1hXQkZJS244dExPRTM4TTc3RTk4WUNzSWNMeTJL?=
 =?utf-8?B?S3VJTkRFalExejZEY0g0eDJhNi91VXBTVXlZNFJveGptRXJ5Vm16Z1VmWUh2?=
 =?utf-8?B?N0IrdVFET09ZMzZlTCs2WGxHK0dFSnFiNng3L1g5RHVSMENkaW51dERmSjJR?=
 =?utf-8?B?WEhhS25kNlFYaXFmRGVpNWJYeDl1RW1ydXdFMW1XR0RzeTVTbW5jMEtWSWRw?=
 =?utf-8?B?WU8wc2YyUXdGVWpoMXZjL1F2UjBzaVdQaUZQanhrdUtZRkJtYXladVE0MjhD?=
 =?utf-8?B?bG1pWUU1ZEJCa2tma1ZWRDZCaGx2MFBxSGl0enZ2R0xJZmZBNk5UZkZGSkdT?=
 =?utf-8?Q?9ZJqc0433G85bhZA=3D?=
X-Exchange-RoutingPolicyChecked: YLr/RrZJLxOSactb7utZ3AKOezFjiaUVnpQqKYJlnKlwfyNoK5OOyiB4d/ZydZg8FrALnf1YHUbTAhdfWPbBoqMZFh9WyaS26piyDlytroscDHn0M85W2kGiuhNuVr/ETBcp0gVSLJZ8M+Dhp8+6hpRMmo7cnjEk8BkSrve8fI6N47XDK5PyoAMrg+vnbQy/RMoRrSVC7IBR3bcj6HEXU6LG+YQxmvZOlPQcpNFYPYJQT1FFJ5tZOzXlRDACg91DPYZRDReygoMczaUP8UYFN4MXnfyjVDtvQGe3zbn3HmI6+twKr6Jor8Qc5B85GPqV8uy+9HMe8NVmWJPaMcjILw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6af8fbe2-c163-4978-9068-08df5b59b705
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:48:19.1298 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GkEJ7ZGqQwb7nvYw2wAbQykLdCyZ3D3s6SG1+9ON6zqSph1cY6wdDy+EUvXM6WjmuIIsApYyHIqGpp4D3DyEHT7vvhn7dA+AkRqnD59bmY4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7375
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-15 at 11:12:56 +0100, Sebastian Brzezinka wrote:
> Convert the remaining places that compute an array element count by
> dividing by the spelled-out element type instead of a[0]. The element
> type matches the array in each case, so ARRAY_SIZE() yields the same
> value and survives a future change of the element type.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tests/chamelium/kms_chamelium_audio.c | 5 ++---
>  tests/kms_writeback.c                 | 2 +-
>  2 files changed, 3 insertions(+), 4 deletions(-)
> 
> diff --git a/tests/chamelium/kms_chamelium_audio.c b/tests/chamelium/kms_chamelium_audio.c
> index 4aaa11386..16ecaf7ea 100644
> --- a/tests/chamelium/kms_chamelium_audio.c
> +++ b/tests/chamelium/kms_chamelium_audio.c
> @@ -113,8 +113,7 @@ static int test_sampling_rates[] = {
>  	/* 192000, */
>  };
>  
> -static int test_sampling_rates_count =
> -	sizeof(test_sampling_rates) / sizeof(int);
> +static int test_sampling_rates_count = ARRAY_SIZE(test_sampling_rates);
>  
>  /* Test frequencies (Hz): a sine signal will be generated for each.
>   *
> @@ -128,7 +127,7 @@ static int test_frequencies[] = {
>  	300, 600, 1200, 10000, 80000,
>  };
>  
> -static int test_frequencies_count = sizeof(test_frequencies) / sizeof(int);
> +static int test_frequencies_count = ARRAY_SIZE(test_frequencies);
>  
>  static const snd_pcm_format_t test_formats[] = {
>  	SND_PCM_FORMAT_S16_LE,
> diff --git a/tests/kms_writeback.c b/tests/kms_writeback.c
> index b5e3b4975..2333b071f 100644
> --- a/tests/kms_writeback.c
> +++ b/tests/kms_writeback.c
> @@ -112,7 +112,7 @@ static bool check_writeback_config(igt_display_t *display, igt_output_t *output,
>  	width = override_mode.hdisplay;
>  	height = override_mode.vdisplay;
>  
> -	for (i = 0; i < sizeof(fourcc) / sizeof(uint32_t); i++) {
> +	for (i = 0; i < ARRAY_SIZE(fourcc); i++) {
>  		plane = igt_output_get_plane_type(output, DRM_PLANE_TYPE_PRIMARY);
>  
>  		if (!igt_plane_has_format_mod(plane, fourcc[i], DRM_FORMAT_MOD_LINEAR))
> -- 
> 2.56.1
> 

LGTM:
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

-- 
Best Regards,
Krzysztof
