Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64792606A695
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 14:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ys5zYKsk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D8F010E13A;
	Mon, 28 Dec 2026 14:52:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDD7A10EF1F
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 14:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798469482; x=1830005482;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=w0FpUMiFrQyws/2kyl8Kw7gaQJFAIog2tmmzP2sVGrQ=;
 b=Ys5zYKsk8qkFo3F4buXqTjeoBhHfbSd9Rmuzh3SNrKmD03IzS2upeomI
 H6PI4OgQoEXUzfINsVr8BBeu5tFs1mTP3TQg57f/FE1Z//PVoyl6DJImT
 VN2Px4Znzp+Uz6kYXHkiAhfqVaWeQG9+7vZVVN6YI+DHD3476WdhJN2SH
 JZfaaDfDjQVAyFX17obUgYb3KOjPP/HhVD3Ns0bBTaX+tf6obX0f0DZtu
 DPsjfIDe0acVyCHjqmS25CR7oF8z/UNZy+m+UhfvinO7ldEJNev06Ft1b
 V75pK42FjIzd/mNdt2plhuwUJS0aEQL5RLKMhHCqV14uOWeGD0ixlkQgM Q==;
X-CSE-ConnectionGUID: YlLAQ+VESyqBzwEToQybtw==
X-CSE-MsgGUID: AJ0lAjWuSJm5tNM9j1lHgw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7320808"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7320808"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:51:22 -0800
X-CSE-ConnectionGUID: /vRT2ufkQf6hZCnQGqdN8Q==
X-CSE-MsgGUID: gK0vU/VFTk2d+QFG9l0WkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20330044"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:51:21 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:51:20 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 06:51:20 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.15) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:51:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CfKL86NU4UusKVGdu518z2huN/MTwxcnm38m3hj0yNw1MUu+HNmZz+NoEcvNtZA54FRcKQ1XrGAipar7oepS0qV/czEHYW4cdbI1Axo2jjgA8dHQ9uLreLlOY1UhH4gvdH3Fx4wQw3sNyYtl+E/Xcxfdr0TF1Q3PCsiLk02m8x64mltqV1O2dtCTgB4MpTHnQSedxwYyjs7K/AklN7jbcViFR1EG+u1HjQJapVRBP59kEmSEgc+UvbsP4cyuEfCXTtGGATIYZvdJbebhFTK/6ZCBfWaBnulDKfA+zbBnr5GMQlrtPHFrbW/XDxFEQTvBzqfCXpZmJbP8BpXFO5SLmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w0FpUMiFrQyws/2kyl8Kw7gaQJFAIog2tmmzP2sVGrQ=;
 b=lU7Wm2EscxsvIoR7GRSsiDbuQxBy/ovOR948/joPntImVoea5MOK+HOHu8esGFwBcSRhMD0cMZWaSqeCvIhw63Q25tp5jLW8Lm+NyegK1LNGqA6FA/JqpC3mRLazB6z+AZ0gguKnIn3Ih7OETEd28afzIp+Hkc1FDQARzbzR95dyy7draynC9EuAcyxecSoT3EDxdOuwIrT1Fum1g8BSgxX/K3/MXrl1cIfXEoTUL7MlCi36tZHJ+om140eOaPyOI6B96r4ns/Ud9fDrFMShjkRCjDdZmDec4BvFQ51WpexnFMfYirETi794tWMKQQL7zSEikfQPM8NrMTEOhSE3hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA4PR11MB658299.namprd11.prod.outlook.com (2603:10b6:207:112::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:51:18 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:51:18 +0000
Date: Mon, 28 Dec 2026 15:51:14 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t 7/9] tests/intel/xe_sriov_vgpu_profiles: Add
 profile selection and lifecycle tests
Message-ID: <20261228145114.bdxrlk3rzst6z4y5@intel.com>
References: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
 <20261222105434.1358881-8-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222105434.1358881-8-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: LO4P123CA0525.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:2c5::8) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA4PR11MB658299:EE_
