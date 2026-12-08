Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B190606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lsqw2GCY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 072B810E118;
	Tue,  8 Dec 2026 13:15:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7D6410E716
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:09:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735345; x=1828271345;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Oh/jfQ/f8g1j7FICn9CwJyeEBoFtoPzjzrB2KB5nOh0=;
 b=lsqw2GCYiCE4n+hg0z0DyV0eLGVW/9dkbJcF1YMpKMXX+orz27BSrutz
 ngRbQMEUAJAifHfSuOarccLVqUu6ZU874PHfbVSxoIwF5HBEh4j/5WMSC
 aXTgj/VVlQHMmivMpQ5mO1iHYqRwI1n9i2yIQyB5jFhekfK1RijntGvWU
 WIkt4YKrZh+QZAUcUADGvhCPQRvNfVS1Lcc4ccXS89HSXFLbwlB7hmR8g
 4RcyE2SSDyIMkGXOFtetU57e8U6bHH8X2oou0IHtIux0DbdAZrOHWnWhX
 5fv/SpQd4Ln6imNKik2Q+ni2GUp4gdhAraRL6vQoFIX8pI7W3okoQc7VZ g==;
X-CSE-ConnectionGUID: HtzdLp6gQvKi1YVlKPTQiw==
X-CSE-MsgGUID: 97c9O0DzQPWeX1i81L1AXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5697312"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5697312"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:58 -0800
X-CSE-ConnectionGUID: IK2LmMaHTQmt5sSQfG2oEQ==
X-CSE-MsgGUID: I6Ta4XskTlaPlW88hPHfaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15569061"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:56 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:55 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:55 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.44) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x/211YFO4Et407LuXT3QFGfzmUuBxnA9DmHNycvdP3Zlyj0viCaOCzGoBx4sb7vke8CxPuARQUcto9NyT4NYRJebFdWyEh0dSuQAyaKQDAUkfNkSjVGBDHZltK6EvCpBiVFA+X1zixjYn1pgMmtdMSeHmLztfJf1EpRT36/mm39QLjTjEOMiI8+C1Gj+xfn7ZvQZbnJbt/orMh38h7g1vqPpPpmLvU5Iqo6zBWId/RrDydBDAJehiAeBurRtYLAQFRuks134/eJxCeXK7vnLrGdqGy26ArWH8F7YvubBrtfphjGdYvLbmioLKS9NOPLwB3+htEPUR0h3sLSi61Uy8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oh/jfQ/f8g1j7FICn9CwJyeEBoFtoPzjzrB2KB5nOh0=;
 b=QR/Y7tBLuy42n/B8uENjH0mTNl4jpSnPParzyu2ONd6gF8Tr6itseyEMWGzzp1AHUBMZLYmz7jxyJDWkXDuyVYYJYog0z9ILsLti4CS9kTb3G1+xo66o6+mtR1au5TGJcImWnlP447UnxVlMPgj083e/UIaqRCeAhf9d4zZdcTBQJvJMZkCqRyGtBiWBKjb8NeLHcEMGSts/EU7R4D26NifKPrkOpi4Peh7L7TqNkkDcVI5QeHl60u08TlXXC1W2gjM7XmPsB5+Fb9sK85ZlY/n0qjFvWEYrGLwuYYaxnXHHWqUabGMJJ/Ztt3sSetSXELFvAM/g+t9n6SF1XXfP+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:49 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:49 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 10/12] tools/gputop: integrate i915 and xe PMU engine
 monitoring
