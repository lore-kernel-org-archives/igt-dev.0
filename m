Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FFD606A33B
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 09:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hm38Odzj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CD031134F5;
	Fri, 18 Dec 2026 09:11:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCBD51134F5
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 09:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797585015; x=1829121015;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=inuYPS7I7FEjD3DJlxoClTBhuujRfWeWrOFQ31Pc3vc=;
 b=hm38OdzjnjVf0pByhLpHAuJ6vesJKPRLhcTs1jLFkE7eYyp7X2hg14FW
 aRkG7VK1FmE9I1dFbIXdMD/jxzw27BOQTnI53rVcox7raGcwwCZWY6Tpb
 U4NU/YJh68jf8N3tAy7U9TjH86rxi6VrnYpp07eWJJIiAxOMt5BBKe1VS
 JkXFszUAB/HSPWIn+OlP4WnD6RoaJdDg1SVVorVXJYuEd4qJtPmWgU5J4
 mO2HVPq2B6Qt61kX52Pko8KIjw4QkhkyKA0nAiDQXaDxgbs6Hjgyb2/Wp
 ac9eeBjI5QR92v3hC42HXMhj/jVLTXB9H87J+DDMlWK1ZmZRY7CRxKHt0 w==;
X-CSE-ConnectionGUID: RjqU3sljT4GhmCL8U+dzMQ==
X-CSE-MsgGUID: zI4Wwe+rS7WtW5E3MjiFNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6694043"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6694043"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:10:14 -0800
X-CSE-ConnectionGUID: ebe6ZVkDT9So/ai+0clYqw==
X-CSE-MsgGUID: XUwWsiCvQjOBk6nqfMU16Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18229998"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:10:14 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 01:10:14 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 01:10:14 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.43) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 01:10:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lyb+eflUGlVUCJbPIFeRJLUr9I7cwZNQbPlm50jVq1jusOgBxIEc8z/JIXiM2IbuJ2HJjMqGOtI34Q3ZpMyZhipPgAkvDuF4KCKJmlFdHRvFhzqSwEYFdpl4HzFibiGVymxKpoyd1Ky6cHJuW1hlCL1GHDCoqYeRYoIS7SM+kKFffP+W7253KJ2i7/974HUbAhtlCwPHRL+g0arNcO79ueRgnHj/zvRaI/2/YcVH8gYSZM7j/pZKoiSnnXuSOPBY/YBSni6/wxIdta26HPJswkVKjbyEAL2kiFA0djB0KodC0YaZxUgLJuXoha5+OkOyTUckRnMwGs1pMmMc6aTn6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=inuYPS7I7FEjD3DJlxoClTBhuujRfWeWrOFQ31Pc3vc=;
 b=wh403N+pYrr/HT7lYJVQ2/dkTsb7wWHogb7miJTOdreeihCX61WImS+zKKmGDagrMR0p0tD+gREyGDpwgJYZFa0v7Y1DcaConjGAFkJUQ2Nt4azp0i62kZ/Njpfqb038pRYbwI1HtJpNGbCxQeABPOyHRblk3aEIrcxUKjKDEdf55yRhu0QrPItwFHwYoH7G8y499/UcdHpPRNHiNneh0R5S+2o3tKkbZLDzxPqwVzvvp0tdcbtA2IUJ3cBnmYxRbDgoi1NScc/CG86qx+WarDX27XAX2++ImThg8UBIDJn4Xhq9kWShNg5+xAzCjZ+OeXYjM1YLBmQDgAT0Pxv/JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7651.namprd11.prod.outlook.com (2603:10b6:8:149::8) by
 MW4PR11MB5871.namprd11.prod.outlook.com (2603:10b6:303:188::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 09:10:07 +0000
Received: from DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f]) by DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 09:10:00 +0000
Message-ID: <6c99dc93-f397-472b-aa9c-8dab34ad6d5f@intel.com>
Date: Fri, 18 Dec 2026 14:39:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t v5 01/11] lib/igt_drm_ras_nl: Add node and error
 counter listing
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>, "Gupta
 Anshuman" <anshuman.gupta@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
 <6c5d7dce8d424457143f3a68f655d7c2f74131cf.1796078753.git.rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Koppuravuri, Ravi Kishore" <ravi.kishore.koppuravuri@intel.com>