X-MS-Office365-Filtering-Correlation-Id: e2996ed7-4f15-438f-fecc-08df64f207e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|261223233116899003|22082099003|18002099003|10067099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|6133799003|4143699003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: +UsH+yCS9fugyRIwksV7n9fUbadcw7Kw8dicNgj2jJTBQzlJqNx3YVjb2pXfexQHYCmykcTkYY9ygty8Z3MYNfMjZ9bYlcOVZBOIHrVbz+3kldjrrKY6fEK19IV4Z2jFMtYTG0HwDFpdj5DPSqRWYwoYvFhnocAi+Z0v2iY+HUvQ4eFVV8hNZ1IkBIUGy4N+BymBzo1JUaTnOtiCbJe1lcHqy9H2F9Cn/bxdZ4j412UXq47ruIlFrsh8ykB+qQJda08gRI/6qYkZ6/N9gJjonLPsN4WcwwkyKRKzuek48SliTHrh6vm5h3hgtIETxvbKQZGT8OsSC0R7LcM1gComFt7pqJc4i3MGJvAuKw2qW/7wN+9TTuzcyTEyKdPbIcnfvjHqh/+Tvb8bP1nzlDpjVCK2YYoEgwOTc39E5OBacjQ4GNLq4jwmy6d7do2YEfKfoofYbmyH3BM4zCFvEFaS9X2+5vL9POflUOD4VAw9n0P9uEJUmFV/9sglbItvNP56NmjwMF60B8aMbulWEWl2vbxTHY/NVsio3kTnhwxBnv3nfUMesaI7/rJqoZ0a5bgkxkhVJ5dZBVnZHNxS6HjwMIP6m7PzCxXeh+vEGG3dBf4z0b+ZSbzNvuGQWHfYPP6d4GvQ5MFk+6HdPtiIMXvoNUS2H5ordFMRTwsmwfrOosw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(261223233116899003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(5023799004)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZjFZY2laNFZHMDFQUFhIcnFuY1pKbzhtbXh3UG1xK2J1WTVYYVloNk4xVnZq?=
 =?utf-8?B?N29zZGo0Sml2VTVUSFcycmhidDFVWURqcWJNNjY4ZktGZThValNEV2t2dTY2?=
 =?utf-8?B?amdLa1llYXJ4a3VqbG9JUmpnc3BjTUtybERrWkdZWmRyUk9MYks5UkVmWnl0?=
 =?utf-8?B?WWFhUHpIUUVhRlhhM2F5MnpRV0UzTmN1S3ZNcldUazNhdEl5R0czZWlUd1JP?=
 =?utf-8?B?MEcrSHB6V241SFhTN0VZV0ZGQjhLaW1EbVc4R1NNeUl0UHUwLzg3eTlHWHd2?=
 =?utf-8?B?emduYXl4QVFKY3Y5dW4yK2dCcklFUzBuYjdCQ1VSVmkwK3NlYTJKRzdRbTBM?=
 =?utf-8?B?TGJDc0h1U2tNOFA1QlJ4RjFYSlFDTThLYlZNbDBiL0FBOGNLR3k2NE5EMlcw?=
 =?utf-8?B?dVdZMWkzUVRsUUtCY3c4TTArMFBiMXc2UUlJYkZiUFhnajFiamY5bzg5SHlS?=
 =?utf-8?B?WFEzVTJENGltT2duaXFiTlN1THNvTnhmelhuR2wxbUx3TUJzR1k3MHlrVjRh?=
 =?utf-8?B?a2JOcjRxTXNUOC9HVDZqUE1VWUpEZnN5RE5YRXIybFVEalZ2cCs5aGNxT2JQ?=
 =?utf-8?B?SWZzdzNwM05DNDIyS0o1U2tIS1hOWXRYMFpYejlCL2RvNDVMV1JqZXpSQXF4?=
 =?utf-8?B?bmpKSUJNMHZMdTFZMm0vUktxM3dYS3RRcFFPLzliYjJTOHd2TzR6bFJmVGRX?=
 =?utf-8?B?ZmNoZjlhMWlDRXNTdFVabkp0dmh4WVJPZ1J4TFRqcUZyaWNPaWxaMGFyaGVy?=
 =?utf-8?B?ZjR3MzRzYXVEVWxWZWtZNUovdE55Q2JlaFdrNXNOUGpoUHZtK3lyVHhXTC9R?=
 =?utf-8?B?VWR1cEdOTHVCMTFXaURPalkrWi82cllabWZCN0tGODY4ZVpxSkp0c0ZpTmZr?=
 =?utf-8?B?cmVSQkVTckw4VWhRYnJHN2orSnZObTBjdzQ5T3JJeTROZnBBWWg4QUhOQjBF?=
 =?utf-8?B?T094b1lIL0hMNFA1TFIvOGo0ZDVqaEpGOWF2dXNvblQvQWV5ZDh3WmZrNk8x?=
 =?utf-8?B?N0xTTUZvT3BnaHhnbVpyRTMzbmhrRlFpSU5NR0xnTmNsc1dwSGlQaVhXOG8w?=
 =?utf-8?B?amZpRGxaQlNzSXVwdDQ5MXV5L3JaM0FKb3JmMVAvVDBlQzNCdlcwb0NvNFgy?=
 =?utf-8?B?R0pzeHdZcExtd0FJdTRjc1hwYjFYeHpOSXFlYUJRVERXVHQzckZwVC9mcWVa?=
 =?utf-8?B?NUtDRFZYTVR0RTJvRWMyVU5WZkhhd2FOZ0xZT29WcDU1Tzg2VXZ6SXZRUHVq?=
 =?utf-8?B?SVJIN3h1eWhkK2hsK0JNb1cyNGVkeTF2bU8yZkVrQlRrUzBPVHcrclU2ajY1?=
 =?utf-8?B?MHE0NytDMGczWXEzMG9IbXRkZXoyZXFRbFdBazZRVzl0NWlqMmIvQzlma3ZD?=
 =?utf-8?B?ZEQxSERtQzFEL3lKcVltdDQ4Z2hBTzZWV3k3SjVEdnRGaVBHdndXOXQ0UW1r?=
 =?utf-8?B?UjEvSFRWWFQxZXFKZ1IzYVExY01ZcVFTS0duYlJHKzR1YWR4UmdXeGM5b3pz?=
 =?utf-8?B?R2VYWWdkbERpTWo0cmF0eUlROGh4bGMvT2E2U0dFRUNBLzkrWXByUjl0ZmQ1?=
 =?utf-8?B?R3g4NlZtOWFMdTFwSm4vSm90WVpVeVRqSndxNjM0MThETGMvNWxtQWhSazls?=
 =?utf-8?B?R0xJVGk4RndybTN3T0prc0JmVFY1NzZFdTBWYmlvSHhNUkdqeGlMWE1PaDgw?=
 =?utf-8?B?TW85RGZvekdPNE51QUhTa3o3ZWhXNzZKOHpIb3Evd1pGc1k3NDJrbldzc3N5?=
 =?utf-8?B?VkRIMlpxUVkwUk8vZnJFYWRSd3lCTlNjd282TjNtTGJMeEM0V0o0YXVuRW9X?=
 =?utf-8?B?LzlFQXBmSGM1bW9tZ1JjZ2JzcytjMFhWckFoTWE2bGs4MjlDL0ZXdGNTQ21n?=
 =?utf-8?B?SGFERDgyaTdKVFFJNlZ5VnJ3SWRwREpGZWRIaVFRZE5aalhpRDdCb3ZSa1Jq?=
 =?utf-8?B?ekROTTFmdm5xYktWblA4QjZUOHRibG95akFGVzYvUnhtRzJCRWN3T0dydnM0?=
 =?utf-8?B?c2RTelhUTTFMTWlQcUpDenIrUCtvRE9lVm9Kd0FDclp4L3NHcDN2SmpRcWE4?=
 =?utf-8?B?VHRJdjY3d0RNVVRPaDl2M0Q2a1Z1VDFacWN2alhmUGlWMDI1ZWJ0S24wOG1s?=
 =?utf-8?B?VktWT1grakQyRnBoQkt5NTJFcXRRWU9DdDBMaFlrSHBVRDY1S0gyZzdzOEJt?=
 =?utf-8?B?UzVvNGpyczF3cDF4MUR3NTZubGJRNFBQRVh0TDBUMDMzTHltYzhpQXBsWmpX?=
 =?utf-8?B?WWpZaE1LYmZYbWVMeEl6Vm5LRVR6bUR4SkRXT3JGelBvamdQVmZrMlpHQ1Ra?=
 =?utf-8?B?ZHRMR1o1VG1zUnB5bVdQR25rVjh2bWFGK3U2QmtoZnhDd0d1N2EyQ0ZEYnlw?=
 =?utf-8?Q?yGM7LjnKz4zhJtsU=3D?=
X-Exchange-RoutingPolicyChecked: Aq4E/bKsZMDL4KGHzbRag1Ms7ZGCES1HTRzvoQlcbvIevJq3pvbMGY2C8Auihjdk9jnV3ygu4cBcOpye5Eq/pBvF9KrKBL2gU55M77gUML8M9iqTXNZv1xJLzZ7B1tlQWJ2TC7lZDGoxjouH52uC1LecKDjj6H0RwT7hAQKCuC9G13FN98kqKXjrLEBfxG54o4lGV5bqLauWU6vc6BdbMEcyPgW0lHA10PSE6jlbvoBxr8x+slNvrp2wnhNI8bg1gVjHDmiddFZ0GcfjjD/WpaZtKklgCRJU0AR6wgLxzQat3CMckJizWuJOR+dzbXXKceVvJjlf59NBadiqkHMhag==
X-MS-Exchange-CrossTenant-Network-Message-Id: e2996ed7-4f15-438f-fecc-08df64f207e3
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:51:18.8178 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9MwL9QCK3tB5sOH7NGOoRTTyekJsQ0HdDilKBCD8eOtxc5qurGTu6rYfDeXElUwSAU9DsOqLXLCmkfDMyXSDs8gBbTA+ibqQACqx27Oz2cQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB658299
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-22 11:54:32 +0100]:
> Add tests of the VGPU profile lifecycle and of the provisioning_mode
> attribute handling:
> 
>  - a profile in use can't be replaced or deleted, but can be extended
>  - switching directly between profiles, and selecting a profile over
>    manually enabled VFs or in the custom mode
>  - selecting unknown or malformed profile names is rejected without any
>    impact on the current configuration
>  - the auto mode and manual changes of the number of VFs are refused
>    while VFs are enabled using a profile
>  - repeated profile enable/disable cycles
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  tests/intel/xe_sriov_vgpu_profiles.c | 296 +++++++++++++++++++++++++++
>  1 file changed, 296 insertions(+)
> 
> diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
> index 8fd122f9a..603738133 100644
> --- a/tests/intel/xe_sriov_vgpu_profiles.c
> +++ b/tests/intel/xe_sriov_vgpu_profiles.c
> @@ -38,6 +38,8 @@ IGT_TEST_DESCRIPTION("Xe tests for SR-IOV VGPU profiles");
>  
>  #define PROFILE_1VF	"igt_vgpu_1"
>  #define PROFILE_MULTI	"igt_vgpu_multi"
> +/* each cycle takes a few seconds, keep the whole test below 20s */
> +#define PROFILE_CYCLES	4
>  #define KEEP_PROFILE	"igt_vgpu_keep"
>  
>  static uint16_t pf_devid;
> @@ -877,6 +879,261 @@ static void provision_profile(int pf, unsigned int num_vfs)
>  	assert_profile_released(pf, &def);
>  }
>  
> +/*
> + * Import two different profiles, the second one for as many VFs as possible
> + * up to 2, so these tests also work if just 1 VF is available.
> + */
> +static void init_two_profiles(int pf, struct xe_vgpu_profile_def defs[2])
> +{
> +	unsigned int num_vfs = min(2u, igt_sriov_get_total_vfs(pf));
> +
> +	init_provision_def(pf, &defs[0], PROFILE_1VF, 1, false);
> +	init_provision_def(pf, &defs[1], PROFILE_MULTI, num_vfs, true);
> +	import_def(pf, defs, 2);
> +}
> +
> +/**
> + * SUBTEST: profile-in-use-protected
> + * Description: Verify that VGPU profile used by VFs can't be replaced or deleted
> + */
> +static void profile_in_use_protected(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI };
> +	const char * const more[] = { PROFILE_1VF, PROFILE_MULTI, "igt_more" };
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	/* can't replace nor delete */
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_delete_all(pf), -EBUSY);


