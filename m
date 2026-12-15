Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D78606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NlNQp/KS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2500B10E243;
	Tue, 15 Dec 2026 08:54:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1B3210E822
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 08:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797324820; x=1828860820;
 h=content-transfer-encoding:date:message-id:cc:subject:
 from:to:references:in-reply-to:mime-version;
 bh=TFgnrGPs7BabbTbvYMm8cJUtu6vj4uB6vo8I9CxdWlw=;
 b=NlNQp/KSRDsvDFjqvo1s3Np2cR71cLGZ79QF5UNh8Bgmd8XD7gRB4D0I
 QD00yaYi6eIcy4pSVxMS8s6Q2p9zvZrYRkCMymFiWMv/8vjwwNUTw3egK
 cEkYPYxoqEbrh1Mt8E0fhz7P7zgBnACJ9xJr1+00I7J1PlbKW6Mpan9Ti
 +s/sxOYphuWSAw3JsOPjW64fKEs0U38krpEkKYqyv/waoWakjXLv5FZx1
 SbfzqRrDedLzwA0JBiCFcJDOFHXQhDsLuyMMrtBdKIBUs+eZ2evZODOSW
 x8HRWpNntiiqi//TMWKDZKbX35Dc8brv1Q75/JCUgnULcWo5nYvYW48cO g==;
X-CSE-ConnectionGUID: 90l+zSKFTfmF13rIu9rQNQ==
X-CSE-MsgGUID: 1EMd/Ul3SkOHY/Nmuaa1iQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6492163"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6492163"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:53:39 -0800
X-CSE-ConnectionGUID: ULRrjQ13Q3+1iiv3DDhbgw==
X-CSE-MsgGUID: MzppKGC9QyiE7It+sV/uWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17119179"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:53:39 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:53:38 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 00:53:38 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.11) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:53:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MKQceYDt5dzhlE/WBTh8hDLXicRbFWIR5MfUFxcxOqWAnqjlilRsiGrujByF/yOrK3faVQ+LGod1jt4Vd2RIvAKRnNuKseUwNBlf1PYkSSEIvgogUhslVXurQWtU80LcrrkrZ19YTc19B+WB7CPXKXUb47AdNbAK2h0HTlCs4qEUIs9TUqndKXoxITf7p/cUm3eEwM5qdX4vySU7yoOrh7EpHEEj82M3y38oWgFQOgOmBDR/IX5hITFMktVpl1gJmmhtHFX4lNFcb6x4douQT83QhELOEsJ911XDb5ouoZBmA2IeNSKEkPuIdK+T1vPEXiPg7o7cbreBWJU74mHg9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TFgnrGPs7BabbTbvYMm8cJUtu6vj4uB6vo8I9CxdWlw=;
 b=s8KkO4UboBXfVQEICgeL/1QWsubFRhDB16aphYZCAEnjifNpaXWxOQ1FLaNeP4HGEew7+HCo00GA0isbn0vE/Pxr9HVeGbdYll8HAH9ut4EHY7YKgtLrMaxCuWwbrLTYSRvvifkKBC+UBXlwXBeBfqBgcStXNaF7OrhLaXWZK6Xo7HRgY8NbNvEVmXjT28nXtuz8A2bMegZrtQjZIvomGyunq06upbwwEC5XySGJWZPF88PB1EIX6vzCWmOyOVV3BAKIGONfW5xtfeNCLOHEM3f6+cDwkaI85mbasJK6DN1xMcjioH5QsLaziQWLF+8mhe9QOTNUQpWwOcPUEJ84DQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by EA3PR11MB986640.namprd11.prod.outlook.com (2603:10b6:303:309::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 08:53:36 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 08:53:36 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 09:53:55 +0100
Message-Id: <DNL6HAQ7NNP4.1L7THBS6LLU2J@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v2 3/3] Use ARRAY_SIZE() instead of open-coded
 sizeof(a) / sizeof(a[0])