In-Reply-To: <6c5d7dce8d424457143f3a68f655d7c2f74131cf.1796078753.git.rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0082.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d8::12) To DS0PR11MB7651.namprd11.prod.outlook.com
 (2603:10b6:8:149::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7651:EE_|MW4PR11MB5871:EE_
X-MS-Office365-Filtering-Correlation-Id: b4821e76-d238-482e-ade3-08df5ce6b1a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|4143699003|6133799003|261009223027099003|22082099003|18002099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: EEtIiZuBYwoQbj8MnqD0KH4uKF1DWgYECdUnQUC8cVB+FZYpitJzpnh5tsWzHKKdWeK0kgRZSa7to+SeYsaJDgrColzMjwZp0bvCHXgBoE06Le7HbuZEZkSVYwmG5HB+rx+X7a6ZDGa4dkAjsw3i12PVGGGLMVlMHElZGLLrQNvJAG3TeXBw9aFMZE8BrHSj5GBi/7VfE/B4vgSLwUm+ANFW0vDOyRCqClIWqo8UkL5ho+4eICSsy0aOaszjBF2zK9Fb1QYPdIQiAsf3Rz+z16RDHOVWj/xb5nUoGUgfykcShOrN+K4q8HYP+KzbCEWxvinQ6U5kqTicpGHdJy6meXUdXLpQcPvmvgFgpaMCNT9S9pwCyDDAUM9qTgz/hMPETFUhe3RprUTjANxSUZlB0AQNzqcAeBPknwS/vAhfWBvZMW2XszcMamx0/wQUBxdTttxsLFaQ2cipTMw+lZ3UyXNOs4TGKvbaKOzRdchf1wN429FV0Lie3QBy0aFpyTd8C2ipuQ1NUPJHCe9k0/EQFDyyvvOU+u/Z18QOwMevh2mDPlIyELODHFEc08MNpUyZ4BREAX0J95DiesJS2UK1ZdYbOGpi5DKDnpXc7w5/ddXq06ijwc2BVoDQiqrgHhJ3yTLZ9LW9k/u433MM6Gi+NPoGjq9exGTGWAOg7z660Vo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7651.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OXp4a3JhMjZ5S0VIYmZhUnFjRDhHekh6S0k0dVZXcXVEbS9Sa3NJV0xNcURM?=
 =?utf-8?B?SGd4RnhWSnFPOXZFc1d4eDZKN29aK0xEbTkveWR0R1l1N3BLalJJZmtSOTJ5?=
 =?utf-8?B?bElIMk1DMTNENDBvUXZlZGxjUGs1cm5MRk5OMFd6WUFWN3lvWnIyUnFqU21Q?=
 =?utf-8?B?NWc0U3RTdXpBUjJMc2NLemRWTlptdzd3eUpsU053L25KRndoUWFiaE9LZkxG?=
 =?utf-8?B?TEFzekN4WVFpbzcydERSby90MllqMkRaNGdyaWF6MlFIQUlnVTNwdVFuTm1U?=
 =?utf-8?B?MEU3K3gzZ3dXRnlZd1c0UlJWNVYyN00vcFJzOE12ZFNvb3ArTyswbVg5WGZz?=
 =?utf-8?B?VkoxbE42R2h2SEtWYXg1dlFjSHAwR0xXaGphMkdwOTdHNi8xQUt4TnZ3MUhN?=
 =?utf-8?B?dmF6RVZZRk1wcm1FdE5qdE5DNlJaOGJjb09WWFhxSE5xNmhNclQ2TEMwUjd3?=
 =?utf-8?B?aU12YkNRWm5GU3JpM0UwbUtDM3hCclp4YWtZNHh3dzNNdjh1TERGRWlhNTVx?=
 =?utf-8?B?QXpBUDdrRldXYXg4bzJraS9ZbmNyWnFMZkkrbWE1OEh4R2t6aGY4M0hCUS9o?=
 =?utf-8?B?VXdUMEJoS2FXWkhvSDVoSE5LZXM0eEN3cjl5akJBenpSZk02VnNFK3VnNmdH?=
 =?utf-8?B?cHFZejl3elB4V3BPZlVtVnRON1J5NVBWaGNRSXhWVHZXRFVjZGxvbks2MUY2?=
 =?utf-8?B?Zi9RQ1NrNUUvM1N5RERIMFc4Q3drQ24vcXRZMDBpQnZVMi9OYTg2T0lIbkNV?=
 =?utf-8?B?YjJIeXIvdHlqOGRLMkpkSDQzYkJBWk10dHQzeUlPazlpcitDUXc5bXpiUW1n?=
 =?utf-8?B?OEpUbmxpVHIyVi85VVN2N1ZBNHlQMkRFdTdRVEw2QzE3UG9za2VSNitiblNE?=
 =?utf-8?B?MzBIK1NZY2hjUUtIQUtmUE9qQnJEVWRBSzJOZHA5MWFZc25Eb3p2d2tNa2ht?=
 =?utf-8?B?SUtlR2wzYytoblk3Q1p1SGFXNnNNSzgzeldCbWRaRnVMNm13TlUvYkxOajRx?=
 =?utf-8?B?Tm5wakFEdTkreVcxeTF5WENiRi9UdjluemQrWXJldmg5czBETkZMSHp6bzh2?=
 =?utf-8?B?V0x5cEkza0pKTGdSSWpTelBNQkxDbXRsVlFaa2RtRllOWng4bnQxZ2FwTXpK?=
 =?utf-8?B?WjJ4ZUx6WU8zRWJHT3ZGQytRYjdQQWl6cGM0NmZtSnkvZVhWMjhMV1h1aFJE?=
 =?utf-8?B?a0tIUExqa3BKemI0MlF3QzEwMmdXYkhGSVhndklwdDJTTXM0b21FRzY0S25C?=
 =?utf-8?B?b081WHpEb3IwdGdrYzRTVG5YbktLeXlkT2hQNGJRbG9uS05mWTVkZ1VXcjVu?=
 =?utf-8?B?WHJxa0JaM0FPWEQ5aklkcFkreU50bC9JS2xqUDFyTEFnNU9NVjFtQjBld0JT?=
 =?utf-8?B?V1ZsbGVpS09mQVJJWEpkNDNHb1h1MTFlOU4ySWxXck04NlAxWmt0cmdsZ0FW?=
 =?utf-8?B?U3dOanR3cnNVNkYxWHN0MWs1OVBDOHpGZ04rS3FrQ3h4c29qUUpBWWh1cm8x?=
 =?utf-8?B?UDdIT2VGSWZ5aGlTNllqZU5NZXRsdUZybGtOVTVmczlXc3V3aDNycWJiSHN0?=
 =?utf-8?B?Q2dTZGt1Z0llb1lzY2dJekVmTDJXcFg5dDk1aDRZR1lrMUY3bW1ZTUZ6M2p2?=
 =?utf-8?B?S0JTUmI5NXNFbTRtenF1NjVqZGdRYWFZZzJHUTFXK01sN1g3ZlpyWkZ3ZGJY?=
 =?utf-8?B?R1U3Nyt4SDBxL1VmRjZFQ0Mwc3FnZDVKemRLZlg5MURFVjI4M29GNEs1UDRN?=
 =?utf-8?B?QXd6ZlNFYjEvdUNsZlRBMEtzZVZRTjVLczlpbDJSN1NWWDlKdHdmMXhWbGdM?=
 =?utf-8?B?dkphdmFMS1BybDFuZkgyQmY5eWtuRnFtMDJIYjBMMDVvM2tXU0RsdXRkZVFQ?=
 =?utf-8?B?ckZyaEg1TlRnNEdlVWdPbFpNZjR6ZStzTjg2V0ZrR05sL2I0SFpETUlsN0ZJ?=
 =?utf-8?B?TDFOd0pCSzFtbjdTMFJwZUV0WVA5emlCWHVvNWE3SXpDaDNDQUh0aFpSYlBa?=
 =?utf-8?B?V3pZMGNkU1FKdEduVGZ3d3c0ak82NVJwOHN2amJqSUVsYXFLZVdoVCt3Y2lI?=
 =?utf-8?B?TytUc3Vzc3ByUFpEWHZUeFdpLzJWbC9PdnM5M3ZVek9xTDN0QWlqc21XWG4v?=
 =?utf-8?B?Vk1YSldja0x1UWpTcW90N0lGdDlsOVdUL1NiQ3RBN29JelRJRHRDZStQbHFR?=
 =?utf-8?B?WFhvellrZE5JejBnWnFVeTB1VzlHSlBybWREdExJdHlJZlU3eG1qV2FBbi96?=
 =?utf-8?B?RDRpVXkrS1hxNjlxRnlNRkJGT2J4RHNvdDgxQ1QrVDhPNVZDTUZoNXZWYTFy?=
 =?utf-8?B?VnlIWlBxWkxPNnAreXcyN2pKNjlJMzVSeXVMQ0crakIrRjhpa2RVNWRPYlBE?=
 =?utf-8?Q?MyFkvsCKVe7vQAUdzkEb9pH+nHabM9xg+OL6/?=
X-Exchange-RoutingPolicyChecked: EaI9wzbJ4N8MQvbuZD1QenZ/BiEkQEHWpo8pNGZ2Xos9Pp2QTmX07mUdc/qWbQetb6LiqO/+0yZhCv7mH7D0Owq9X+oujBpljBkjoxEQusFxkzGgyL3kaAU2ZvUGgVZcvMnuhOXp19oJn9S1ne3p0W+eVKZBzRXqQ1L6VzTJmL2iWJ/A3xZPxH/FxVOSrsmXebIqbBj2IEBA78YQi4hIMWTgMjy0d1NAkWPAImdRhgYg7lzuJ0eCetEmUO04ZiRrJf8cQ4oC0kR7vfLGl5a4CrPNNzwmom7sCEme/bAGB54ZH5/DH1DWXxrGY+l0+ReNEczB/9uUuk7jyguamEEJXg==
X-MS-Exchange-CrossTenant-Network-Message-Id: b4821e76-d238-482e-ade3-08df5ce6b1a6
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7651.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:10:00.4103 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MrX0X8BM2SDv/J5WQuxjRfLKWLARp2lolqj+yI8K5pj4ixnZzcitAFAmbVV2tA+bi0PH9oBhG7B7QDLvpyhY8DjW0oqDFjklRhQIf+s6BU/f8gtlUzPZuX2ygugN+p/k
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB5871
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rodrigo,

On 01-12-2026 06:43, Rodrigo Vivi wrote:
> Add igt_drm_ras_nl_list_nodes() and igt_drm_ras_nl_list_error_counters()
> on top of a common request helper that reads until the reply, the dump
> end or the ACK, and records whether the kernel flagged the dump as
> interrupted.
>
> Enable message peeking so dump messages larger than a page are not
> truncated.
>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   lib/igt_drm_ras_nl.c | 172 +++++++++++++++++++++++++++++++++++++++++++
>   lib/igt_drm_ras_nl.h |  39 ++++++++++
>   2 files changed, 211 insertions(+)
>
> diff --git a/lib/igt_drm_ras_nl.c b/lib/igt_drm_ras_nl.c
> index f7ee3e373..282648f55 100644
> --- a/lib/igt_drm_ras_nl.c
> +++ b/lib/igt_drm_ras_nl.c
> @@ -398,6 +398,7 @@ static void reset_drm_ras_nl_context(struct igt_drm_ras_nl_context *ctx)
>   	ctx->event_received = false;
>   	ctx->family_id = -1;
>   	ctx->subscribed_grp_id = -1;
> +	ctx->dump_interrupted = false;
>   }
>   
>   void igt_drm_ras_nl_cleanup(struct igt_drm_ras_nl_context *ctx)
> @@ -424,6 +425,8 @@ int igt_drm_ras_nl_init(struct igt_drm_ras_nl_context *ctx)
>   	if (!ctx->sock)
>   		return -ENOMEM;
>   
> +	nl_socket_enable_msg_peek(ctx->sock);
> +
>   	if (genl_connect(ctx->sock) < 0) {
>   		igt_warn("Failed to connect to Generic Netlink\n");
>   		igt_drm_ras_nl_cleanup(ctx);
> @@ -657,3 +660,172 @@ int igt_drm_ras_nl_wait_for_error_report_event(struct igt_drm_ras_nl_context *ct
>   
>   	return 0;
>   }
> +
> +struct request_state {
> +	struct igt_drm_ras_nl_context *ctx;
> +	bool done;
> +	int error;
> +};
> +
> +static int request_done_cb(struct nl_msg *msg, void *arg)
> +{
> +	struct nlmsghdr *nlh = nlmsg_hdr(msg);
> +	struct request_state *st = arg;
> +
> +	/* A dump that fails reports its errno in the NLMSG_DONE payload */
> +	if (nlh->nlmsg_type == NLMSG_DONE && nlmsg_datalen(nlh) >= sizeof(int))
> +		st->error = *(int *)nlmsg_data(nlh);
> +	st->done = true;
> +
> +	return NL_STOP;
> +}
> +
> +static int request_error_cb(struct sockaddr_nl *nla, struct nlmsgerr *err, void *arg)
> +{
> +	struct request_state *st = arg;
> +
> +	st->error = err->error;
> +	st->done = true;
> +
> +	return NL_STOP;
> +}
> +
> +static int request_dump_intr_cb(struct nl_msg *msg, void *arg)
> +{
> +	struct request_state *st = arg;
> +
> +	st->ctx->dump_interrupted = true;
> +
> +	return NL_OK;
> +}
> +
> +/* Send @cmd and feed each reply to @parse until the reply, dump or ACK completes */
> +static int request(struct igt_drm_ras_nl_context *ctx, uint8_t cmd, int flags,
> +		   int node_attr, uint32_t node_id, nl_recvmsg_msg_cb_t parse, void *arg)
> +{
> +	struct request_state st = { .ctx = ctx };
> +	struct nl_msg *msg;
> +	struct nl_cb *cb;
> +	int ret;
> +
> +	if (!ctx || !ctx->sock || ctx->family_id < 0)
> +		return -EINVAL;
> +
> +	msg = nlmsg_alloc();
> +	cb = nl_cb_alloc(NL_CB_DEFAULT);
> +	if (!msg || !cb ||
> +	    !genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, ctx->family_id, 0,
> +			 flags | NLM_F_ACK, cmd, DRM_RAS_FAMILY_VERSION) ||
> +	    (node_attr && nla_put_u32(msg, node_attr, node_id))) {
> +		ret = -ENOMEM;
> +		goto out;
> +	}
> +
> +	nl_cb_set(cb, NL_CB_VALID, NL_CB_CUSTOM, parse, arg);
> +	nl_cb_set(cb, NL_CB_FINISH, NL_CB_CUSTOM, request_done_cb, &st);
> +	nl_cb_set(cb, NL_CB_ACK, NL_CB_CUSTOM, request_done_cb, &st);
> +	nl_cb_set(cb, NL_CB_DUMP_INTR, NL_CB_CUSTOM, request_dump_intr_cb, &st);
can return values be handled for all nl_cb_set() and nl_cb_err()
> +	nl_cb_err(cb, NL_CB_CUSTOM, request_error_cb, &st);
> +
> +	ctx->dump_interrupted = false;
> +
> +	ret = nl_send_auto(ctx->sock, msg);
> +	while (ret >= 0 && !st.done)
> +		ret = nl_recvmsgs(ctx->sock, cb);
Can some timeout be added for nl_recvmsgs(), so that it does not 
block/hang when there is no reply from kernel.
> +
> +	ret = st.error ?: (ret < 0 ? normalize_nl_error(ret) : 0);

would it be better to verify ctx->dump_interrupted flag before 
returning. And either (1) add few retries to fetch the correct data if 
the dump was interrupted in between. (or) (2) add a case in 
normalize_nl_error() for dump_interrupted error and return -EAGAIN to 
inform the caller to retry it again

> +out:
> +	nlmsg_free(msg);
> +	nl_cb_put(cb);
> +	return ret;
> +}
> +
> +struct node_list {
> +	igt_drm_ras_node_fn fn;
> +	void *data;
> +};
> +
> +static int node_cb(struct nl_msg *msg, void *arg)
> +{
> +	struct nlattr *tb[DRM_RAS_A_NODE_ATTRS_MAX + 1];
> +	struct igt_drm_ras_node node = {};
> +	struct node_list *list = arg;
> +
> +	if (genlmsg_parse(nlmsg_hdr(msg), 0, tb, DRM_RAS_A_NODE_ATTRS_MAX, NULL) ||
> +	    !tb[DRM_RAS_A_NODE_ATTRS_NODE_ID] || !tb[DRM_RAS_A_NODE_ATTRS_NODE_TYPE])
> +		return NL_SKIP;
> +
> +	node.id = nla_get_u32(tb[DRM_RAS_A_NODE_ATTRS_NODE_ID]);
> +	node.type = nla_get_u32(tb[DRM_RAS_A_NODE_ATTRS_NODE_TYPE]);
> +	if (tb[DRM_RAS_A_NODE_ATTRS_DEVICE_NAME])
> +		nla_strlcpy(node.device_name, tb[DRM_RAS_A_NODE_ATTRS_DEVICE_NAME],
> +			    sizeof(node.device_name));
> +	if (tb[DRM_RAS_A_NODE_ATTRS_NODE_NAME])
> +		nla_strlcpy(node.node_name, tb[DRM_RAS_A_NODE_ATTRS_NODE_NAME],
> +			    sizeof(node.node_name));
> +
> +	list->fn(&node, list->data);
is it good to have a check for fn==NULL. list->fn() crashes if it is NULL
> +
> +	return NL_OK;
> +}
> +
> +/**
> + * igt_drm_ras_nl_list_nodes - Call @fn for each registered DRM RAS node
> + * @ctx: initialized DRM RAS netlink context
> + * @fn: called once per node
> + * @data: passed to @fn
> + *
> + * Returns: 0 on success, negative errno otherwise.
> + */
> +int igt_drm_ras_nl_list_nodes(struct igt_drm_ras_nl_context *ctx,
> +			      igt_drm_ras_node_fn fn, void *data)
> +{
> +	struct node_list list = { fn, data };
> +
> +	return request(ctx, DRM_RAS_CMD_LIST_NODES, NLM_F_DUMP, 0, 0, node_cb, &list);
> +}
> +
> +struct error_counter_list {
> +	igt_drm_ras_error_counter_fn fn;
> +	void *data;
> +};
> +
> +static int error_counter_cb(struct nl_msg *msg, void *arg)
> +{
> +	struct nlattr *tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_MAX + 1];
> +	struct error_counter_list *list = arg;
> +	struct igt_drm_ras_error_counter counter = {};
> +
> +	if (genlmsg_parse(nlmsg_hdr(msg), 0, tb, DRM_RAS_A_ERROR_COUNTER_ATTRS_MAX, NULL) ||
> +	    !tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID] ||
> +	    !tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_VALUE])
> +		return NL_SKIP;
> +
> +	counter.id = nla_get_u32(tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID]);
> +	counter.value = nla_get_u32(tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_VALUE]);
> +	if (tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_NAME])
> +		nla_strlcpy(counter.name, tb[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_NAME],
> +			    sizeof(counter.name));
> +
> +	list->fn(&counter, list->data);

