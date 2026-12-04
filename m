Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BB6606A322
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 09:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SWLEQUGc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA95B112E22;
	Fri,  4 Dec 2026 09:21:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 247CC112DD0;
 Fri,  4 Dec 2026 09:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796375962; x=1827911962;
 h=content-transfer-encoding:date:message-id:from:to:cc:
 subject:references:in-reply-to:mime-version;
 bh=VZqzHwNPJ2LGT1lg6INdou08IemkwB8rinzeM59apSI=;
 b=SWLEQUGcce+8IabdySvytQ+mHP2bcgfRSeDUYzyjG/dxayZpgRlS5g9B
 qDl9LD7Mxuvuqk1TkVPkNlRKG9OfnXHwDMGBJiEeRHYnc6y7iLAA3/K6W
 eSLaFs/Pb2e5iidM0Hk4V8zHzSbtWYxKj+7wWWr1mY8BIVU/zHn0SJQ8G
 +brnF/Jbjm5pKV0Bapf/a0GgWkxuh6ocdUIY4My2vTyrxM+ntJDe21ZCT
 ws5Mx244SNawpQlj+ptcUNwEdXrw4gre0PyfWc0N8F+/RauYoKwnUkcnx
 By4wMBjMz1Aes9fZq7aRM919TnfO4w8Zug4QCjrbscU8gPoFNiwKyzBu+ w==;
X-CSE-ConnectionGUID: r9oQ8BJIQ5GQL9ELK+ejBg==
X-CSE-MsgGUID: Wgiz5XNuSEGi5YNBh4miKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="109466"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="109466"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:18:20 -0800
X-CSE-ConnectionGUID: P+TCT0EyQlO2McbM4NIWOQ==
X-CSE-MsgGUID: 9rERiqgyTAy5yOAQrzO+2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="16008970"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:18:21 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 01:18:19 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 01:18:19 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.20) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 01:18:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XaQVlFdOlFmtmr3zC7lGFTn9PH0XRpkAvQzdHca513ddLFEOZ48o0URfce0UhrIsc6S7SHBNnhMypukmYRhRVIjsTJ80BdoN8QBaWOewA/vMroWq+CGXTCjNFJ2JARFAt0JOki9veYwY+dL+nwBO/WG6vKuPNYs7AbttZJn4No4ES5G/lFBknrXwCuqvvdV6mhqjS0h7oCEh6QSlBQVBltAlPh6o+yP+UTFPTgX3wTGznvGgFusrWsSoMkyyFVo4sk2RaaD5TGBfoFSbYIUSrzYpJeIlwr1KDFv13pmuLppWuzyi/G76wRRY2K3paKCID/twbcJmPMG4Sh5c0dEw1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VZqzHwNPJ2LGT1lg6INdou08IemkwB8rinzeM59apSI=;
 b=tQcRnPlU5kaiskdfZY4xYdZhz6GHLO2wOsALALfMSUacLV2Egs+47A6PMZAV1JMZGw2jHkag4HQ6qn3RAzyrMNBf458LXdW8P0QUbkpm5REWwvVA+ufi0blp5F5AxaUZIfeAWj7TBwdwFP5I3A9Lh+gm2TMg4mMgehS0WvKu38sb+FWG7E5tPpvEcU5pb4GdbTUlp/Wk6JzwrUgMjFHR2Gv7pQUJMjPNWFTyO+imlcFK8R6l6dKy8B8I6Dd2ZfRy4xtw+yk/IOGcGFIcry5JpdGAXW/EdtQ8pzgWHUAvn04Uyu1YPnO81X0Cj2WbLIl1WM7wFF+AIs2w+Hm/6CRU1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by IA1PR11MB7753.namprd11.prod.outlook.com (2603:10b6:208:421::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 09:18:17 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:18:17 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 10:18:20 +0100
Message-Id: <DNBU3ZWVAYIW.1H7FEAGDDJR6V@intel.com>
From: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
To: Gil Dekel <gildekel@google.com>, <igt-dev@lists.freedesktop.org>
CC: Swati Sharma <swati2.sharma@intel.com>, Karthik B S
 <karthik.b.s@intel.com>, Jani Nikula <jani.nikula@intel.com>, "Kamil
 Konieczny" <kamil.konieczny@linux.intel.com>, Mark Yacoub
 <markyacoub@google.com>, igt-dev <igt-dev-bounces@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t] tests/kms_hdr: Use /dev/kmsg in invalid-hdr
