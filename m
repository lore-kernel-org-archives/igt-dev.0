Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3725B606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NyzQDQJD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D92CC10E08A;
	Wed, 30 Dec 2026 09:59:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 862D310E08A
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 09:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798624680; x=1830160680;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=KH2HDsP/TWS+gsXALYTv4IDAekYt64HN/dDbJ56wqDA=;
 b=NyzQDQJDLAANxK+n9Gbl3qnyUdXBcto24Y6ZbnoLaaO+RZouznNdbGAm
 hCrDwRg4IYeXUr/ADXgUQD1H+3Ptu+rYaFKpIK090XQWneF0mk86EWijb
 VpDSd6Jr9LmiswGQ3+Ik1HrognUC0zGixCSHwDZQ9IZr1qiTtNJBSa3nv
 URwGoVb5a0QpX1njBzGhsDR1+ZB+GTk0Z4iJJjhNTs1+0YOGdQ9w5fuF1
 t37F4mev45lgo90f4Yj4IJiKk1UP3zct59ia9xegaxiOlr3eHpAu/zf5V
 jPHcGadwRfr5HD18jENX7pyRDZL9xaYjasRtf9c85P80LBgVQ3zyz8nBr A==;
X-CSE-ConnectionGUID: 737s1GKnTxS9aSpTBgSFfg==
X-CSE-MsgGUID: 9K8DKdwUQiCGscLrhCkrKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7457640"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7457640"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:58:00 -0800
X-CSE-ConnectionGUID: p1Ia+0FsS0WsO5bi2PaMpg==
X-CSE-MsgGUID: EEyygxaGSNeD3aT7mLjbvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20703232"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:58:00 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:57:59 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 01:57:59 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.54) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:57:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=utFlr/eRzU90dzpSSUu0azuPYMkxPCN7vwsSvvw1Od02gxTeGOsJ/quX/xVuXjqc8ICzzfZ9smnAIyirXVsr384pXTYfqtYHkUGM7siPImDlVIrwNx8K7M8cL96GXAU0+O98yXTVQkR8hTJdk56S0satDHoY8e+YtaTy677wrm1FNgHYKIC5XFYBQuT0wDGkuC1y3iHSOyZVRUU+CYw7I8F1yHZJtdK+g3gI6HJDcS1bEaYl/S5Fp/LC+FIIwKWzyqIrDkrGySSGcfp/Jazhpm9h/WpXOdxKPU2BlVJUmiAZAPnSIjXaGvwdlBpHPJl/EUTbAeouDLoHMwWTvxU3jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KH2HDsP/TWS+gsXALYTv4IDAekYt64HN/dDbJ56wqDA=;
 b=QTBa8bhUldn/9nkFoica7rqZmX1HssPule99oZjliuCdNjS9LgwtYv1UqA4n9xamjInMmGVZAG6ucT1A8K97xQY2YHyRIwHg3hcpjupWYH9SuJzFEvmDYbDG73/Gqg+88VFOGaDGLCjFQaRa71A8QUVqHAVSny0fZfMkuV/R3eeHWDSWSmg0FbsF7ZMYBoWjACl+VT+u6ue7arGeo/UnAxFWFMP1fQ3tACh2WOha3SSZgoOAluSPDp9hynIz1g27RoVy5gl9PqEW0cv3jhrYmQDqh12V1UmuXiGr3UKEn2cM7PMbSVLzpijwn1Hpe+hXO6GxM1gFTuk+aPdaxOvrcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA4PR11MB8961.namprd11.prod.outlook.com (2603:10b6:208:56e::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 09:57:54 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 09:57:54 +0000
Date: Wed, 30 Dec 2026 10:57:48 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t v2 3/9] lib/xe/xe_sriov_vgpu_profiles: Add PF VGPU
 profiles debugfs helpers
Message-ID: <20261230095748.cjws5eo2pvs43qy4@intel.com>
References: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
 <20261229161920.209569-4-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229161920.209569-4-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: TL0P290CA0010.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::14) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA4PR11MB8961:EE_