Date: Tue,  8 Dec 2026 14:08:34 +0100
Message-ID: <184671b4c8a2f0283398521fb7b498d9b4f03e0a.1796734916.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796734916.git.sebastian.brzezinka@intel.com>
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA2PEPF000008A0.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::64d) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SA0PR11MB4688:EE_
X-MS-Office365-Filtering-Correlation-Id: df72f8a5-aae1-471b-7534-08df552c6642
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: ArNLgqF/W+FP00VuUOr9cZhr4HmjbGoux/oj6p3bXMoPEmMo6ytvRC4bob/mOOIfC+A1KVT7zfpIubrnWxybrHFbtVTsSj6hLnjBp/UkuXHGQZMaipvNYw3TJAUrwJa/p5RBzZ5YOL12frOUXJs6A5YkGPb7HGcQ+wA5o1an1QGsgWBmlATmnHBW4f5RuTlB13BeZhteB2KFPfSZ7sfCt0G9FZ19x0RoUFW9kCj3QqW4oRkj9HeyamW8nhaAEqMsd/aJNKqgVCj1eW5zLBrBOfzBhlE44VTVNvM9LQkfPrW/I+NmL7c/mk8dyvTZJhB+q/vILVv0tRTbLr9Yce/gRisv9C0mDgThoYJUbHGkbwfbkrKhP8l0IPIyrGZ8qCipq0jEtEqarQTDa1zFwbdciHc/T0W8IWYkdURzTfQ1oDwSP+o49WPb286hMPWZtuRThKQPZo6Sq/vrKiv4LBolZxqyH6kB0lIvzNDN59LWv1LeSgVxf1pSxNSLkO5EZvnOHgySvjWEFEJK0lrA/Q1sG3bj4YErPZxgYbhWFb3S381l+q61/xF0qhaYUX/Sl3hOnElx9mZMc4nl259uKwwPbn0lD0eAsH2X5iitR0ypIDbxC8RV1pCzzVOfNUWrhYHSEdv+X9kSycovniKZqGYTZOFv48Ornw8q+r/h17gHHKo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dGdrUXdtMlFCYzZ3T3N5TFNxZDZaaUxOQWRTQ3Yvck9iWXJtYnNKM09EVVJX?=
 =?utf-8?B?eEhYbHpDU2hzY3NIQjlNemlXdEdWTUV6UTRaeENOam5kMHdFYjk2bi9tQmo5?=
 =?utf-8?B?ZGt1amRERUdnOUpKL0xsYjR1UVRaR3krdW5FOWFyMUpCRXZ0RFJCWDEzRjFF?=
 =?utf-8?B?WXNYNWRNeDVVMVBmWVlDZXVCV2dmK25ncU9Sb1BUQUxnWUEwd09xWGI3TTV5?=
 =?utf-8?B?eXJIUUIycVBqNEdETVBHdnAxeU5JZldubjhIRjZBK1crRnJ4SkFOUFBvOFJD?=
 =?utf-8?B?Zy8xSnY3OFljcUlNVXlkMnNMajd6VUVEM1hSN0VaV3JiWWFXSFdXbU1YVGYz?=
 =?utf-8?B?aU1jekhVM2pQRDBZQ2hjZ2I3cDg4UTlIQzRNK0FPbEVocUY0VEZsbmkxQTFy?=
 =?utf-8?B?TzhmcmxCMHVOc0hMTlAwMHNvS2hrdGRWeEtzK0dlUjFkeUJxRW5vaDRsWG4z?=
 =?utf-8?B?ZWp6SEhsWmtmSDV1Vk8zWTRHOVpUZktiWjUwdkZmTjBaekVKd0FIMGVVSlBk?=
 =?utf-8?B?Smk3QWVWM3IraEkwNy82Sis4QWk0VjRnNUFUMEw4b2hjeWlBdThsaC90a0lv?=
 =?utf-8?B?eHowVjdpL3IwWm5rbkVuZk92Q2RVeWwvM2syL2xCMjBpZWpIUFVOY2dIQk9D?=
 =?utf-8?B?UDJCMlozTnJkTzZRdHVrTS9XMGlWdGRFSlo2eHlRcnFXZXBWWStaeDcwc1Qw?=
 =?utf-8?B?Z0VoU2lkTTJDaUJ2SE1VdDFTTkppbDhlTW9IdHBhQ21tUGhhY0RIdmhkMUg2?=
 =?utf-8?B?bytJT3J1ME14TnYvUEdhVXViTnZDa1BHQzllS09NUlFVb1VHOVhVbEdvTXlS?=
 =?utf-8?B?dDllT2ZrQVFva0RUcmpjaGsyV205eWlWQ0ptWSs2emFUV1I1WU1nLzE1bUxM?=
 =?utf-8?B?OXVqVzl4Nm94bVB4UlZSclZOMW5rSEpIZUhEYTFwNVpuYld6M2I2ZW5VYzZW?=
 =?utf-8?B?eGh4NWRHV21RcVFBRE1DSXFoRU5Yem9qdTVTay9UYTFuRUVFdDUrL2xERFc5?=
 =?utf-8?B?MmhBWTBaZDdCQXp4Nk0xK1ZaN0dacnU2SlY1VmZ3N2hNVUVqNEZtYmkvNEVz?=
 =?utf-8?B?OU1ueTFrSzh4cGx5NmRYeWxUVmpSbE9GaWFqS2RVNlNySmcyTUNXeldVLytw?=
 =?utf-8?B?a2VSVDF0Qk5vZ3JPODBRR2QxWWcyWTV1ejJJbERIZUp5aEIycHhuK1p5VllE?=
 =?utf-8?B?eWlyL216a2hWT2hEczQxdkdBeVRFVkhlck82TXVwb1B4Q1k1SUxDQkdCYnUr?=
 =?utf-8?B?Mk9jOURUc01XSFRSZm52V0dUbGpiK1E0SFA2d0YwZFE4QXc0cG5HZGxKdEdU?=
 =?utf-8?B?VDk0QzFMNVhsdDFTOG5peVQ3VlpQb0dGVW5VT0VlU2lQQ2xMejJ1Mlh6Y3o3?=
 =?utf-8?B?Nld6Nlk1R3NTNFZvMUR4NHd0U2FqZjhWRGErZU9aWVpMalNpeTdXL1d5dDMv?=
 =?utf-8?B?WGE2SVdCVzhXNEtLZ0pENHk2VEovS0MvQWZYcXNZNFlSQklpaGRHbXBQcnBR?=
 =?utf-8?B?SWJ1STA3YnRHR1dFWDRzVjRHcjE3WWpabzFkYmJkMWpIclQreEZFSDIxVlFQ?=
 =?utf-8?B?N20wSERhZ3dUM2Zvb25RZ1YwSk5nWDFpTlFaZ20zN1BaY2E5TktpdG1ZUHZC?=
 =?utf-8?B?VW5HRHIvZXdEQ2E3a3FPNHFtMHB5MktDNmtWcVZtbE5IL2diRzVXSHNTZTQv?=
 =?utf-8?B?eGNnOEY0Qm81YUU4M21seFlaaklFUWMrdStNeUtqMGhhWnhLRkdDV0JobG5K?=
 =?utf-8?B?cDlOMlROaTJIdG52Y1lBYUpET1p3L0RKaHU2R1dZV2tRNkxTTm9zYU9zTFF1?=
 =?utf-8?B?Rk9OVEpUb28yWllJOFRnTWhhdzNpVXBaYTZ3Q1llZ2NMc3REMzBvNkRkQ2Rz?=
 =?utf-8?B?R1dXeHFYemlUZTlJdDF6d0VXbnRheWFPQndiY0R4Tm1GM1NxekpRUU1yK0hN?=
 =?utf-8?B?dXBKNGhVV3Zha0p0dXlib2dmVEpVUFNqd3d1Sms0dWwyZ1AzVWxReWp2alc1?=
 =?utf-8?B?ZDQ0eFpwdFhydUFWSndkaXhmRThZcEdQdUFYZWhKSGFLMnB3emFyK3VKalY3?=
 =?utf-8?B?MHlsRTVIVzFlYll5ZjhZbWtqSXgybEQ1aW1oMTVXRmNROHhwbHErUGRJdVJM?=
 =?utf-8?B?UUtaYklXZHFPbCtXZ3Z3dXM5d3FjbEpJZ3lHb0dJQTZhV3pWTjBzbzV2RkhY?=
 =?utf-8?B?Y01xeFB1M0tMa1UrMFZRWlhBY1NpWUdPTk5TTmFmbkZHVEhQOVQ2MEROalBV?=
 =?utf-8?B?YUtLQXNpL0ZtaWt2UFQxU0tQS1hzWVdvVnNuMmpjTmxDTTYwUjg4cmhTNjZJ?=
 =?utf-8?B?TU5lQnR4elNrdmtvVGRlU3pLejQ2TlRWZE9ENytZL3ZsN2ZQWm1ucEo3WVIx?=
 =?utf-8?Q?5rZoasfC4vNNnuRY=3D?=
