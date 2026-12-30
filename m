Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B38606A688
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 06:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XOABCp+Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5AC7A10E0C5;
	Wed, 30 Dec 2026 06:32:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE60E10E4FA
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 06:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798612256; x=1830148256;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=8HZaocLU1eFyZaHgncr9hlZT34xlrjolpA8IUNQ0fRM=;
 b=XOABCp+Za8iBDhrFGTHHGEVR5Wx80wfBLidVr9ZJvVat4ATT1Jv5N4pj
 6YqgqrgvV3w654N+WzyV/L4LTx7bFpWT4foBEvITugTyDSX0Vjhvc5z0n
 NG/mP1cBIopPQmduyP0QFfwtlu7rdCC0tkxX0fInWpwV6BhyV+3o/YLnx
 JUa45TMkT+/rmUUKtF0RAZQ4rizJjg26eg9HWm/J0iD8G14LG5f1NE8sI
 d4JoCCx976fH7X0voGTVAO26PkDZfuUhW0yI7KtpQkuyQrhyggD7Ud0pX
 NyqRAuXvyGjjVsmcKUMJP9kVEu4DVNoN8p6kOg9+TIJ8E1mxUMTTJhApl g==;
X-CSE-ConnectionGUID: 79g9zFjKQXyHFBqe88kiQw==
X-CSE-MsgGUID: OPgFgCfNSEi01gTFrl8BSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7555748"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7555748"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 22:30:56 -0800
X-CSE-ConnectionGUID: 08N5OpdJSzOIyv7X+2X1FQ==
X-CSE-MsgGUID: NAswnXOLRqKNC0csTr4u9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="22352404"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 22:30:57 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 22:30:55 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 22:30:55 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.8) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 22:30:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GexcKOxo0c3fMnKCu4woPUjECw9vWiPkHBDxUDoEBtZOwDt/4OKrfceBcFDsP5COx4Nov4sLreMVrkVYCxYLtFceGjvlENcGjFvTep7JHmd03JdfPkmXOPbCUZCit5CR/2IJg3FRCLsQ4gpr3M4oNa4qBE9uh/iFVMsrul2kG4u7SugHqpkNgnAFBhReyPeKiHQjJ7RjaFNRWsu6V/6rXT5ttdo+XhGIltcOWKQty5nprAsRLpLXQ3HZId7Smt+OcymMrsA7dJgRQdWFlfRTIZIqMnL/QEDOwOaNKJ0narg1F/syayxR+WNzRjBRt3+jKlku+KXRKgmhPTpxjckG7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8HZaocLU1eFyZaHgncr9hlZT34xlrjolpA8IUNQ0fRM=;
 b=wqO4htRncermRQbEUq9cULWFcPWFiRSw1PYDX5U2ztYwTD1sO66I+zPWBZq5Wr+Z7G5KEMsvaOG4BKshA/my8kos/Ae3DKM2vy2b8zy1lG1O9iS5CsmyfGCmXTMQ0ofigcC1B7PbASWEQoXYLrNdz7Guhsl5kbna5w+XkVc/bgbWME0jmkHcHrX10vncvv/k8b2jAySFFurNw3bHHNRVFbHOoLyd/TVHxVji+spdzr7+//u6FtS6fhxjn9VadpLpI99TbgPCTiLUPmORqhoMHGBHFSYIsrA9cb/M1LQFxdg4RMQ8lDvBHvWf81MzRb/Zzzl6k2zhcu2I6h3KbUvNEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by CO1PR11MB4769.namprd11.prod.outlook.com
 (2603:10b6:303:95::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 30 Dec
 2026 06:30:54 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 06:30:54 +0000
Message-ID: <1bad531b-5d3b-4ba9-bbd1-c27e20037acc@intel.com>
Date: Wed, 30 Dec 2026 12:00:46 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t,v3 1/9] lib/dsc: Add
 igt_force_dsc_enable_compressed_bpp()
To: Swati Sharma <swati2.sharma@intel.com>, <igt-dev@lists.freedesktop.org>
References: <20260911210709.943683-1-swati2.sharma@intel.com>
 <20260911210709.943683-2-swati2.sharma@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20260911210709.943683-2-swati2.sharma@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0184.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ac::10) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|CO1PR11MB4769:EE_