X-MS-Office365-Filtering-Correlation-Id: 62cb26a5-1dfa-44a1-0707-08df665b5f60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: QYIqi9lQhNCNbMPn4aaMb+1bJnCPQgZZuf3kCat4iIvKiiV5gR4Hf6XakE7sF5qIjEOq5v8HvMbRVlaXjdFmI2r+TjxweAhkDuWPF2JUnuQNO5dTrbYSlgl2WUrSk22c+OoNuq1SgfGBerK5dPaBlO1r+/vHkZjQpvi1Ox5bjRtOnKwHMtXbRlJtMpPnG8rcI4On8LM4DP4Z+NeMwnsQ8RUdwqkj6m9UE7nULY8MISC+DIk56fV/k33uGsVVVhjz+o6RUejdO3b6Ic5jv+u8uHZOHw0dw1z/VKjBmueJgqVTJLyGNKTTCSyxKysHR0w4G32bZh56U+iERbQqy0cWAC0Zs/HYk3Ew8W9vLXy4C5pG+JHnADjP4mohgUk6gC4yKdm46vDktvfuN/mS0MvL/s2+NjNsoKKqlM685sUShjqs7+jfwf/dBsaetzGtIsccGEVataFfqlx48Wiv5l/C8aBXgE2fR/q8XOVtP+fBd1AMse8vLHoZjieai0m2jRV/009OTSC6KKUtPoWjS+yVp8ozPdn7rY3syRo4xOWChxFrCFQhtMVlF+rMahLQtqhSHqmsz2Kz/XAur7H/K1K184T2t/DgW1/2CCoBkk/1p+QMH0v/JUyulUnDGtjDF6MvmXiLPnWHXCtV/bsrBVhlMh1ac6VOmXLmW89kkxH66ZA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d2hTN2RTYnRZems0T3JpYkdFekJlWFFJalpFMUEwOSswQ282T1Q5OGM4Qmx6?=
 =?utf-8?B?Q1krcHZrcFA4UlRKeU5RRkxScGVrdjVrOFV2WXRMVkRoaFk2cjl5dTN3T0Q1?=
 =?utf-8?B?eGwvVWFNM2FkTjRwT3VSTmowYzdjRUJXNnBFRmNKSENkcmI5elBKNGkrOEkv?=
 =?utf-8?B?S2R4dlN3b1hPUlFOb2d3R2FFTjZlbXpGQ2FWaW81WDRudWw0ck41TVFMcmd3?=
 =?utf-8?B?RWQ2ejN4aXZ3dHN5SW1WaThmYk5mKzlRajk3Q21zUHkzSUpqckRRdzFzOVE0?=
 =?utf-8?B?S1luL1ZUZ2Nmb2xjYkUrWVNEbWhDVUtWYXZkbUVkYTF5dFc4UTk3OUp2S0NV?=
 =?utf-8?B?Zkk2OG92SmlUVk5qRUYrWG1QdzNqS0s5SFdGYnBIVTJRTzRYTWNUOWlOTy9k?=
 =?utf-8?B?MWlTUG1Pb1dqMHQ0amhNa1RZWTFuVXZ6UG1EazZxeWZ1QURjeVU0bytUcmQr?=
 =?utf-8?B?YWI3QVJaU2NDdnFVNWl6SnlyTFF6STRiUFZvTkNTMCtNbi90YjBrKzBCN0Vs?=
 =?utf-8?B?S0NjWDQrZElObkZ5VDlqdi9LUmFkTUxPUXFtWDlUTjdSVjdLN3ljSGNTWjQz?=
 =?utf-8?B?eHdhbEpyOFJ6RHczZTRkVFhEcmRtclRCaVFsTm1Qcm9PRXNpdDlrNFFsRTZB?=
 =?utf-8?B?SWRYQWplVU5oejIyVzBQYmtXNzY2TVliamdXbWtzeG5INE83RHdwcXE3V3Qv?=
 =?utf-8?B?aW1Fd0d2Y3d0MllCdFNleEtVTzM2R3JtbWduSWhTaTRhVCsxalVVM0hCREcw?=
 =?utf-8?B?d29zMVcrKzZWbUJXbDNET0FvekRnd2pudTBENGhIelRwY3pRbVg5MHNBQzM4?=
 =?utf-8?B?UlcwOXpPRGhLbHlFZUZ1NzRYUnBTdysrdHA1WDNUOXNucDArMTEzMG1CNUkx?=
 =?utf-8?B?UXVzODN2LzVFTUtCc2NUREprOWt0Q0FyN05hTXQ3ZzNyN0ZFQWpWV2xDaytq?=
 =?utf-8?B?VkVRdkVSVzZzWk9ueG9KRm1rclgyaHVtL3pBeEZmbEIxOEtNUTZ1R290M2pC?=
 =?utf-8?B?QTZhckRLY1lLa1QwbldyUmhsYWQ5YVBCWkVudWtlMVZNQ0RvZ0FKVWxnMFVO?=
 =?utf-8?B?MWEzcmhYMG9MOW1CWGh2QWhyRVo0Mm1IRDlIMW1rUlIzTURwMGVCRWtOSW1M?=
 =?utf-8?B?c1MzMTZqRHMzd3AvQ25wYVhhVERFdStNcUFGa1QvUzZZSWZKbm9TUlN5NmEv?=
 =?utf-8?B?RlRkZ3FON1NWdFRtWmYweklteUMrWVBBc1NTNTZOSHBGYUhhSUZrS255bi9V?=
 =?utf-8?B?d1YzNlhBRVFlOGExMndmSEtHWDhCTVYwRnNNa3lISzFoODFMUngveHpNWlQ1?=
 =?utf-8?B?K2ZxbjZNdFJVSHRmVmtDNkNobllieXA2VWQzYnc5WE11NCtOWEdtZnZBSzZH?=
 =?utf-8?B?dmdhQmxaWHBacjA4bnc1RUZ4OXBhQW9LUDVvSE8vR212TkpXSXFhWnFBK3NK?=
 =?utf-8?B?SVQ5Yi92MURvWDM2YXdJOGJQUmxOTjlZQ01mc1I2d0Y4bnkvOUVXUkVxL01z?=
 =?utf-8?B?T3owdXZFa2NQK291NWRHZ1lsQXJoZlFzcDZRY0FVS3dlT2Z3YVZqWE16M0pX?=
 =?utf-8?B?R3hrc25zZzlYNEJKK1c1cWZpWUZlTDFEcnRZL0VHTVQzWDE3bi9XZjg5TVdo?=
 =?utf-8?B?c2IyZ0p6c21jQVFzbys4N2Z4bGt4SVNKdGh1Rk1HdEdQTTFOMm05V0hkSFc2?=
 =?utf-8?B?SVFubjNNMkMzWXZEMUtFancrUU13anMxdDZWNWZ3WisrWkRoRHZHR3dUU0cr?=
 =?utf-8?B?Zy9yMjdjSlVBcVFvN29RaTJwWE9TeHU4NEgzSTJhUWlFb2xKZU1PcEk4REov?=
 =?utf-8?B?czBJaEZrMnN0QXVuYlVneWZwRVZKRjRKZm8rY3BDSUpZZEVJMnZld3RqV3NR?=
 =?utf-8?B?d1ZMM21CTTBxcmxtZWJUUWdjTlk4MXJzUmV1eFlGWjFJby9HQmMySStwbk1z?=
 =?utf-8?B?OUJyTkxudElGK0pzaUtObjNVVnZiVnF5ZzBIRzhESXdKK0h2TFJwVEU5K2Uw?=
 =?utf-8?B?SG5LZ1dOcmtNdmxOU1l2TnlCZk9VZlc4TWFTWmVESWFNMGpHTzNZcTdYd1p5?=
 =?utf-8?B?ckJUZm9ZOEc5aS93NUFEcGlXVWhkcytLcnBLUkNyL2lGbmY1ZXdzWlhPcGlC?=
 =?utf-8?B?N0J5dGQwSDJQZXlRcTNoK2FIL0NkSlFQNks1T3BRYVNWZnB4UGt4S2xhZlpL?=
 =?utf-8?B?b2tBRDdKUlViaTBwWGo0alQwQnNyNGRYbkxmSkxMcUlUUXZZMldlRDZ5cHp2?=
 =?utf-8?B?c3NuVkVBNXZQaktEWHdpdWhJS0VGenBLVVRFOE44ZkJMRVNZY3Brd3dkNDM0?=
 =?utf-8?B?eTJkNWdWa3JLZHJPWHdBRjR0bmJVREh1d0RTNmVJQ1IxaTEyNzNCOURkalVk?=
 =?utf-8?Q?E5JMdogN95jKeTKY=3D?=