X-Exchange-RoutingPolicyChecked: m4gkqSiKP08HH//Of243gNTiYMrlbK+mRUly84fys4ZTwXYUsUTk87FKgtWI4ikqM55VxwfCXawCzPk7V4MP7bpKIv2udQFEsTJtXIjplxrsq0KBRX1M7FE4t9gVw5sap1HjAURnF/HbT/iyJqhnVp1o6xkpsURXkNIXe4vGVjuwKGWz+uTp1ZX00kD2cpXExa67/9tQYFJareisXyaF8hIkxFVx2T0busVmJLiYixejaVwSoAnIliNjRsi1J/yaOZ0v6oXsCKu2IUX8WNJqc9+97TQXRwaJNoY3TqsZaGy99sZvOKGUOdFNNwbI4f5NhO96pG3NpP1nRkatyTdIcw==
X-MS-Exchange-CrossTenant-Network-Message-Id: df72f8a5-aae1-471b-7534-08df552c6642
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:49.3796 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8bxBeq12P6whyrbOQYa0AoBnUNmyrp2Hgst8tcWhHSFSQ6DKl2fl7eR87WLpf4N4JwxgZrPzB4khqIMNaPzeY4TlD5tK8G6rgHr4n+GylFA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4688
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wire the i915 and xe PMU backends into the main gputop display loop.
Rename intel_driver_type/is_intel_device to gputop_driver_type/
gputop_is_intel_device to avoid symbol conflicts with drmtest.h, and
drop the local print_percentage_bar(), n_spaces(), bars[], ARRAY_SIZE
and ANSI_HEADER/ANSI_RESET in favour of the shared definitions.