This only hits the early check in profiles_import_open(). The second
check, in the import itself, isn't covered: open profiles_import with
O_TRUNC while no profile is in use, then select the profile, and only
then close() the fd, which should fail with -EBUSY and keep the profiles.
That's the order a real user can hit, and it's easy to do with a raw
openat() in the test.



> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, "igt_other", 1);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -EBUSY);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	/* but adding new ones is fine */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, "igt_more", 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, more, ARRAY_SIZE(more));
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	/* once VFs are gone, the profiles are free to go */
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[1]);
> +	xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +	assert_profiles(pf, NULL, 0);
> +}
> +
> +/**
> + * SUBTEST: switch-profile
> + * Description: Verify that VFs can be reconfigured by selecting another VGPU profile
> + */
> +static void switch_profile(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	/* VFs not assigned, so they are disabled and reconfigured */
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
> +	assert_profile_applied(pf, &defs[0]);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);

Maybe also select the same, already active profile again (PROFILE_MULTI
-> PROFILE_MULTI). It goes through the whole disable/reprovision/enable
path in xe_pci_sriov_reconfigure() and isn't covered yet.

> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[1]);
> +}
> +
> +/**
> + * SUBTEST: select-over-manual-vfs
> + * Description: Verify that VGPU profile can be selected over manually enabled VFs
> + */
> +static void select_over_manual_vfs(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	igt_sriov_enable_vfs(pf, defs[1].num_vfs);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
> +	assert_profile_applied(pf, &defs[0]);
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[0]);
> +}
> +
> +/**
> + * SUBTEST: select-from-custom-mode
> + * Description: Verify that VGPU profile can be selected in the custom mode
> + */
> +static void select_from_custom_mode(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_CUSTOM);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_CUSTOM);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);