X-Exchange-RoutingPolicyChecked: T03ho90DimYc6i3kfgVbJYU1D1Bb30lihVfX5F5JR7L/NwHYYl94cT47L5WBNhfKpwsustntYXS02kZS7dYkfR2dLMZLZQQJ1qwd1bK1Odb7TAG0J21tHX8WU4PBN6HsSsUj3wp31uksYWmRcrGshqp7sduGPi0gaFUJKdu6/aplhkNhfqV0ex13SWibJycD2mBpXKpT2irweSehdpeWNs1PKkKsrvvkvyq93o3dVX6+J7faPrta/tLxFbQGPvilW3t+YeqMi6BEyjAs/UvR8cpKo1We82Qz3ipyEP/sgzJPxDAkP4cD2vNdeSFsA+Vvq6E8b5yky51Yt9VlsbKcKA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 62cb26a5-1dfa-44a1-0707-08df665b5f60
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:57:53.9112 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f4hS1CZSQTMcHWfYeWq1SpcC2JUds/M/vqkONwGM58znpxKngrZjfm2bsiMO5IR48uUG9nUhCVypTvQ+/c7OT5VRFzLD/re+O/RyR7Lx8y8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB8961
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-29 17:19:13 +0100]:
> Add helpers for the Xe PF debugfs attributes related to VGPU profiles:
> 
>  - sriov/profiles_import: write-only, the blob is imported once the
>    last reference to the file is closed and the result is reported by
>    close(), so the import helpers report the first error from open(),
>    write() or close(). Opening with O_TRUNC replaces all profiles,
>    which is exposed as the @replace flag, and an empty replace deletes
>    them all. The open, write and close steps are also available
>    separately, for tests that write the blob in many steps, share the
>    open file or select a profile before closing it.
>  - sriov/profiles_info: details about available profiles, with a helper
>    to get the number of profiles.
>  - sriov/provisioning_mode: list of available modes (auto, custom and
>    VGPU profile names) with the active one selected, plus helpers to
>    select a mode or enable a VGPU profile.
> 
> The helpers come in the usual flavors: '__' variants that return
> -errno, and throwing variants that assert.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
> v2:
>   - Add raw import open/write/close helpers, used to test multiple writes,
>     shared fds and failing writes
> ---
>  lib/meson.build                 |   1 +
>  lib/xe/xe_sriov_vgpu_profiles.c | 342 ++++++++++++++++++++++++++++++++
>  lib/xe/xe_sriov_vgpu_profiles.h |  41 ++++
>  3 files changed, 384 insertions(+)
>  create mode 100644 lib/xe/xe_sriov_vgpu_profiles.c
>  create mode 100644 lib/xe/xe_sriov_vgpu_profiles.h
> 
> diff --git a/lib/meson.build b/lib/meson.build
> index f041908d8..dabf7dfdb 100644
> --- a/lib/meson.build
> +++ b/lib/meson.build
> @@ -141,6 +141,7 @@ lib_sources = [
>  	'xe/xe_sriov_debugfs.c',
>  	'xe/xe_sriov_provisioning.c',
>  	'xe/xe_sriov_vgpu_blob.c',
> +	'xe/xe_sriov_vgpu_profiles.c',
>  	'xe/xe_util.c',
>  	'xe/xe_wa.c',
>  
> diff --git a/lib/xe/xe_sriov_vgpu_profiles.c b/lib/xe/xe_sriov_vgpu_profiles.c
> new file mode 100644
> index 000000000..48024fd09
> --- /dev/null
> +++ b/lib/xe/xe_sriov_vgpu_profiles.c
> @@ -0,0 +1,342 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
> +
> +#include "igt_core.h"
> +#include "igt_debugfs.h"
> +#include "igt_sysfs.h"
> +#include "igt_sysfs_choice.h"
> +#include "xe/xe_sriov_vgpu_blob.h"
> +#include "xe/xe_sriov_vgpu_profiles.h"
> +
> +/**
> + * SECTION:xe_sriov_vgpu_profiles
> + * @short_description: PF VGPU profiles debugfs helpers
> + * @title: Xe SR-IOV VGPU profiles
> + * @include: xe/xe_sriov_vgpu_profiles.h
> + *
> + * Helpers for the Xe PF debugfs attributes used to import VGPU profiles
> + * (sriov/profiles_import), list them (sriov/profiles_info) and to select
> + * the provisioning mode or the VGPU profile (sriov/provisioning_mode).
> + */
> +
> +#define PROFILES_IMPORT		"sriov/profiles_import"
> +#define PROFILES_INFO		"sriov/profiles_info"
> +#define PROVISIONING_MODE	"sriov/provisioning_mode"
> +
> +/**
> + * xe_sriov_pf_vgpu_profiles_supported - Check if PF supports VGPU profiles
> + * @pf: PF device file descriptor
> + *
> + * Return: true if all VGPU profiles debugfs attributes are available.
> + */
> +bool xe_sriov_pf_vgpu_profiles_supported(int pf)
> +{
> +	return igt_debugfs_exists(pf, PROFILES_IMPORT, O_WRONLY) &&
> +	       igt_debugfs_exists(pf, PROFILES_INFO, O_RDONLY) &&
> +	       igt_debugfs_exists(pf, PROVISIONING_MODE, O_RDWR);
> +}
> +
> +/**
> + * __xe_sriov_pf_vgpu_profiles_import_open - Open the VGPU profiles import attribute
> + * @pf: PF device file descriptor
> + * @replace: replace all available profiles instead of appending
> + *
> + * Low level helpers for tests that need more control than
> + * __xe_sriov_pf_vgpu_profiles_import() gives, like writing in many steps or
> + * sharing the open file. The driver imports the profiles when the last
> + * reference to the open file is closed, and reports the outcome from close(),
> + * see __xe_sriov_pf_vgpu_profiles_import_close().
> + * With @replace the file is opened with O_TRUNC, which fails with -EBUSY if
> + * any profile is in use.
> + *
> + * Return: the file descriptor to be closed by the caller, or -errno.
> + */
> +int __xe_sriov_pf_vgpu_profiles_import_open(int pf, bool replace)
> +{
> +	int dirfd, fd;
> +
> +	dirfd = igt_debugfs_dir(pf);
> +	igt_assert_fd(dirfd);

I think the __ variants are expected not to assert, and this one is also
reached from exit_cleanup() through __xe_sriov_pf_vgpu_profiles_delete_all(),
as is __xe_sriov_pf_provisioning_mode_set(). A failed assert in an exit
handler ends with _exit(), skipping the rest of the cleanup. Could you return
an error instead, here and in __xe_sriov_pf_provisioning_mode_read() and
__xe_sriov_pf_provisioning_mode_set()?

Thanks,
Piotr

> +
> +	fd = openat(dirfd, PROFILES_IMPORT, O_WRONLY | (replace ? O_TRUNC : 0));
> +	close(dirfd);
> +
> +	return fd < 0 ? -errno : fd;
> +}
> +
> +/**
> + * __xe_sriov_pf_vgpu_profiles_import_write - Write to the VGPU profiles import attribute
> + * @fd: file descriptor from __xe_sriov_pf_vgpu_profiles_import_open()
> + * @buf: data to write
> + * @len: number of bytes to write
> + *
> + * Calls write() until all @len bytes are written or an error happens. Write
> + * errors don't discard the data already written, but make the import fail
> + * when the file is closed.
> + *
> + * Return: 0 on success, -errno of the failing write() otherwise.
> + */
> +int __xe_sriov_pf_vgpu_profiles_import_write(int fd, const void *buf, size_t len)
> +{
> +	const char *p = buf;
> +
> +	while (len) {
> +		ssize_t n = write(fd, p, len);
> +
> +		if (n < 0)
> +			return -errno;
> +		p += n;
> +		len -= n;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * __xe_sriov_pf_vgpu_profiles_import_close - Close the VGPU profiles import attribute
> + * @fd: file descriptor from __xe_sriov_pf_vgpu_profiles_import_open()
> + *
> + * Return: 0 on success, -errno from close() otherwise. If this is not the last
> + * file descriptor of the open file, the import is not done yet and this
> + * returns 0.
> + */
> +int __xe_sriov_pf_vgpu_profiles_import_close(int fd)
> +{
> +	return close(fd) ? -errno : 0;
> +}
> +
> +/**
> + * __xe_sriov_pf_vgpu_profiles_import - Import VGPU profiles from a buffer
> + * @pf: PF device file descriptor
> + * @buf: the blob
> + * @len: size of the blob in bytes
> + * @replace: replace all available profiles instead of appending
> + *
> + * The driver imports the profiles when the last reference to the open file
> + * is closed, and reports the outcome from close(), so errors from open(),
> + * write() and close() are all reported by this helper.
> + * With @replace the file is opened with O_TRUNC, and an empty @buf (with
> + * @len equal 0) deletes all available profiles.
> + *
> + * Return: 0 on success, -errno of the first failing step otherwise.
> + */
> +int __xe_sriov_pf_vgpu_profiles_import(int pf, const void *buf, size_t len, bool replace)
> +{
> +	int fd, ret, err;
> +
> +	fd = __xe_sriov_pf_vgpu_profiles_import_open(pf, replace);
> +	if (fd < 0)
> +		return fd;
> +
> +	ret = __xe_sriov_pf_vgpu_profiles_import_write(fd, buf, len);
> +	err = __xe_sriov_pf_vgpu_profiles_import_close(fd);
> +
> +	return ret ?: err;
> +}
> +
> +/**
> + * __xe_sriov_pf_vgpu_profiles_import_blob - Import VGPU profiles from a blob
> + * @pf: PF device file descriptor
> + * @blob: the blob built using xe_sriov_vgpu_blob helpers
> + * @replace: replace all available profiles instead of appending
> + *
> + * See __xe_sriov_pf_vgpu_profiles_import().
> + *
> + * Return: 0 on success, -errno otherwise.
> + */
> +int __xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> +					    bool replace)
> +{
> +	return __xe_sriov_pf_vgpu_profiles_import(pf, blob->dw, xe_vgpu_blob_size(blob),
> +						  replace);
> +}
> +
> +/**
> + * xe_sriov_pf_vgpu_profiles_import_blob - Import VGPU profiles from a blob
> + * @pf: PF device file descriptor
> + * @blob: the blob built using xe_sriov_vgpu_blob helpers
> + * @replace: replace all available profiles instead of appending
> + *
> + * A throwing version of __xe_sriov_pf_vgpu_profiles_import_blob().
> + */
> +void xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> +					   bool replace)
> +{
> +	int ret = __xe_sriov_pf_vgpu_profiles_import_blob(pf, blob, replace);
> +
> +	igt_assert_f(!ret, "VGPU profiles import failed (%s)\n", strerror(-ret));
> +}
> +
> +/**
> + * __xe_sriov_pf_vgpu_profiles_delete_all - Delete all VGPU profiles
> + * @pf: PF device file descriptor
> + *
> + * Return: 0 on success, -errno otherwise (-EBUSY if any profile is in use).
> + */
> +int __xe_sriov_pf_vgpu_profiles_delete_all(int pf)
> +{
> +	return __xe_sriov_pf_vgpu_profiles_import(pf, NULL, 0, true);
> +}
> +
> +/**
> + * xe_sriov_pf_vgpu_profiles_delete_all - Delete all VGPU profiles
> + * @pf: PF device file descriptor
> + *
> + * A throwing version of __xe_sriov_pf_vgpu_profiles_delete_all().
> + */
> +void xe_sriov_pf_vgpu_profiles_delete_all(int pf)
> +{
> +	int ret = __xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +
> +	igt_assert_f(!ret, "Failed to delete VGPU profiles (%s)\n", strerror(-ret));
> +}
> +
> +/**
> + * xe_sriov_pf_vgpu_profiles_info - Read the VGPU profiles details
> + * @pf: PF device file descriptor
> + *
> + * Return: newly allocated text from the profiles_info attribute, which the
> + * caller must free(). Asserts on failure.
> + */
> +char *xe_sriov_pf_vgpu_profiles_info(int pf)
> +{
> +	char *info;
> +	int dirfd;
> +
> +	dirfd = igt_debugfs_dir(pf);
> +	igt_assert_fd(dirfd);
> +	info = igt_sysfs_get(dirfd, PROFILES_INFO);
> +	close(dirfd);
> +	igt_assert(info);
> +
> +	return info;
> +}
> +
> +/**
> + * xe_sriov_pf_vgpu_profiles_count - Get the number of available VGPU profiles
> + * @pf: PF device file descriptor
> + *
> + * Return: the number of profiles reported by profiles_info.
> + */
> +int xe_sriov_pf_vgpu_profiles_count(int pf)
> +{
> +	char *info = xe_sriov_pf_vgpu_profiles_info(pf);
> +	unsigned int count;
> +	int ret;
> +
> +	ret = sscanf(info, "Number of profiles: %u", &count);
> +	igt_assert_f(ret == 1, "Unexpected profiles_info format:\n%s\n", info);
> +	free(info);
> +
> +	return count;
> +}
> +
> +/**
> + * __xe_sriov_pf_provisioning_mode_read - Read the available provisioning modes
> + * @pf: PF device file descriptor
> + * @choice: where to store the parsed modes
> + *
> + * The modes always include "auto" and "custom", followed by names of all
> + * available VGPU profiles. The active mode is marked as selected.
> + *
> + * The result is limited by the size of &struct igt_sysfs_choice, which can
> + * hold the maximum number of VGPU profiles.
> + *
> + * Return: 0 on success, negative error code otherwise.
> + */
> +int __xe_sriov_pf_provisioning_mode_read(int pf, struct igt_sysfs_choice *choice)
> +{
> +	int dirfd, ret;
> +
> +	dirfd = igt_debugfs_dir(pf);
> +	igt_assert_fd(dirfd);
> +	ret = igt_sysfs_choice_read(dirfd, PROVISIONING_MODE, choice);
> +	close(dirfd);
> +
> +	return ret;
> +}
> +
> +/**
> + * xe_sriov_pf_provisioning_mode_active - Get the active provisioning mode
> + * @pf: PF device file descriptor
> + * @choice: storage for the parsed modes, it owns the returned string
> + *
> + * Return: name of the active mode (auto, custom or the VGPU profile name),
> + * valid as long as @choice is. Asserts on failure.
> + */
> +const char *xe_sriov_pf_provisioning_mode_active(int pf, struct igt_sysfs_choice *choice)
> +{
> +	const char *active;
> +
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_read(pf, choice), 0);
> +	active = igt_sysfs_choice_selected(choice);
> +	igt_assert(active);
> +
> +	return active;
> +}
> +
> +/**
> + * xe_sriov_pf_vgpu_profile_exists - Check if the VGPU profile is available
> + * @pf: PF device file descriptor
> + * @name: profile name
> + *
> + * Return: true if @name is listed among available provisioning modes.
> + */
> +bool xe_sriov_pf_vgpu_profile_exists(int pf, const char *name)
> +{
> +	struct igt_sysfs_choice choice;
> +
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_read(pf, &choice), 0);
> +
> +	return igt_sysfs_choice_find(&choice, name) >= 0;
> +}
> +
> +/**
> + * __xe_sriov_pf_provisioning_mode_set - Select the provisioning mode or profile
> + * @pf: PF device file descriptor
> + * @mode: "auto", "custom" or the name of a VGPU profile
> + *
> + * Selecting a VGPU profile disables any enabled VFs (if not assigned) and
> + * enables the number of VFs defined by the profile, provisioned accordingly.
> + *
> + * Return: 0 on success, -errno otherwise.
> + */
> +int __xe_sriov_pf_provisioning_mode_set(int pf, const char *mode)
> +{
> +	int dirfd, ret;
> +	size_t len = strlen(mode);
> +
> +	dirfd = igt_debugfs_dir(pf);
> +	igt_assert_fd(dirfd);
> +	ret = igt_sysfs_write(dirfd, PROVISIONING_MODE, mode, len);
> +	close(dirfd);
> +
> +	if (ret < 0)
> +		return ret;
> +
> +	return ret == (int)len ? 0 : -EIO;
> +}
> +
> +/**
> + * xe_sriov_pf_provisioning_mode_set - Select the provisioning mode or profile
> + * @pf: PF device file descriptor
> + * @mode: "auto", "custom" or the name of a VGPU profile
> + *
> + * A throwing version of __xe_sriov_pf_provisioning_mode_set().
> + */
> +void xe_sriov_pf_provisioning_mode_set(int pf, const char *mode)
> +{
> +	int ret = __xe_sriov_pf_provisioning_mode_set(pf, mode);
> +
> +	igt_assert_f(!ret, "Failed to select provisioning mode '%s' (%s)\n",
> +		     mode, strerror(-ret));
> +}
> diff --git a/lib/xe/xe_sriov_vgpu_profiles.h b/lib/xe/xe_sriov_vgpu_profiles.h
> new file mode 100644
> index 000000000..293abbd67
> --- /dev/null
> +++ b/lib/xe/xe_sriov_vgpu_profiles.h
> @@ -0,0 +1,41 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef __XE_SRIOV_VGPU_PROFILES_H__
> +#define __XE_SRIOV_VGPU_PROFILES_H__
> +
> +#include <stdbool.h>
> +#include <stddef.h>
> +
> +/* Provisioning modes always available, VGPU profile names are the other ones */
> +#define XE_SRIOV_PF_MODE_AUTO	"auto"
> +#define XE_SRIOV_PF_MODE_CUSTOM	"custom"
> +
> +struct igt_sysfs_choice;
> +struct xe_vgpu_blob;
> +
> +bool xe_sriov_pf_vgpu_profiles_supported(int pf);
> +
> +int __xe_sriov_pf_vgpu_profiles_import_open(int pf, bool replace);
> +int __xe_sriov_pf_vgpu_profiles_import_write(int fd, const void *buf, size_t len);
> +int __xe_sriov_pf_vgpu_profiles_import_close(int fd);
> +int __xe_sriov_pf_vgpu_profiles_import(int pf, const void *buf, size_t len, bool replace);
> +int __xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> +					    bool replace);
> +void xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> +					   bool replace);
> +int __xe_sriov_pf_vgpu_profiles_delete_all(int pf);
> +void xe_sriov_pf_vgpu_profiles_delete_all(int pf);
> +
> +char *xe_sriov_pf_vgpu_profiles_info(int pf);
> +int xe_sriov_pf_vgpu_profiles_count(int pf);
> +bool xe_sriov_pf_vgpu_profile_exists(int pf, const char *name);
> +
> +int __xe_sriov_pf_provisioning_mode_read(int pf, struct igt_sysfs_choice *choice);
> +const char *xe_sriov_pf_provisioning_mode_active(int pf, struct igt_sysfs_choice *choice);
> +int __xe_sriov_pf_provisioning_mode_set(int pf, const char *mode);
> +void xe_sriov_pf_provisioning_mode_set(int pf, const char *mode);
> +
> +#endif /* __XE_SRIOV_VGPU_PROFILES_H__ */
> -- 
> 2.53.0
> 

-- 