Add per-driver device_operations dispatch tables (i915_ops, xe_ops)
and pmu_devices_init(), which discovers devices via
igt_device_card_match_all() and initializes each one. Failures to
allocate, populate or open the PMU of a device are reported once on
stderr, and such a device is not sampled or drawn afterwards. main()
seeds an initial PMU sample before the display loop, samples and prints
engine busyness each iteration, and cleans up PMU resources on exit.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tools/gputop.c | 210 +++++++++++++++++++++++++++++++++++--------------
 1 file changed, 149 insertions(+), 61 deletions(-)

diff --git a/tools/gputop.c b/tools/gputop.c
index fb1ee0fcf..de7d50488 100644
--- a/tools/gputop.c
+++ b/tools/gputop.c
@@ -30,59 +30,22 @@
 #include "igt_drm_clients.h"
 #include "igt_drm_fdinfo.h"
 #include "igt_profiling.h"
+#include "igt_device_scan.h"
+#include "igt_gputop.h"
+#include "gputop/i915_gputop.h"
+#include "gputop/xe_gputop.h"
 
 enum utilization_type {
 	UTILIZATION_TYPE_ENGINE_TIME,
 	UTILIZATION_TYPE_TOTAL_CYCLES,
 };
 
-enum intel_driver_type {
-	INTEL_DRIVER_I915,
-	INTEL_DRIVER_XE,
-	INTEL_DRIVER_UNKNOWN,
+enum gputop_driver_type {
+	GPUTOP_DRIVER_I915,
+	GPUTOP_DRIVER_XE,
+	GPUTOP_DRIVER_UNKNOWN,
 };
 
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
-
-static const char *bars[] = { " ", "▏", "▎", "▍", "▌", "▋", "▊", "▉", "█" };
-
-#define ANSI_HEADER "\033[7m"
-#define ANSI_RESET "\033[0m"
-
-static void n_spaces(const unsigned int n)
-{
-	unsigned int i;
-
-	for (i = 0; i < n; i++)
-		putchar(' ');
-}
-
-static void print_percentage_bar(double percent, int max_len)
-{
-	int bar_len, i, len = max_len - 1;
-	const int w = 8;
-
-	len -= printf("|%5.1f%% ", percent);
-
-	/* no space left for bars, do what we can */
-	if (len < 0)
-		len = 0;
-
-	bar_len = ceil(w * percent * len / 100.0);
-	if (bar_len > w * len)
-		bar_len = w * len;
-
-	for (i = bar_len; i >= w; i -= w)
-		printf("%s", bars[w]);
-	if (i)
-		printf("%s", bars[i]);
-
-	len -= (bar_len + (w - 1)) / w;
-	n_spaces(len);
-
-	putchar('|');
-}
-
 /* Detect if driver is bound to the device */
 static bool is_bound(dev_t rdev, const char *driver_name)
 {
@@ -111,24 +74,24 @@ static bool is_bound(dev_t rdev, const char *driver_name)
 }
 
 /* Detect if this is an Intel device (i915 or Xe) */
-static bool is_intel_device(dev_t rdev)
+static bool gputop_is_intel_device(dev_t rdev)
 {
 	return is_bound(rdev, "i915") || is_bound(rdev, "xe");
 }
 
 /* Detect Intel driver variant */
-static enum intel_driver_type detect_intel_driver(dev_t rdev)
+static enum gputop_driver_type detect_intel_driver(dev_t rdev)
 {
 	if (is_bound(rdev, "xe"))
-		return INTEL_DRIVER_XE;
+		return GPUTOP_DRIVER_XE;
 	else if (is_bound(rdev, "i915"))
-		return INTEL_DRIVER_I915;
+		return GPUTOP_DRIVER_I915;
 
-	return INTEL_DRIVER_UNKNOWN;
+	return GPUTOP_DRIVER_UNKNOWN;
 }
 
 /* Count the number of GTs by checking which gt* directories exist */
-static int get_num_gts(dev_t rdev, enum intel_driver_type driver_type)
+static int get_num_gts(dev_t rdev, enum gputop_driver_type driver_type)
 {
 	char path[256];
 	struct stat st;
@@ -136,7 +99,7 @@ static int get_num_gts(dev_t rdev, enum intel_driver_type driver_type)
 
 	/* Check for gt0, gt1, gt2, etc. up to a reasonable maximum */
 	for (int i = 0; i < 8; i++) {
-		if (driver_type == INTEL_DRIVER_XE)
+		if (driver_type == GPUTOP_DRIVER_XE)
 			/* For Xe, all GTs are under tile0 */
 			snprintf(path, sizeof(path), "/sys/dev/char/%u:%u/device/tile0/gt%d",
 				 major(rdev), minor(rdev), i);
@@ -179,12 +142,12 @@ static char *get_intel_frequencies(dev_t rdev)
 	char gt_info[64];
 	int num_gts;
 	int gt;
-	enum intel_driver_type driver_type;
+	enum gputop_driver_type driver_type;
 	bool first = true;
 
 	/* Detect Intel driver variant */
 	driver_type = detect_intel_driver(rdev);
-	if (driver_type == INTEL_DRIVER_UNKNOWN)
+	if (driver_type == GPUTOP_DRIVER_UNKNOWN)
 		return NULL;
 
 	/* Get GT count from sysfs */
@@ -199,7 +162,7 @@ static char *get_intel_frequencies(dev_t rdev)
 		bool has_cur = false, has_act = false;
 
 		/* Read requested frequency */
-		if (driver_type == INTEL_DRIVER_XE)
+		if (driver_type == GPUTOP_DRIVER_XE)
 			snprintf(freq_path, sizeof(freq_path),
 				 "/sys/dev/char/%u:%u/device/tile0/gt%d/freq0/cur_freq",
 				 major(rdev), minor(rdev), gt);
@@ -211,7 +174,7 @@ static char *get_intel_frequencies(dev_t rdev)
 		has_cur = read_freq_value(freq_path, &cur_freq);
 
 		/* Read actual frequency */
-		if (driver_type == INTEL_DRIVER_XE)
+		if (driver_type == GPUTOP_DRIVER_XE)
 			snprintf(freq_path, sizeof(freq_path),
 				 "/sys/dev/char/%u:%u/device/tile0/gt%d/freq0/act_freq",
 				 major(rdev), minor(rdev), gt);
@@ -246,7 +209,7 @@ static char *get_intel_frequencies(dev_t rdev)
 static char *get_frequencies(dev_t rdev)
 {
 	/* Check for Intel devices (i915/Xe) */
-	if (is_intel_device(rdev))
+	if (gputop_is_intel_device(rdev))
 		return get_intel_frequencies(rdev);
 
 	return NULL;
@@ -302,7 +265,7 @@ print_client_header(struct igt_drm_client *c, int lines, int con_w, int con_h,
 		ret = printf("%s (%s)", node, c->driver);
 	}
 
-	n_spaces(con_w - ret);
+	igt_gputop_n_spaces(con_w - ret);
 
 	if (lines++ >= con_h)
 		return lines;
@@ -334,9 +297,9 @@ print_client_header(struct igt_drm_client *c, int lines, int con_w, int con_h,
 			if (pad < 0 || spaces < 0)
 				continue;
 
-			n_spaces(pad);
+			igt_gputop_n_spaces(pad);
 			printf("%s", name);
-			n_spaces(spaces);
+			igt_gputop_n_spaces(spaces);
 			len += pad + name_len + spaces;
 		}
 	}
@@ -473,7 +436,7 @@ print_client(struct igt_drm_client *c, struct igt_drm_client **prevc,
 		if (pct > 100.0)
 			pct = 100.0;
 
-		print_percentage_bar(pct, *engine_w);
+		igt_gputop_print_percentage_bar(pct, *engine_w);
 		len += *engine_w;
 	}
 
@@ -623,12 +586,84 @@ static void sigint_handler(int sig)
 	stop_top = true;
 }
 
+static const struct device_operations i915_ops = {
+	.gputop_init   = i915_gputop_init,
+	.init_engines  = i915_populate_engines,
+	.pmu_init      = i915_pmu_init,
+	.pmu_sample    = i915_pmu_sample,
+	.print_engines = i915_print_engines,
+	.clean_up      = i915_clean_up,
+};
+
+static const struct device_operations xe_ops = {
+	.gputop_init   = xe_gputop_init,
+	.init_engines  = xe_populate_engines,
+	.pmu_init      = xe_pmu_init,
+	.pmu_sample    = xe_pmu_sample,
+	.print_engines = xe_print_engines,
+	.clean_up      = xe_clean_up,
+};
+
+static void pmu_devices_init(struct gputop_driver *drv,
+			     const struct device_operations *ops,
+			     const char *filter, size_t instance_size)
+{
+	struct igt_device_card *cards;
+	int n;
+
+	n = igt_device_card_match_all(filter, &cards);
+	if (n <= 0)
+		return;
+
+	drv->instances = calloc(n, instance_size);
+	if (!drv->instances) {
+		free(cards);
+		return;
+	}
+
+	drv->len = n;
+
+	for (int i = 0; i < n; i++) {
+		struct igt_device_card *card = malloc(sizeof(*card));
+
+		if (!card) {
+			fprintf(stderr,
+				"gputop: failed to allocate card info for device %d\n",
+				i);
+			continue;
+		}
+
+		*card = cards[i];
+		ops->gputop_init(drv->instances, i, card);
+
+		if (!ops->init_engines(drv->instances, i)) {
+			fprintf(stderr,
+				"gputop: failed to populate engines for device %d: %s\n",
+				i, strerror(errno));
+			continue;
+		}
+
+		if (ops->pmu_init(drv->instances, i) < 0) {
+			void *inst = (char *)drv->instances + i * instance_size;
+
+			fprintf(stderr, "gputop: failed to init PMU for device %d\n", i);
+			/* No PMU, nothing to sample: drop the device */
+			ops->clean_up(inst, 1);
+			memset(inst, 0, instance_size);
+		}
+	}
+
+	drv->device_present = true;
+	free(cards);
+}
+
 int main(int argc, char **argv)
 {
 	struct gputop_args args;
 	unsigned int period_us;
 	struct igt_profiled_device *profiled_devices = NULL;
 	struct igt_drm_clients *clients = NULL;
+	struct gputop_driver i915_drv = {}, xe_drv = {};
 	int con_w = 80, con_h = 50;
 	int ret;
 	long n;
@@ -660,6 +695,28 @@ int main(int argc, char **argv)
 
 	igt_drm_clients_scan(clients, NULL, NULL, 0, NULL, 0);
 
+	/* Discover and initialise PMU-based per-engine monitoring. */
+	pmu_devices_init(&i915_drv, &i915_ops,
+			 "device:driver=i915,card=all",
+			 sizeof(struct i915_gputop));
+	pmu_devices_init(&xe_drv, &xe_ops,
+			 "device:driver=xe,card=all",
+			 sizeof(struct xe_gputop));
+
+	/* Seed initial PMU samples so the first display has valid deltas. */
+	for (int di = 0; di < i915_drv.len; di++) {
+		struct i915_gputop *s = (struct i915_gputop *)i915_drv.instances + di;
+
+		if (s->pmu_device_obj)
+			i915_ops.pmu_sample(i915_drv.instances, di);
+	}
+	for (int di = 0; di < xe_drv.len; di++) {
+		struct xe_gputop *s = (struct xe_gputop *)xe_drv.instances + di;
+
+		if (s->pmu_device_obj)
+			xe_ops.pmu_sample(xe_drv.instances, di);
+	}
+
 	while ((n != 0) && !stop_top) {
 		struct igt_drm_client *c, *prevc = NULL;
 		int i, engine_w = 0, lines = 0;
@@ -670,6 +727,28 @@ int main(int argc, char **argv)
 		update_console_size(&con_w, &con_h);
 		clrscr();
 
+		/* Sample and display PMU engine busyness per device. */
+		for (int di = 0; di < i915_drv.len && lines < con_h; di++) {
+			struct i915_gputop *s =
+				(struct i915_gputop *)i915_drv.instances + di;
+
+			if (!s->pmu_device_obj)
+				continue;
+			i915_ops.pmu_sample(i915_drv.instances, di);
+			lines = i915_ops.print_engines(i915_drv.instances, di,
+						       lines, con_w, con_h);
+		}
+		for (int di = 0; di < xe_drv.len && lines < con_h; di++) {
+			struct xe_gputop *s =
+				(struct xe_gputop *)xe_drv.instances + di;
+
+			if (!s->pmu_device_obj)
+				continue;
+			xe_ops.pmu_sample(xe_drv.instances, di);
+			lines = xe_ops.print_engines(xe_drv.instances, di,
+						     lines, con_w, con_h);
+		}
+
 		if (!clients->num_clients) {
 			const char *msg = " (No GPU clients yet. Start workload to see stats)";
 
@@ -702,6 +781,15 @@ int main(int argc, char **argv)
 
 	igt_drm_clients_free(clients);
 
+	if (i915_drv.device_present) {
+		i915_ops.clean_up(i915_drv.instances, i915_drv.len);
+		free(i915_drv.instances);
+	}
+	if (xe_drv.device_present) {
+		xe_ops.clean_up(xe_drv.instances, xe_drv.len);
+		free(xe_drv.instances);
+	}
+
 	if (profiled_devices != NULL) {
 		igt_devices_configure_profiling(profiled_devices, false);
 		igt_devices_free_profiling(profiled_devices);
-- 
2.56.1