X-Mailer: aerc 0.22.0
References: <20261124194438.314352-1-gildekel@google.com>
In-Reply-To: <20261124194438.314352-1-gildekel@google.com>
X-ClientProxiedBy: WA3PEPF00000512.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::666) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|IA1PR11MB7753:EE_
X-MS-Office365-Filtering-Correlation-Id: 78fdfa54-4377-4904-c782-08df51e787d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|6133799003|3023799007|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|5023799004|11063799006|10067099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info: KgPOiZqdgJVu79rlux2ehstyZZUytp1N+v/Zujr/Fc5snki+2NCtOyiaZBBTyMKoSMpypebUv3vYMG9Zt3yaTWDlXzcU/Su+QEY3pk+rosCTCT9iWPsv4m1ucdSVDOT2JF2FfzUYcvMG8Td2txq4BoIIF3Ayn6Ngrjym0EDtgQ1BfYsFAhqLpFZiFjdEEQyfMX4ESVEga7vkXbZcqV++k630oAns4mCuj8QCICm+OoFLYRNFNQ8b7HYkyGCTLnfLOfy3si6lacnMAUP/4iRts1DfkGbPotJmpV9fcN8oT61QyfE2I44BYSk5PMLyVGs31U3igv/EaA4PJeiM5C5ZLfiaSXx43k2NBazqX9k/pxS3+ehbjbhUjQyEOFdfW2PVqrMgy7YMKjVb7TF63HxcwWeXxJI21q6XufC7NdhJvLuuD8CYpoxUd0dRU5N/NQAYr8zsIiNS7WOHmNDHvlbXQ8ldDZvX8Gghvw0OTJTG/Hf67W3rMNC0JQRILqe3GKduGDaptiTbJuYgGjqtKWXyQA3mCB6jNJiWYztsd00noNxqStIh+ghAUT1wMmhssAdyz5xXaIeYGIa/30/RqWID39Ql0IP+ds5S9bz/YzgFSMKQBTD5XyotbO5y3u4zo9s+Won48yaj4xIm4O6bNbQZM4qH5r2gzTJWoS+/IalMxI4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(6133799003)(3023799007)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(5023799004)(11063799006)(10067099003)(261102123227099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NnpHN2YvOHNrdWJXWFV6ZjJ0WjNTc1llRkpveElOM0F2Y2xOUmtiSVZMUlox?=
 =?utf-8?B?d3FYaFJlZm90NncwcUQ0WmRncStZSXRFT2lmZFNxYUFLc2F1OVVFREpRWGhT?=
 =?utf-8?B?dWU0R0tGVzN0M0pjS25Ld3ZuS1NycGliUU9oeElIVkowSTFLK1NVY2RiQm9r?=
 =?utf-8?B?ZjN5TlloSzNydlNBVHRsS2pDaFZGZU9tK2tKVGkvNm5yd2FxdVY5VTdOV216?=
 =?utf-8?B?MUI3NXBGb1FDT2J1a1l4YVBVN2hwVUlXVmJONjlDOVdtSUtvaHpvaDhWT2Fz?=
 =?utf-8?B?Tm9NcStQL09yVTNJUUo0cDNDS1NKRHh5TTZBU2RBR1lobjdybHFkR0k0YkZv?=
 =?utf-8?B?Rk9OZ2QrZUlJclBDcW45em91a3EzaVl5S1pFRWpOa21vdnNNZ2dML1BxWmk3?=
 =?utf-8?B?ZXcvVnNQb2k2c1RTem9GL3FOMmJtc01NTDZZSHZPUEFScDIvbEIvaFlvSjh4?=
 =?utf-8?B?Vlowall6MGpENXZGNDlYNmpDOVRSVllQbHdXVVhoemxvalRralpxczRGZWR1?=
 =?utf-8?B?UHFWNlNaVklESHFXWW9Vd0U0ZmVKSWxYRC9SbFdFY3hFV05JeVRIZ1l4elZ4?=
 =?utf-8?B?Z0x1WVdDL3J5TjlzYXloMEZYQXQ1TnVCREVGd3dTRzI1MklBemJhaVl3T2pD?=
 =?utf-8?B?RG1xNkR4cVlCUHcyakJhelpNM3JsUHlTVkJKbTRuUXRaSEFraVlscVA5Z2ho?=
 =?utf-8?B?dkVWSTJRYi96bDUzdmFFeHhZSWZjeWFydk0xSmVSM215M3BBN3FUWGZ1TDlJ?=
 =?utf-8?B?Mm9LczM2TklDU05vYVN3eW8rQ0ZJai83bE5ZU0J0aXJnMzlUMUpCVWpid3hi?=
 =?utf-8?B?TThNMnZFU25KQlRXcUxaQkVWZHBvS2JwQy9GbmRzRjVOWUhZRzBPd2t6WmUx?=
 =?utf-8?B?TXBRNElDeG9xNzdHWk9JbkRHTEpJbjFoUER0RGRSR3gxYXhDSUhzM2Q3WHRP?=
 =?utf-8?B?YkNaYVZkV2JsMURrNCtuUXpmS1FyV2hJMy9zcHQ0S1lLeWlEVndvYTNScldJ?=
 =?utf-8?B?VXZHVGh6aVZpejlxZFM4Nlpqc2pha0FUY0dlcUZRdGdwcmtyRlRtVHQ5SEFB?=
 =?utf-8?B?UXFuOEt4VlNXVnV2dWs3VkE5b1RnYk51b3lyTzZpM21jY0lMV3c4OC9odFg5?=
 =?utf-8?B?REhzYUJZSk5GT2RURnB1eldGNWtNYTk5SW5KS3NFWlFNZTE5NVMzdEZaTVJM?=
 =?utf-8?B?SHMxZUFBZ0l2Rlh0azdkRXdpa1FJUHVNTVVuQXgrYmNRZXBORFRlMnZGRVVT?=
 =?utf-8?B?Rlhpdzg4bjV0cHQvcjBobXFiNnI0N3MrWldmZEtLVlhJTll2OTFLcWpJTUJB?=
 =?utf-8?B?R0dBS1lHMzRMampmS2FOM2ZXcnlKelRjV05jUmlzMzJzOGNMcm02cHZQa0hJ?=
 =?utf-8?B?M2VTZmpGeHdpWTdGNmF6ejdTaU9PN1NTdWdZL2orRSt6RTRuQ1ZwRU5sME5X?=
 =?utf-8?B?V29hVkkvTU5obUl2dTl3TzBTSmNvWUxaS0tTNVhRTFhyUlZKV2xlVm05YWQ5?=
 =?utf-8?B?S0JtZHBHalRZci9IOStSWUtnd201QXFOWGhIdmo3WTNaa2FLQXowTllXL294?=
 =?utf-8?B?MzhyTnhjWXk1dzFEbVlMSGtHLy9hcDJ3NFhxd1poM3ZlVHJSSk1JNUxEN1NJ?=
 =?utf-8?B?c2FOREtJL052dm9rK1BpUFZRU09WTXJXWUFsdnV3bzBGRFhBeG1ZRVV6Zno2?=
 =?utf-8?B?bEFNUDVuYmpQQ0kzNExUTkJycEZ0MnZJUnRTUVlKOVFxR1Rhc2JGc3BJZ2pX?=
 =?utf-8?B?am1iR0hDT3l4aXhIK3IxY1pSaHp0ZHR2R3VQUjlvQ1k1QkwweTQrbng5UlE2?=
 =?utf-8?B?Mk9qRUdQVm0raERYTEVraTcwNzlsL3N5OXh1SjlkTnA1cXVkSGRjSEJYUVli?=
 =?utf-8?B?bkVYZjZqM2hJTUE0bzM1d3BUTFI2YWYxSGJubGpPQ0k1SnlRS0RtUSt4Z2t2?=
 =?utf-8?B?Mmp1NHdEdXdNSmNhQnUvRzFtQmowUXdQRWdBc2ZqVUJwWWJrUGMrZlpyaE1J?=
 =?utf-8?B?cjZlU2YyTmdSajR4ZHJVNUhIbFU2cE11YVR5bS8yZkl6alRDRFdhbVlGdWox?=
 =?utf-8?B?eUw4d2hoYkg3emRFUmRydTFvTXIvSk45bFBWaDQva3cxQk9nNHdDNmcvQzhW?=
 =?utf-8?B?cHBRWkIvR0w5NGRyN1B2NUl6Qm1tREI0RFNrcHFTTXh1Y2FQUWtzUi9ucGI0?=
 =?utf-8?B?TDNhMlFYeVVCTEpHZUlBc1p5UXdiVTlKZDJldU1QZ1JSU1NyZmdPVGhNVnZi?=
 =?utf-8?B?WDBUUEd6TXh6R2R3eWJPTEZmM2grMUNXREdPdmozQUdvbzNvYytTTjNnZVNF?=
 =?utf-8?B?WVVKczBkT011aXEwTmhrY0JaeWRyeFNzVkdjdlJTNUdpUlBuSHhyN1RDbVl5?=
 =?utf-8?Q?EfFAwHS3AIqer78Q=3D?=
X-Exchange-RoutingPolicyChecked: TwRDqozhMscl+JUG0UbZglNeAxhFS76kFmGohk/KHJ33DcOvtM2PgPZHDCzICalVv8rKJZMZz8iMuYYflkS9lJzmc5bT1tm9iI/2Aj7z905D85rvxZFExgh/A+kvpDHE24dnCVD5SGXvFKmV/ctsVIUuOLKY5DM3Z2OBlYL0F2c/rsxA1a7+M5VDpnZChIdXE52UXTPl2VlvLg+Mnr/xxBJKRyDd8LtSNUc4pgiL22qA3zAMAugjMaCR8vO3eG+jD+WgKvLthsupTUK2sYF12QH98P0SHfOPTBvfoeJbEGXimPzp7Hv+b6769XTgHc/2vd8RxeO7EvHtQLQmE6T5tg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 78fdfa54-4377-4904-c782-08df51e787d0
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:18:16.8767 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: go6Rr7/eTiI6bgjqPweWnSPfBfDM9EoI4PlOl9A9W/ReMcoeEOhAQT/+4c3JsLwO1K+gxD91cICuzLMQMNQzs0V4l3ydGSZhATfFpV+4DjM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7753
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gil,

On Tue Nov 24, 2026 at 8:44 PM CET, Gil Dekel wrote:
> invalid-hdr checks that the kernel rejected the EOTF by running
> system("dmesg|tail -n 1000|grep -E \"Unknown EOTF [0-9]+\""). That grep
> also matches "Unknown EOTF" lines left in the ring buffer by earlier
> format iterations, the preceding TEST_ONLY check, or other outputs, so
> it can pass when the commit under test logged nothing; conversely,
> verbose DRM_UT_KMS modeset logs after infoframe setup can push the line
> past tail -n 1000. It also requires sh, dmesg, tail, and grep on the
> target.
>
> Open /dev/kmsg with O_NONBLOCK and seek to SEEK_END right before the
> HDR metadata commit (skipping if /dev/kmsg is inaccessible). After the
> commit, read records until EAGAIN, continue past EPIPE if older records
> were overwritten, and assert that a record logged during this commit
> contains "Unknown EOTF <n>".
>
> Cc: Swati Sharma <swati2.sharma@intel.com>
> Cc: Karthik B S <karthik.b.s@intel.com>
> Cc: Jani Nikula <jani.nikula@intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Mark Yacoub <markyacoub@google.com>
> Assisted-by: Claude:claude-fable-5.2
> Signed-off-by: Gil Dekel <gildekel@google.com>
> ---
>
pushed to branch master at drm / igt-gpu-tools=20

--=20
Best regards,
Sebastian