From: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, Sebastian Brzezinka
 <sebastian.brzezinka@intel.com>
X-Mailer: aerc 0.22.1
References: <cover.1796904868.git.sebastian.brzezinka@intel.com>
 <740f29536f1ca6b8f17f588d0d2c15e5ece1d3d5.1796904868.git.sebastian.brzezinka@intel.com>
 <f4djexy2pe3vtaurwsefba6xt72og2nmvsmhn2ogslulrgxhqt@fpljtavirx3z>
In-Reply-To: <f4djexy2pe3vtaurwsefba6xt72og2nmvsmhn2ogslulrgxhqt@fpljtavirx3z>
X-ClientProxiedBy: VIXP296CA0035.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:36e::8) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|EA3PR11MB986640:EE_
X-MS-Office365-Filtering-Correlation-Id: e0072134-cf28-4bbf-798f-08df5a88e7ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: CRWZndYV47KeTwlfc2YPjNUtK+r5WcA4+X0JDuh8L9kIjAC0qObXfTqZwRkuEmAP32EznKiiOAPOgPbAfo5+YrMN8g6jaT5u3scx0jYu76VjbtVtmveirg3eRN5CG1LfsMeOt19420zlSIFoGW/StweWXY/lB7rJ466pueWj46cB5jKNnCpMKOABW87tOrowFlQ2fJZPVlGTnSsVWblwLzSmXlvnZL/KNfap5OM4r7eU1A0SnU37FrBYBdF/ujv4dCphFz8exyq8OwgtZ+UKNFgKkxKLxjPNmBBLQPTq+FuPXDNJB9ZKymC+HAv3+v47bdDoURbwGLD4Pxs4mUvU9Ae1rg+fmDvmkAulU8LrOXTw+0iDEP4s5sL7iK6WJXN/nND522avIEibWGNH8kospAZOgD1wEJf8vGxMCdkJFAcoq5MlU4JDPUn60hy3LlTGw3+NUFO4tdsiQ1D2TpsqXHwDLCyJfgA2S99Hl4tUaypaKQ1iNLNgRzn7l31vUHASoZA99jepxR8kNn4NObrqehsZp8k6zh/FmQ3DJijEIgzU8GjdCDLb2Mk5aKqI/AnwbjViwDthH+0QJ3TL0gMIp04COsuos6BokE3x1so3LpHJCxkMt+oPl2hw3IazOMg9aOt6WHfRdg6X3aje68LKAqth8N4nELex6Bjj7d2lcTk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZTJMNHZVWmNrQ2FBckdFbkJFVjhVUy9WSEFlT0g3emJ4Ny9RdFNMR09iZy9B?=
 =?utf-8?B?V2d5amROemU4WjRMb3NWQ0krSGdUTVc4OWxrRFhnOXRJTlMwRTBLYlRRQ3Bp?=
 =?utf-8?B?VkFlTFlnZ1pUcVRFZVh2a3JEbHphNmgxb2ExWVhNMXhSVkVtR0hrV004ejNU?=
 =?utf-8?B?UHdFTS80YW8wV0tEcEtVWUxSdTZZWC9kT1VmS2hxZXhnWGk5V3FlanNEdWRT?=
 =?utf-8?B?SnZiYVVhYUI0MjdrWHZxM01jQXhEVTNqRXdQUVpZaUJZYjFEY0FJQjRGTEdH?=
 =?utf-8?B?U0NpbWp1Uzd6Z1IxaXU4YlJUWmVjSzhDMW9YZHg4YjBXZUxCYnR0V3B0RW1U?=
 =?utf-8?B?ZUV3c1g5OXFoUHdIdW5xaTZXNGJCK3BWQ2xxUU9KZVp2QXNoenROZ25tc3px?=
 =?utf-8?B?SlJiam8yWmkrbTJnZ3FBbmZDdU8xbm5MZlFib1krL1NQVnVqNllhemtMWWJE?=
 =?utf-8?B?bHpOWVF5OUNBY25uVlUvYi8xelRqQjRLSnFzWVhhTkZKRE1abXQrTUhEMkNq?=
 =?utf-8?B?NlF6RVlXUnIrcm5EcjZXdWk0QjJnYVFKV01aaWhqZzRCNGI5YzZKR1M3ZmZ5?=
 =?utf-8?B?bHN3LzNYb1Y5c3EvbkgrNStSamRHRVFDd3UzSFF2MXI1bm9XaEs5T0VYdnlQ?=
 =?utf-8?B?S0J3a09TOWIvb1NNUFBvOWJmSURpck4zS1NhQlBhcm5WSnNPUlM4cDBmdmVJ?=
 =?utf-8?B?THM5bGJCbStRUHFwTnpNMmZ4VGJXTi9TamNkWnVwWkdyVGNsWk0wR3E1dmR3?=
 =?utf-8?B?WjNzQ3U4SXM3U2tQS2hzNndmVnFjNjU2ZXVVdWFjY0Vza3JIYlN2ZDBzNllO?=
 =?utf-8?B?ZDcvMjRTSW9NZjlRSVJlRHFVaWhTc2hLR1NsdFlvMnpZeWthY1BDMTFwSGdm?=
 =?utf-8?B?bkpZdXdiTVIvL2hVUzE0d1llMktIRm5nckIwWDh4TGtOcXJnQjNVc3lPMjha?=
 =?utf-8?B?ZjZEdk41blR0N3N5QTdkZVgvOHk5eDhhSU5SR2tZa01MYVdrQU9TdmVrNmJo?=
 =?utf-8?B?ZTdQZ0wxTzNtbjc2OERXMlNxMENDWHJlczBnRkViQktpRE9vUERvemN6RUlN?=
 =?utf-8?B?bk9Bdzd4WkhFUEpXbnZ1aVA2YmxBUlpORXlnNW9hRnV1SVRELzNhN2hqZmNY?=
 =?utf-8?B?QVVYcWJ2U21JdXhjbU9TRlRocDFkT293Qk5rTEVjZ0d3Y096Zk1EZU5iUEhF?=
 =?utf-8?B?Q0JOeVk3bjR1Z1ZmeUpoUVFGSlYyYmZvZ0xrNDVaOXF4OW84Sml6UjVCMG94?=
 =?utf-8?B?UzdhYm5TbXpGdWVweFZLMFB2MDYxRVNEbXJEam96VThnTjNtdmxDNkpxelFv?=
 =?utf-8?B?dzQ3T0lBWVM5MWdrUjNWTHRiRVM2ZHBjR3F0WlRyaTlWWTdWWDJ5N2hWWVEw?=
 =?utf-8?B?Z2ZBYW1zcEZGanFURnJsakp5bFNDUnVNM3YwYjJIQjFDWFRsbHQ5TnpKZUxq?=
 =?utf-8?B?b1FkWjBxOU1sS0F4R2EzSmpSalNxUHFiSmhXMFJlRTJUTTVlZWZGVGJubUZP?=
 =?utf-8?B?ZVJZa0txanBDL1E4Z2Y5UENrUmVRTGNjNVZJcmlQTDhRL3piRER3S1lyVXZo?=
 =?utf-8?B?TVNWTGs2dDdScUY3M2hTK3ZGU1QvY1pvNXhjNXh5YlpsSFpvNklRTUJzekdW?=
 =?utf-8?B?L3hCZ2FDZVcxQXZpOU1UUmVWVjVGd2Y3QUsza0JaRWZqaDlTOSsvOStjeGVH?=
 =?utf-8?B?Z1E0SFkzazN1UE5ydjNlSFpuQnIzVnE2cmJLRG1FSlVyUVZReEQvZU1NOFB1?=
 =?utf-8?B?OUxINFFyWmZLYUJuSHF2ZG9wbFRSOWFTNVRNUlJIZVVzUktGemt1SDhwQkJV?=
 =?utf-8?B?Vmx6b1F3a1Y1ZzAzRWJzcEVIaGEwYjcySThQVmROTDFoZkkxMGQ1eEZncjRK?=
 =?utf-8?B?dEhOOURTdVhMNGh0NlpBNVEzdExEdkkvQi96OWNNQk5VOHZKdGZxVDJkVEpC?=
 =?utf-8?B?aHNSSXpBVXp1NWlzT0sydWhkcnJPTE1abG5OY0RodTgyZWRHK3pKcHBIT0lE?=
 =?utf-8?B?aVJYSXF2NmtnZUprMUVBL0pUb0M5Y2RERjRLeWViRGFudjY4ZmFvdXFJRTlk?=
 =?utf-8?B?U3NFL0p3QlJ4L2RFckFQVkFmYXBheFdRTldpUWdkTE0wcmZsdGkyT3ZGc0Z0?=
 =?utf-8?B?TUtmOHZqSmhOM1lVbmZqeDFNbDI2Ly9RMzVKOFJkb1NGVXFvb1dGaC9ySTJr?=
 =?utf-8?B?OHVPZW1yeUFZK1c4Vmh0NHNJWkpJOVh2Y2VlM252UlJpd3VmUFZRZmVtOUJs?=
 =?utf-8?B?Y2Jrb1VucjV0NkJydmNRd1FrY1RVZ0t5REltOCtnNWhYcmVNWkxhbEhjRUpI?=
 =?utf-8?B?M3daQ1pJSHJJTUQrczdROVk3TDQzOUhSQlZsTEwwT01EazFyNndmamRSd0pQ?=
 =?utf-8?Q?Vwd6TeNUTVOuw1nM=3D?=