is it good to have a check for fn==NULL. list->fn() crashes if it is NULL

Thanks,

Ravi Kishore K.

> +
> +	return NL_OK;
> +}
> +
> +/**
> + * igt_drm_ras_nl_list_error_counters - Call @fn for each error counter of a node
> + * @ctx: initialized DRM RAS netlink context
> + * @node_id: error-counter node ID
> + * @fn: called once per error counter
> + * @data: passed to @fn
> + *
> + * Returns: 0 on success, negative errno otherwise.
> + */
> +int igt_drm_ras_nl_list_error_counters(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
> +				       igt_drm_ras_error_counter_fn fn, void *data)
> +{
> +	struct error_counter_list list = { fn, data };
> +
> +	return request(ctx, DRM_RAS_CMD_GET_ERROR_COUNTER, NLM_F_DUMP,
> +		       DRM_RAS_A_ERROR_COUNTER_ATTRS_NODE_ID, node_id, error_counter_cb, &list);
> +}
> diff --git a/lib/igt_drm_ras_nl.h b/lib/igt_drm_ras_nl.h
> index 46d31599d..4980904f8 100644
> --- a/lib/igt_drm_ras_nl.h
> +++ b/lib/igt_drm_ras_nl.h
> @@ -62,8 +62,43 @@ struct igt_drm_ras_nl_context {
>   
>   	/** @subscribed_grp_id: Multicast group ID currently subscribed to, or -1 if none */
>   	int subscribed_grp_id;
> +
> +	/** @dump_interrupted: Set when the kernel flagged the last dump as interrupted */
> +	bool dump_interrupted;
> +};
> +
> +#define IGT_DRM_RAS_NAME_LEN 64
> +
> +/**
> + * struct igt_drm_ras_node - DRM RAS node
> + */
> +struct igt_drm_ras_node {
> +	/** @id: Node ID */
> +	uint32_t id;
> +	/** @type: Node type (enum drm_ras_node_type) */
> +	uint32_t type;
> +	/** @device_name: Name of the device the node belongs to */
> +	char device_name[IGT_DRM_RAS_NAME_LEN];
> +	/** @node_name: Name of the node */
> +	char node_name[IGT_DRM_RAS_NAME_LEN];
>   };
>   
> +/**
> + * struct igt_drm_ras_error_counter - DRM RAS error counter
> + */
> +struct igt_drm_ras_error_counter {
> +	/** @id: Error ID */
> +	uint32_t id;
> +	/** @name: Error name */
> +	char name[IGT_DRM_RAS_NAME_LEN];
> +	/** @value: Counter value */
> +	uint32_t value;
> +};
> +
> +typedef void (*igt_drm_ras_node_fn)(const struct igt_drm_ras_node *node, void *data);
> +typedef void (*igt_drm_ras_error_counter_fn)(const struct igt_drm_ras_error_counter *counter,
> +					     void *data);
> +
>   void igt_drm_ras_nl_cleanup(struct igt_drm_ras_nl_context *ctx);
>   int igt_drm_ras_nl_init(struct igt_drm_ras_nl_context *ctx);
>   int igt_drm_ras_nl_get_error_counter(struct igt_drm_ras_nl_context *ctx);
> @@ -72,5 +107,9 @@ int igt_drm_ras_nl_set_error_threshold(struct igt_drm_ras_nl_context *ctx);
>   int igt_drm_ras_nl_subscribe_error_report(struct igt_drm_ras_nl_context *ctx,
>   					  const char *notify_group_name);
>   int igt_drm_ras_nl_wait_for_error_report_event(struct igt_drm_ras_nl_context *ctx, int timeout_ms);
> +int igt_drm_ras_nl_list_nodes(struct igt_drm_ras_nl_context *ctx,
> +			      igt_drm_ras_node_fn fn, void *data);
> +int igt_drm_ras_nl_list_error_counters(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
> +				       igt_drm_ras_error_counter_fn fn, void *data);
>   
>   #endif /* IGT_DRM_RAS_NL_H */