X-MS-Office365-Filtering-Correlation-Id: 685cb0b8-526f-4c14-426d-08df663e7468
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|261223233116899003|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261021121427099003|11063799006|261022105027099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: 9pYWWICn9BmZ+AeDBSlSyMrO/SugeO/F0L/696Q1TfuahT8EczWUxSV/L9+FHQdaxppK3+6aazOYKQtnCWprDWLY4rc3OHL9TQ6P6WaC3g7QmOf2T5s5TUVtfJWvC8E4bKUgBZuAmj+BSNirVJtUHOFzqOIWMcK4Akr7aRNZhpH3OXZEKrNDrVcURWkaQU4iQShPA6fik/R8G6j0bGvwCqwFfXai9ZxptvgEqIL/rfVs0y47tPPn1Lb9rC0rdEyZ9u5DMs4h0pXyRO5BsnRTRK1p7je2iWRi5m5wCQUQAbfRs30JdbOWDcHXzH+eRkoL8kV+GDTxzsSepoMICZJdGyzhT05124zAIpgFWbyNQfYC7Xwl4gQAHPTXfCTU1tpn+6/BJmO/J+Tt24a8WlkkJGa511Tq4a091h2VGFi553Oylx1NHRtZKY4mXstnQmI419e1prUXb9vtC56RzvmixCt+iTcVEzMwJy2UvtqsTbIGw4bOFOVA7wl0CYIXkVWwAXKXXPGsJ7ZERwjEane6Uf82jlAvovaHDvFRUOZ8MwTzT8lVcEUCqSrtq1RvUIxZDN5r3xKU4HQ+icusy1yTPgqbEHl3OZM0t+nrgBp1JZnD+gucOOTguj7obsBy4WQCI3AG8gyVkBrdRNg49kr1Qlcwb+bPRk/1hMwGM16acqU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(261223233116899003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(11063799006)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QXVKOERVVGtQWnA5SHRFcitIeWs4SlRtVnExR0ZyaGlSbHg4TjBISkUwOEdI?=
 =?utf-8?B?ckg3a3ljMldmYlUyVWxjMkRVSngrU2FZRGZFQUxHdTZKNGNLaDRTZWpac3Ey?=
 =?utf-8?B?a0tIZmdiWHkrMVJQelh6eHJNQ0NPME1najlkR2NnTkZrZ3NyR2lRNUtwK1h0?=
 =?utf-8?B?bHZHSUp1RENobTZIYkNnellyYWh0elhhamdwd0xNZjQzd0F3SjU0WXdkOTd4?=
 =?utf-8?B?USsvN3VlNTlmSDBMMDYwT0UrMlZSU1dDUXNNTWZCS0pWN05wNy9uSHhMdDRo?=
 =?utf-8?B?NExraGdDNkhvV0xpbTFlUFYyM1lrUkN6SURJZnk4bFc1aXRQbHZMM2UvdVlF?=
 =?utf-8?B?TmRtM3hZMDFUcFNzZy9DcFRHU0p4OVVJa1F0eUJ3SGVKbW14bUZzNWt2UVBm?=
 =?utf-8?B?enNHYVAzM1d3TGJUbkxxT284dEdPY1N5aGlsRGNHVTI2cXJ5QlR5UDhxOEZD?=
 =?utf-8?B?OGh0ejlDUHlIOWR2UzhzNXlhSGpZWnpZUWI4U3BIYjZ2eGFKemwwY1lPVVZG?=
 =?utf-8?B?T01WU25ZNXNLempQYVQ1MlFOOFdESXNiM3VrMkVlTitSWjE1YzJJamdkYkZG?=
 =?utf-8?B?S1k5ZFBPbi80cFBkeWtpbjMvdnp2L2dkU1NlN0FyNU9WV1FLQlZ0dFF6U0wy?=
 =?utf-8?B?MnpRT1VCZVZ5VmtYeWFHWC81QndndDBnVE1yMTZ1K1NKWlhXcWtkWDJlT0c3?=
 =?utf-8?B?WWFsMzNSUWhJbHplNkxLZDAyYXJFMkl1SWJ4ZjZnR3ZDRmQ4d0xucThtK2hw?=
 =?utf-8?B?ZzRmc0ZzQ3ZnSmdibjZ3cUlVS0NEMXlUdU82NGFYSWVDeVducDR5NXhEbXVU?=
 =?utf-8?B?OHZxK2NtYnFtN0pzd2I4d1ZwS3V2TDUzV3l2VnlJeHVpTGxTdHVKbUd4dDhu?=
 =?utf-8?B?MXYvVTNVWm0zTVlsSXRsL3h6eGtISDFvVXlnSVV4eCtZVlIxbDBJZzdyV1hV?=
 =?utf-8?B?U0FNRGlYNjltRWNDcEMvRUg2UFZ4Z2Y2Q2VwQ3BuaWtEbldCKy9qQkg3WWph?=
 =?utf-8?B?Vk1nQUtGd280VUVKWnZVbmxWWGMyNVBycnlRdlRvTFBvTFA2RktQK3FhNUww?=
 =?utf-8?B?d1hwYlZCVUVoS09iV3hFS3Q3bFVhNzU1MngvelRyYXdnZ0pjNVhrUUlab0gr?=
 =?utf-8?B?VmNJYWxiVUd1ZWxFdDJqdnB3TzRraHA5aUZYL3ZMUjVvMkFZNTRjQ21wYnJZ?=
 =?utf-8?B?N1V1SEJyN0hSYm84cEhrSHFnTTdxd3VPbFhIb2xYS2o0bXVkK21KamwyQm9M?=
 =?utf-8?B?Q05YL2dyTmxGbHlvT0gwcUszOGJzdTNhaEd4czdlRmpCa3NlSEhqSFpzV0tm?=
 =?utf-8?B?YzNYUXc1cThSL3F5Ujd5MW4zMVRPT2JLcnBNNmVla1FYVjYvT1BvNElZTkY1?=
 =?utf-8?B?azdqeUJjMHNacGd1NVZtQkdBbDhKdnoxZjhpdVljZVdtL3BRaDZ1RFJuLytt?=
 =?utf-8?B?NUFtL2RGODZ5eElUc3lYczROdWxvUGdPNnRJTGFPTXlqeXIrOHlCN2UrL2Rm?=
 =?utf-8?B?OFdOTy95S25MSERHajMvdU13MnVWb3dkWGxWVkxBUGVsYXBzaG5HY2FvSE5K?=
 =?utf-8?B?Ui9ER25tUzBxNUhzTy9tS2lHbGVCVUZZeDNVMWxMdzZkcnVJYnk3eGpsNHFB?=
 =?utf-8?B?UncrZ3RGMWFCNjVqYUVHMlZRS0RLRlNnYWVGZzYzWmlRd3RDeHRUUHVibGlH?=
 =?utf-8?B?Y1h5OHN1Rkh2em9leGQzMWlKcHFlUHIyYW9CUHJpSzZmZmpMZ0VwakRWQW96?=
 =?utf-8?B?NkZZQ3FOZ1dMMEtkS2dDU3p1MnNzdlRseUVYbDdPWkF6d1ZibFVBOWwyUExl?=
 =?utf-8?B?VE94VWVBS044ZHA1RktiSzkxcGtTNnIyK3p6bWEzazF2TlZvc2ZSR0x5cXVi?=
 =?utf-8?B?Sk84dEVmRlN2YjAyNTljMVJ5RC9yZ0RsWHhQMU02TS9EdVJxUFcvVExpaXAw?=
 =?utf-8?B?MjFSRUJuSWIzYzg5SmhIWGdLaVRZNEo5MkJEakZSR2hIOGNRMFJ5MEt2a3Ry?=
 =?utf-8?B?alB0WUdEQ3R3akc2K0lDSzhLWllGMkY0Y3MyNGI5MmZZNWJab3RaMTMvR1Fj?=
 =?utf-8?B?U2diL05Hay9CUmttcjdMMDdFall3M0ZwZDl3RzB5TjZ5emNGbUsxR2F2R2ov?=
 =?utf-8?B?b3BndGdHUWN5YlF1SVNFSXBJakIvaVQ2aE0yWmJIS3EzMWF6SDRMOVlJQWR2?=
 =?utf-8?B?Z0M5bmoyZlk4N0ltV2x5cTgwMmx1Y3l4eWR2NnphWWNTYVVFdGtHUXBTY3d5?=
 =?utf-8?B?RVVGQVpqMDgxQ01GSmdKZUd4RWR2cUdmdzlmT25WV2ZPc3p0T3MxcmVLS3FX?=
 =?utf-8?B?aHhEUGVBVDlNcUxndkphSFdhNmNrZ3Jjaks4bVNvRUlzSnRXNjlYdjFVK2ZY?=
 =?utf-8?Q?kcBPtiOWYAL70zB4=3D?=
X-Exchange-RoutingPolicyChecked: Vnt1WLhkM1axd7NS3D3IeOdo77e6vm9fw+9y1drTtY9wu1gg1iIV0isAgtb33OQ7MmzvACiwvufiU8P4U3WJFSoTHzt2KDO+EmmH9tK8JNE9CvAuBBS1oIAcOy/fqjYslz7LdhOnGTcAQKfoZCGkNH1OyeS2tq03JcmP6Hymcqugip0HrCIOT+ZNam8rEFW4157lFE+dedUeq5dsoIFWoTf3RyknKcqEVu/ZWHpvA/YnLNxlKzUReCdKCczjyiX+S/+AHY2/6c/1/cMbIwBGvISvUcOkIx1wJr5geSh50ma3esUoAjaxGpdSlxMqOghgfmj4x5wVg4JFNMydJtbn/Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 685cb0b8-526f-4c14-426d-08df663e7468
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 06:30:53.9764 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zJX9V+dYSAk4UQaYnvjGlQkS6JWrZ0dPVF/dxPi1mQ/U0v5NEqlI8kXp+2Knq5vTKVOBDlTZlM2qKfV5DF6MQUy8ilDbB01yaCZ+Md8K6hI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4769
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


On 9/12/2026 2:37 AM, Swati Sharma wrote:
> Function is added to force compressed bpp via debugfs
> intel_force_link_bpp.

Please add more details in the commit message.

It would be good to also mention the commit that added this debugfs:

f7f46a80fa68 ("drm/i915: Add support for forcing the link bpp on a 
connector")

The debugfs is meant to force the link bpp to a specific value. This 
works even without DSC in the picture.

To test compressed bpp:

- We can force DSC and set a specific link bpp, which results in a 
specific compressed bpp.

- Without forcing DSC through debugfs, we can set a low link bpp (below 
18) and indirectly force the config to use DSC, where ordinarily it 
would not.

There are uses for this debugfs without DSC as well:

On SST this is similar to the max_bpc property, but max_bpc limits the 
pipe bpp, while this limits the link bpp.

On a shared link (MST) the driver also tries to keep the forced bpp when 
reducing bpps for bandwidth.

So this function should be moved out of lib/igt_dsc.c.


>
> v2: Fix compressed bpp precision for 1/16 steps
>      by writing four fractional digits to debugfs (Sowmiya)
>
> Signed-off-by: Swati Sharma <swati2.sharma@intel.com>
> ---
>   lib/igt_dsc.c | 21 +++++++++++++++++++++
>   lib/igt_dsc.h |  1 +
>   2 files changed, 22 insertions(+)
>
> diff --git a/lib/igt_dsc.c b/lib/igt_dsc.c
> index 3754eef07..a1d98500a 100644
> --- a/lib/igt_dsc.c
> +++ b/lib/igt_dsc.c
> @@ -6,6 +6,7 @@
>   #include <unistd.h>
>   #include <fcntl.h>
>   #include <string.h>
> +#include "drmtest.h"


Is this really needed in this patch?


>   #include "igt_core.h"
>   #include "igt_dsc.h"
>   #include "igt_sysfs.h"
> @@ -166,6 +167,26 @@ int igt_force_dsc_enable_bpc(int drmfd, char *connector_name, int bpc)
>   	return write_dsc_debugfs(drmfd, connector_name, "i915_dsc_bpc", buf);
>   }
>   
> +/**
> + * igt_force_dsc_enable_compressed_bpp:
> + * @drmfd: A drm file descriptor
> + * @connector_name: Name of the libdrm connector we're going to use
> + * @bpp: Compressed BPP
As mentioned, this debugfs is not only for DSC. With DSC the driver 
rounds the value down to the bpp step supported by source and sink.
Without DSC the fractional part is also accepted, and the driver rounds 
the value down to a multiple of 6.

Also, a multi-line comment should start with /* on its own line.



> + *
> + * Returns: 0 on success or negative error code, in case of failure.
> + */
> +int igt_force_dsc_enable_compressed_bpp(int drmfd, char *connector_name, float bpp)
> +{
> +	char buf[20] = {0};
> +
> +	/* DSC compressed BPP steps are in 1/16 increments, so preserve the
> +	 * exact value with four fractional digits.
> +	 */

As mentioned this debugfs is not only for DSC. For DSC the driver rounds 
it down to 1/16ths

For non DSC case also the fraction part will work, driver rounds it down 
to multiple of 6.

Also, multiline comment starts with a blank line.


> +	snprintf(buf, sizeof(buf), "%.4f", bpp);

%f depends on the locale's decimal separator, better to use the below to 
avoid any locale issues:

         int bpp_x16 = lroundf(bpp * 16);

         snprintf(buf, sizeof(buf), "%d.%04d", bpp_x16 >> 4, (bpp_x16 & 
0xf) * 625);


Regards,

Ankit

> +
> +	return write_dsc_debugfs(drmfd, connector_name, "intel_force_link_bpp", buf);
> +}
> +
>   /**
>    * igt_get_dsc_debugfs_fd:
>    * @drmfd: A drm file descriptor
> diff --git a/lib/igt_dsc.h b/lib/igt_dsc.h
> index f63345848..0ba06d8c5 100644
> --- a/lib/igt_dsc.h
> +++ b/lib/igt_dsc.h
> @@ -17,6 +17,7 @@ bool igt_is_dsc_enabled(int drmfd, char *connector_name);
>   bool igt_is_force_dsc_enabled(int drmfd, char *connector_name);
>   int igt_force_dsc_enable(int drmfd, char *connector_name);
>   int igt_force_dsc_enable_bpc(int drmfd, char *connector_name, int bpc);
> +int igt_force_dsc_enable_compressed_bpp(int drmfd, char *connector_name, float bpp);
>   int igt_force_dsc_disable(int drmfd, char *connector_name);
>   bool igt_is_force_dsc_disabled(int drmfd, char *connector_name);
>   int igt_get_dsc_debugfs_fd(int drmfd, char *connector_name);