X-Exchange-RoutingPolicyChecked: Tf91lh5xEflkH0MlXo8rzQvkL5zh3i9esxuMMBHnKSh5MFxxVKMs4avQifsVBd1wOE5FtkEdSdeoywRGhcaqRrk4mBxdP0T4ppntUjBE6X1xvoyWkADzvaglrzCtPf2GoMLBwe6KwSX52hHC/ZqwelBOornN6KIBIGYa3L68jKu2ZnAuMPUoQFrwWtWgMvjD8Pi79rWJD0tdlBkp6e1EyIeeSU4RCRoqAwbgN2CBfo7fvXoD0MHmpqKOshx/HyFSz4R5ceNmDj4rNEx+7J6hdHrLi4jXhF2QHu9U3HfCOnIBewW2miDlUz1VVQugfpCXyZ/azWc+tgt6TgO05kDoHw==
X-MS-Exchange-CrossTenant-Network-Message-Id: e0072134-cf28-4bbf-798f-08df5a88e7ee
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:53:36.3941 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +ch/Nr5axPW1C1RhE394JYNp+W44ZDFETVXOiVKw2asjz2BnerceLuhOqK7FS6lVl9Yd43rXE4sD8UFNJsc7tMFdhGn/Ao7Ng+iB/374VRg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR11MB986640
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 8:13 PM CET, Kamil Konieczny wrote:
> Hi Sebastian,
> On 2026-12-10 at 13:19:07 +0100, Sebastian Brzezinka wrote:
>> Replace  array element count with the ARRAY_SIZE() helper from
>> igt_macros.h, and include that header where it was not yet included.
>
> This looks fine but maybe one of previous changes in igt core
> or some other place makes internal igt test fail:
>
> Summary of Failures:
>
> 3/519 igt-gpu-tools:lib igt_describe FAIL 0.17s killed by signal 6 SIGABR=
T
>
> Ok:                514
> Expected Fail:     4
> Fail:              1
>
> After setup, compile and run tests:
> ninja -C build
> meson test -C build --num-processes 4
>
> Without your series all tests run without problems.
Great catch, I'll look into this

--=20
Best regards,
Sebastian