Nothing is provisioned in the custom mode, so the test doesn't check that
selecting the profile releases the existing custom provisioning
(pf_reset_provisioning()). Could we provision something manually first,
preferably for a VF not covered by the profile (e.g. contexts for the
last VF when the profile uses only 1), and then check it's gone? The
read_check_ranges() part of assert_profile_released() would catch a
leftover after disabling.

Also, one transition isn't covered at all: switching to "custom" while
the profile is active. Unlike "auto", the driver allows it with VFs
enabled. pf_set_mode() clears provision.profile, so the profiles can
then be replaced or deleted while VFs still run, and disabling the VFs
no longer releases their resources. I'd add a subtest for it (next to
auto-mode-refused-while-profile-active), so we notice if this behavior
changes, intentionally or not.

Thanks,
Piotr

> +	assert_profile_applied(pf, &defs[1]);
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[1]);
> +}
> +
> +/**
> + * SUBTEST: select-unknown-profile
> + * Description: Verify that selecting unknown profile is rejected, and that it
> + *		doesn't change the current configuration
> + */
> +static void select_unknown_profile(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	/* nothing enabled yet */
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, "igt_unknown"), -EINVAL);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
> +
> +	/* and the working configuration is not disturbed */
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, "igt_unknown"), -EINVAL);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	igt_sriov_disable_vfs(pf);
> +}
> +
> +/**
> + * SUBTEST: select-invalid-mode-names
> + * Description: Verify that invalid provisioning mode names are rejected
> + */
> +static void select_invalid_mode_names(int pf)
> +{
> +	static const char * const invalid[] = {
> +		"\n",
> +		"igt_unknown",
> +		"IGT_VGPU_1",		/* names are case sensitive */
> +		PROFILE_1VF " ",
> +		PROFILE_1VF "\n" PROFILE_MULTI,
> +		"A234567890123456",	/* 16 characters */
> +		"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
> +		"profile",
> +		"-",
> +	};
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	for (unsigned int i = 0; i < ARRAY_SIZE(invalid); i++) {
> +		igt_debug("mode name: '%s'\n", invalid[i]);
> +		igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, invalid[i]), -EINVAL);
> +		assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +		igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
> +	}
> +
> +	/* a name followed by a newline is fine, as echo adds it */
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF "\n"), 0);
> +	assert_profile_applied(pf, &defs[0]);
> +	igt_sriov_disable_vfs(pf);
> +}
> +
> +/**
> + * SUBTEST: auto-mode-refused-while-profile-active
> + * Description: Verify that VGPU profile can't be dropped by switching to the
> + *		auto mode while VFs are enabled
> + */
> +static void auto_mode_refused_while_profile_active(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_AUTO), -EBUSY);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[1]);
> +}
> +
> +/**
> + * SUBTEST: numvfs-change-refused-while-profile-active
> + * Description: Verify that the number of VFs can't be changed manually while
> + *		VFs are enabled using VGPU profile
> + */
> +static void numvfs_change_refused_while_profile_active(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +	int sysfs, ret;
> +
> +	/* changing the number of VFs to a different one needs at least 2 VFs */
> +	igt_require(igt_sriov_get_total_vfs(pf) >= 2);
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +
> +	sysfs = igt_sysfs_open(pf);
> +	igt_assert_fd(sysfs);
> +	ret = igt_sysfs_printf(sysfs, "device/sriov_numvfs", "%u", 1);
> +	close(sysfs);
> +	igt_assert_eq(ret, -EBUSY);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[1]);
> +}
> +
> +/**
> + * SUBTEST: profile-enable-disable-cycles
> + * Description: Verify that VGPU profile can be repeatedly enabled and disabled
> + */
> +static void profile_enable_disable_cycles(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	for (unsigned int i = 0; i < PROFILE_CYCLES; i++) {
> +		xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +		assert_profile_applied(pf, &defs[1]);
> +		igt_sriov_disable_vfs(pf);
> +		assert_profile_released(pf, &defs[1]);
> +
> +		xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
> +		assert_profile_applied(pf, &defs[0]);
> +		igt_sriov_disable_vfs(pf);
> +		assert_profile_released(pf, &defs[0]);
> +	}
> +}
> +
>  static bool extended_scope;
>  
>  static int opts_handler(int opt, int opt_index, void *data)
> @@ -1010,6 +1267,45 @@ int igt_main_args("", long_opts, help_str, opts_handler, NULL)
>  		}
>  	}
>  
> +	igt_describe("Verify that VGPU profile used by VFs can't be replaced or deleted");
> +	igt_subtest("profile-in-use-protected")
> +		profile_in_use_protected(pf);
> +
> +	igt_describe("Verify that VFs can be reconfigured by selecting another VGPU profile");
> +	igt_subtest("switch-profile")
> +		switch_profile(pf);
> +
> +	igt_describe("Verify that VGPU profile can be selected over manually enabled VFs");
> +	igt_subtest("select-over-manual-vfs")
> +		select_over_manual_vfs(pf);
> +
> +	igt_describe("Verify that VGPU profile can be selected in the custom mode");
> +	igt_subtest("select-from-custom-mode")
> +		select_from_custom_mode(pf);
> +
> +	igt_describe("Verify that selecting unknown profile is rejected, and that it doesn't change "
> +		     "the current configuration");
> +	igt_subtest("select-unknown-profile")
> +		select_unknown_profile(pf);
> +
> +	igt_describe("Verify that invalid provisioning mode names are rejected");
> +	igt_subtest("select-invalid-mode-names")
> +		select_invalid_mode_names(pf);
> +
> +	igt_describe("Verify that VGPU profile can't be dropped by switching to the auto mode while "
> +		     "VFs are enabled");
> +	igt_subtest("auto-mode-refused-while-profile-active")
> +		auto_mode_refused_while_profile_active(pf);
> +
> +	igt_describe("Verify that the number of VFs can't be changed manually while VFs are enabled "
> +		     "using VGPU profile");
> +	igt_subtest("numvfs-change-refused-while-profile-active")
> +		numvfs_change_refused_while_profile_active(pf);
> +
> +	igt_describe("Verify that VGPU profile can be repeatedly enabled and disabled");
> +	igt_subtest("profile-enable-disable-cycles")
> +		profile_enable_disable_cycles(pf);
> +
>  	igt_fixture() {
>  		restore_defaults(pf);
>  		if (autoprobe)
> -- 
> 2.53.0
> 

-- 
