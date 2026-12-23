Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59EA606A31A
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 18:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O9tLmvL6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C62310E79A;
	Wed, 23 Dec 2026 18:19:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 110C310FD76
 for <igt-dev@lists.freedesktop.org>; Wed, 23 Dec 2026 18:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798049893; x=1829585893;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=llpINl40IhXOTUTrudDPEGVdG7ayOsd6UvvMiWZaWY0=;
 b=O9tLmvL6sM4Ml5ZqgNG7S+nKfmyLnl3SG+pyUpsvDwgL61BgijUBrj3i
 hHi7Tggz9luMxt8O3hpArgQT8JEB6E1UBVBLcE1D3bXQLwP5tiGbGRNvR
 1M6gMsJyx626diBvq3HGBIne7Hz1JgGqk5hwtpv063dMCMIKBVcpWW/4d
 hUklt94qY6dywkkUdvBmJjcQOIv6WBa5ybtRGyxZpM8R2h+iGtR6PSpjN
 xOU4yokaugZ9rpYcygR2byyEf3g6yP/ZITjpOWARFw2UlpMeeAL1XLav7
 biYIY6KDSpkZdHUvDZFI5Ca2yFmYKEpNY8JjxCDsq8+JBt0vLg2cRJDv6 A==;
X-CSE-ConnectionGUID: 9Axb4+MNS6qcNlnJRPIdyw==
X-CSE-MsgGUID: 4CE9SgztTdy61QVKm/1nqg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7189448"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7189448"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 10:18:13 -0800
X-CSE-ConnectionGUID: 7gl8hDxRRy6tSaSOd0K2Sg==
X-CSE-MsgGUID: g1DdN1jcRtSyw+yjpSi4XA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="17130367"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 10:18:13 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 10:18:12 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 10:18:12 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.26) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 10:18:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zGl8/GTifco9L8pGVM9uSndrIK2Yt/4PRZax+8PUibbQVZyQutbqjma0oaruTKGO2OV7+hIFuxW9rEMR0iDrmzZ15LGgwzljja0lF74SoA/KoW2OS1mSbyoZdInnDG+d/uQtHnHyv3OxNaH26gT3DWEyWo8f13L4wOhg85AEflJG9bKJVwvUr8rTcXwySFaIt2iJb8TNNnBd6ZX1MIK/LAAifNKg3vYgSJ9LTlCIQqoJcQNi6nfg74ijXE1kyNsQKQAf09FKgZMPR9jqOhdaa/PplOs4OjiYbUAZQS+/ghjGnt4xqe6mYlqDTQlb3JqYrgMRrChrpyM6WQcR1ndwZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=llpINl40IhXOTUTrudDPEGVdG7ayOsd6UvvMiWZaWY0=;
 b=VpDTA2lRq4RIgc07dOTCblGZxeMVCL4AFOH8FAVMv1DylNcWYxSlDTnzcO/KFwm5QhD2KHgSkJGoNneeH6/mf2F4BmwZ9NYAWBCekLKpwvX1vmddn3PJS/Nz2ep9v8+yRSqmW4HBc08ZeUFpD8XAne+imDtFyKJl0/PT0gTrsnvF1SitJPyE8Hw0ByjNyrYK5ji4RYKYz500sJRteiuBmNs/4zfskfxxbZ2N8xE52Fgpz7QcuDWHWUSmAAybpa9qBzjT6wYlGp6V0jAO39Kgdw+ZyXSUPsY0438AWeap2WMvUCQ0cGF3u2NnavL4AxWyzP+ksh3hcq3LxIf+3Dl+Hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6) by CH3PR11MB7389.namprd11.prod.outlook.com
 (2603:10b6:610:14d::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 18:18:09 +0000
Received: from LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263]) by LV2PR11MB155101.namprd11.prod.outlook.com
 ([fe80::4f5c:66d9:5ed2:d263%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 18:18:09 +0000
Message-ID: <0e97b58b-f5ee-4036-a887-10e5be9fb681@intel.com>
Date: Wed, 23 Dec 2026 23:48:00 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/4] Validate CPER record headers captured via tracefs
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0166.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ba::9) To LV2PR11MB155101.namprd11.prod.outlook.com
 (2603:10b6:408:417::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB155101:EE_|CH3PR11MB7389:EE_
X-MS-Office365-Filtering-Correlation-Id: b42e6b96-5376-4a91-71ae-08df612118e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|6133799003|22082099003|10067099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|261022075727099003|261028144727099003|261026140227099003|261022115727099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: /zuZPjmm5Q95LjmeWrOz6dSPu3OLdD6iZK9az6L1Sxj/tG+3HjCyWWqVe0a+dF/0UMus5NZzsUiAngD/DLJ8qH2IllAQIW3v//1ZAzC3RUhLJRYTucuKVVpKf72ZWjeWzdbAHEHHFUXC8y6/qfDtafdZDgz0TRlht8IwuoMvMq/lO7M4z0Nzrd53MMRN1R4y+5wJahoFndThvAAVfmOgjWFkfAbcGujvcoC0j3I2tRERc/Mh3e79M15+74Dyvf+yTffYEYxJdtLYKt2XCOROAmhOWHQxKBWCrAzQa3zZHZ51qSV7jJ3QxPUuvxcmSHyT66AbCAvOMn8N8bCv6mHh7O1kMNxJwg2oq8LeaFIyp+2lg4XdWg0hdZN9tPXjspCWkUqlD7xdeG5QTpXXexZVJ7F7n7nsNf/VYax09/KuA4lJtsbZoUKTCuYRU3LzjohSSUSmrIp8sxyRPB8BePKyikqVfn1xQ1tkYJAGpILhqGnGhM/iHaZ/fRDlCdkFIoICYUIEyQPCKxwGnQuE7IxI1gf6g3D3L0PoIqCC5EyACa4tQTF76UQwI/122Kvt0/HLuUNdBQ5I+B3rig59JACRkuw8wX6JahqjhByJX5KWC3q2H/vOWRmIgsqCB+Q3x0CzdP0rArxXyvHCQwQhx0b17KgGNQf5oppK727DNxZGsyo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB155101.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(6133799003)(22082099003)(10067099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022115727099003)(261022105027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QjAvVEV3bW4rTnNhaHhsVWNwYStlSnYybm51MnpPUXpwYnlPWTI1TFVLR3px?=
 =?utf-8?B?TWRlZVdoWVlOZ3pDcGl6Y0c1YXhwQ2NuT0d1V2VsWVNtVjhxcktJeGNXdzBN?=
 =?utf-8?B?cUtRUVFBS3pDQjVhSXVsMStnTFNwcDF0dlVRS1hPSm5QNmlnenJNQkltUVly?=
 =?utf-8?B?eHFVbWxIQU51YjNJdkp1Y2VGOStFd01BL2pENi9xSUl6Smg4Tys1MDRvWkhO?=
 =?utf-8?B?OXRsYkg0OUNqbGNMa0VlbmplWmoyUG1QVWFodlVuZTdPWGRUVllEZHlmeDY3?=
 =?utf-8?B?eTZ2UzNueHl2L2drYkZwdjM0OUVnd1BZVFB2TWQvNnF2M0E2T3Y0Z1lrZnY1?=
 =?utf-8?B?TzNXTko4Ky9oTXNwT0sxdzF3UVZZUHBkNGFNZDlYU1hBNktsWXFzYjdvTVJJ?=
 =?utf-8?B?ZW0relVHTXZPODJ0MG43WDhSUlFqa0VkZFhkSldLeDk5UzVVM3E2Mm8vWHYv?=
 =?utf-8?B?QlBVZC81eWFiNTJ1K2l6YlExWU1pNHlDc2E3SDQrTXZCUzdiME80cnpDdVRN?=
 =?utf-8?B?c0Y2d0R4MzZ3ejd4OHpFYldjN2JnV0FhUVREVWlnNUtyUWFnQXE1WHV4MEhv?=
 =?utf-8?B?eEdUQ0R3WFFxZVE5V1dWa2pNUmFUL0ZEUGQ4UDdsVXNManhDZXVmQ0JPcURC?=
 =?utf-8?B?bm1hZmZ6WktaQ0todHVlKzA5SjAvV3pUTC9MWlJWZzRDaVBUUlFucGREc2J2?=
 =?utf-8?B?T3BkbDRyL1l3Mk9RRm5Rb0dqMVQ1anFIVElpcHUvRDVlR2xULzVQdGVma082?=
 =?utf-8?B?bHBhYjNYdkRXZzlicDhNNUUxV2ppYVVrQzZ5SFF5YmFKL21vUUVETjM4OThq?=
 =?utf-8?B?YXRBWGtVempZTEIwRElyU2UreUhzM0p1MkIxWlp5UDAvdFlOWm5KQnY4NFpB?=
 =?utf-8?B?SG9VZTFDY0QyZHhsb3VnM2dHNEh5Q25JZCtqTzN1Uk8yZzdyWTRoc0t5bG51?=
 =?utf-8?B?a2dpMHdLdW9NWWdUZGViTGkyM3Nacm1EVzBhSWJPZzd1RkZ6cjIyRHc0Uk80?=
 =?utf-8?B?azBkUlBhZWExVXRWcDl3YVlxOThNY05ORjhKRnZHa3hIVGVBNGJUL2QrUCt2?=
 =?utf-8?B?MzVFRW1JOUNveE1GWWU4UTBMQTd2ZjZuYnBzZXN0akFmdWFSbC9vSDZvRVAy?=
 =?utf-8?B?VGtoTzRWR2RqMThKOFprL1YyOFhxbi9WUXQzZFVaT0VhZExNUXcvei9QSFBt?=
 =?utf-8?B?SHVtRnFhNVRuQXRoQWZqTjhVZXFqN2I5eFRkM1dzamhmTlpNTUx2dmhSZWNL?=
 =?utf-8?B?dkV0NHhLVzUwVEdKVGllSVBJdUk3TTluRDVVNzU4WTE1NXlDdkQycEtrdnpo?=
 =?utf-8?B?dGRHSytyVFRiTXFCai9aUk9GVDErcG96SDhxc0hlVlVvYXlSbS9DV3FVaWM2?=
 =?utf-8?B?eGdmem5HV0YySEhGK20rajVnd0Z3QTlBbDFJN1Evd1k0dld5VEl1MkZEN0pY?=
 =?utf-8?B?ZmJ3bmpRYUdwc0R2MUJjTE9OeHlISkpudHJWYW83Y3hOeG5QeVhwbWhrYWJ0?=
 =?utf-8?B?czYwditkaTlSS2xZZnVvQ2l3OEFNZGp1cW9zazU3VGVBUm9ZanVWdUs5ejls?=
 =?utf-8?B?ckxQY2JaSDRUWGFjSVA0YXZsaTg5ZzdDSVMwKzAybFhEMFdpNmZJQ3dMUnR6?=
 =?utf-8?B?QllDOXl4L01oOHZ1STRvYUQzSzVVR2t6MThkVHNBMEJpelBtc3RqUUpVbTY4?=
 =?utf-8?B?MzQwMDNrdDNVeDNlSkZRVjcwV1dnK25URDNoSzdMdUs4bW0wbVlGNmcyRldl?=
 =?utf-8?B?ZVJnSnY1SmovalArSWhnK1JmOWdSV2JOZTZka3N4Z3RHaHhMTmZlWjNmVmhT?=
 =?utf-8?B?bjFVWEhKRS92ZVpRang4SnVSaEEzOWh4N1FCa29sUWxWYmJ3TnpuQm1ZUlZB?=
 =?utf-8?B?L3JJNEY4dnpLYWEyN0taWmc1Z2FzbEV1K2NPaVBYSmpqaDlITmhMNFZFdWtX?=
 =?utf-8?B?akpOTjlVLzkwcEwrMUJTOXR2ZHJsdG9jblhyRGZkcFptUUNLQWFWYTF5clda?=
 =?utf-8?B?TnNjWEQxaS9EV0JsMCt6b2grVjY3Y1NGd1RIdWFhNVdxNTE2cXhvWDFmZHpN?=
 =?utf-8?B?cEJHZXVZaTgzTlNHc3k2N3dDcjR2THFjK2hIWm84ZWg1YVpvVHdDNnlWMFVl?=
 =?utf-8?B?WFlWM3NnV2NLcUVnZzcrVkdwOWtxVW5kN3pJSk9DSHNDNDhPaG0rWjBmT3Ax?=
 =?utf-8?B?WUxTcEpGMkhiZnpnZnlpTzY5OTBQY2UxcG1Kcmx1UGdOTkdXa0ZtUlU2cCtU?=
 =?utf-8?B?SEdnbWwxZmxFVG9TSHJEM0tzQldQZHBndERnMkF4MFIxa2pQYndpM3BaYVNP?=
 =?utf-8?B?VXBZeXhhQmhXZDNWNmpDdlh1aytmVzVVUlU3KzhFR3RxRGpCeFJ3VHNrNFpP?=
 =?utf-8?Q?VrkVvLBxDhzM8nzs=3D?=
X-Exchange-RoutingPolicyChecked: Jf/YRcjYR3Q2KjEpnkfkwdBM8HSSU7CqVnw6caEubnwUAzX3EoyGhf9IWNfVnLpck9aaV1p6WV4gWGat1HAzbNGVKMtngjIIRHs+FhmuHYQfvVojTwzQpYhGtZhStU28g8eYww+vwXFUvxeW2rKJiw/eY3fO8I4dNllvZGaSgi4fjLdLpn0K0PGv36wYRBLne+XT90uCNyRJTn0zez+SWg8EBybEJ3b4ajZvkBDGj5cfDzr5Dxs3HxOjdUZr7GvjfTMxLqCE6WNMestTUr8N/TiTbPKOlTWz1+pgVpcBfxWasxchnkulLDWIJmXwxZ6Uxf2D0Hp8z6Gjo0p3vAeMHA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b42e6b96-5376-4a91-71ae-08df612118e2
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB155101.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 18:18:09.2378 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CfKqKeFa+6SNXWZGI4Wa3mgi2M00ukgAJOpGSZr5q1x/Ghd174am+u8jqyNpohND0odcfVTrKmzrBRQlwoT07w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7389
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 23-12-2026 14:58, Ravi Kishore Koppuravuri wrote:
> This series adds verification of CPER record headers by consuming the
> xe_error_cper trace event exposed through tracefs.
>
> It verifies the existence of trace events, sysfs entries and supports
> enable/disable control of the trace. It then captures and parses the
> trace event generated by querying the get_error_counter netlink API.
>
> It validates key fields in the CPER Record Header, CPER Section Descriptor,
> Intel Public Error Header and Intel Private Error Info.
>
> The tracefs-dependent tests are skipped when the xe_error_cper event is unavailable.
>
> V5:
>    - Moved the CPER tests from xe_err_injection.c to xe_ras.c (Soham)
>    - Added write_attr() and read_attr() helpers for the tracefs/sysfs attribute accesses (Soham)
>    - Saved the original event and cper_on_query values and restored them through an exit handler (Soham)
>    - parse_cper_event_field() returns a pointer into the line and takes an optional val_len, removing the static buffer (Soham)
>    - Added byte_arr_get_le() as a helper for byte_arr_get_u16le() and byte_arr_get_u32le() (Soham)
>    - Made libnl optional for xe_ras: libnl detection in meson.build now comes before its use and sets HAVE_LIBNL in config.h (Soham)
>    - Added get_counter() to xe_ras.c, and a guard in get_cper_raw_bytes() that checks libnl availability (Soham)
>    - Cosmetic changes (Soham)
> V4:
>    - Match the whole key instead of a partial match in parse_cper_event_field() (Soham)
>    - Replace functionality to read individual bytes from hexbuf with byte array helpers
>      to convert the hex string to a uint8_t array, and add byte_arr_get_u16le() and
>      byte_arr_get_u32le() helpers to read from it (Soham)
>    - Move the common CPER record capture functionality out of the
>      subtests into a get_cper_raw_bytes() helper (Soham)
>    - Release acquired resources on error paths before asserting on failure (Soham)
>    - Add assert_attr_value() and get_cper_on_query_path() helpers to avoid duplicated code (Soham)
>    - Replace magic numbers with macros and align all assert messages to a common pattern (Soham)
>    - Cosmetic changes (Soham, Kamil)
> V3:
>    - Rebased to align with latest upstream changes of DRM RAS framework
>    - Introduced configuring cper_on_query sysfs entry for CPER records
>    - Separated get_error_counter() from wait_cper_event() to make tracing more modular
>    - Added start_cper_tracing() and stop_cper_tracing() helpers to manage CPER tracing lifecycle
> V2:
>    - Added support to validate CPER section descriptor fields
> V1:
>    - Introduced CPER tracefs event format validation, and CPER record header validation
>
> Ravi Kishore Koppuravuri (4):
>    tests/intel/xe_ras: add CPER tracefs event format validation
>    tests/intel/xe_ras: add CPER trace event helpers
>    tests/intel/xe_ras: add CPER record header validation
>    tests/intel/xe_ras: add CPER section descriptor validation
>
>   meson.build           |  11 +-
>   tests/intel/xe_cper.h |  64 ++++
>   tests/intel/xe_ras.c  | 873 ++++++++++++++++++++++++++++++++++++++++++
>   3 files changed, 944 insertions(+), 4 deletions(-)
>   create mode 100644 tests/intel/xe_cper.h
Rebase the patch series.

Regards,
Soham
>
