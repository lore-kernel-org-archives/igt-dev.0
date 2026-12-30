Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90049606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 11:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h+hucgHD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43BE410E216;
	Wed, 30 Dec 2026 11:02:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E10FF10E3BC
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 11:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798628496; x=1830164496;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=fTa4q/oEhl5VmNMSzEs+flIb7ag3HvIiak2HWpZnXAE=;
 b=h+hucgHDgBM/WzNEMT0NqBf8TrL0EFvmsf8KyesEfGaiyZOQ8ASRzg0l
 mbDIQEoO6TMQTKI/YFRGJ+2Pd+1urNB8hf/S9HHNbdW7Bu5XkcNC4GWT+
 krw9tUlcD6kpVCdfeVDSw6xRUyxZ6HLhBmu7rA6riaIysoQGRq2NTRHGH
 0TxS+z4PyhN9STCkqpYxHiQP3T0Bx0/dHhgyrFiuiIZa8KDPuLzbyA7zg
 7gWYma6aiPkyW7Io4FbZZS6clamAizCO06jFUc+hLNSiE5Cn5awjxLxxd
 nEWtoq+plmC90RjTUfJs+X6ZSedKrDYoBzvJ3I9yc6tA7vOKQ4V5m2dO2 w==;
X-CSE-ConnectionGUID: WxbcQwP+QDulkrSgFge61Q==
X-CSE-MsgGUID: F0aM8PTlQku2eHiiqk0J3g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7593098"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7593098"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 03:01:36 -0800
X-CSE-ConnectionGUID: fXnhlRSpS4eJxasaefjM2Q==
X-CSE-MsgGUID: vbfwrA0ZQ9ynGb0RSWyXcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20523816"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 03:01:36 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:01:34 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 03:01:34 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.40) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:01:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vWvc+EOvLWIxdfNegMUcZKB+TdIC7lIlQZtyY04ulJvOTcWx/hPz6gE26hI2kvYi3Kj255L/gq6r213rpWYWOE5DwiC69a4KUuxN4PNpH5F1q4p3VkpDCbqjSCvCxit4LrtOCIqg/QLuMdWFKIKfNVofD2bkd8gTESAJY4eBzGKQZKEnCOoD34GY/22OQrMA/FathR1awPTNE9QHgtOb2LAigpuWS+tbCZOTIYo6a0h14mbDMNnVcUeUc6zER/vW4gxA+UTQ7/rAmsWG0L7ZEC8C3khAYjuCL1UPNiNPXPcWk1Q8wnsgRkOy7MGS5aJRjOSEdvFubB5ryIafZI/gjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fTa4q/oEhl5VmNMSzEs+flIb7ag3HvIiak2HWpZnXAE=;
 b=bOIrvFNU1HCe1tqQgGBtYuSj1REM0bq9Fv9FSHX1Y7G9gHXiNPfHn1A2fMkHOI1dBj0ZC6Un4GdM9xqXH4FTV7MO+1wz2627CAx8SCPymy/eGT1epVlEewFIMvEa7oSjuuVr81iPCcr8izIBNG9D0FybldmCuyRyVnRhOvffEq71NKoiqFb2s4poPEuRV1apVe6pX5sZcZYZDqoWT5SLOT5R/yBUl3NWqDTglg3TIqs9ZJCRF1zQalNg2N5Vwn4Vkr47wdGQNf1OdC3dsb5K1xenSkUn67kaJtiQXVTFKcMtZY+XQNZ/oQx1bSGoO9tH3tldS9dP9vR6TQS4CET/Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by IA3PPFED1F0F1DB.namprd11.prod.outlook.com
 (2603:10b6:20f:fc04::cc) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 11:01:31 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 11:01:31 +0000
Message-ID: <c371227e-b524-48d2-98c3-b31144de9709@intel.com>
Date: Wed, 30 Dec 2026 16:31:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t,v3 3/9] lib/dsc: Add
 igt_get_dsc_sink_compressed_bpp()
To: Swati Sharma <swati2.sharma@intel.com>, <igt-dev@lists.freedesktop.org>
References: <20260911210709.943683-1-swati2.sharma@intel.com>
 <20260911210709.943683-4-swati2.sharma@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20260911210709.943683-4-swati2.sharma@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0360.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:219::11) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|IA3PPFED1F0F1DB:EE_
X-MS-Office365-Filtering-Correlation-Id: aedc0ecf-1fa8-412e-5a6a-08df66644286
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|261223233116899003|1800799024|18002099003|22082099003|10067099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: XejbfxnwIL2GPMVKpyZSmWwDp3ocNNMtxeWFPoqkcA5u94oqzk5fHrdbPiPjHLqpadY+7KVxnqHco/Jb1VUNI6kPH8nK3K/2Znmi6rm76TrkxxUE4jGS7tOrsjDI7Njl9BBtgNMyoHDKzcVVoe2oXOiPqhgnAUBUl+UFt/I1qDmHFNueV6VtDGVdm2jgWyZkfzZWDnkGCXFF1tm1bXmqZ9iHZMDbD6vbulcW9ryyaolNAXnrb5LESQoD4oESe5kZhi6sBqcDqMHDsxXUEXtJS844C3Cjyh1eVD6xyCJ2ut/0WTKh4wKbvD1o8gm02pGKQnbT8kOwoCGMhtw3+xpxCHL0oq28BNEk/aycfjGCrynPQ25iI9ndLTt4A8VFZCafVT1l5V+RAw/jmdkqkBffYEQUa9r1yaHQ68pq/QErmTPjHDkEBEtYlwQolyQ2li/V7VaDPbCk8ud6SYVDcyUti6Twty+uzTVrMkJftZaNrlCr6NfnhAETTAUxZ8PnrclEvKo3WUni5GsXX49P6wh1SsvN4ESX4hg4nJY3+XZIhTc/inqcF8mjf/a0rNcBVca5IWYXqY/WnSSh/YoabdhwZSqE2o7EYGgRZQtAApxOpB6BENtzIypRHMKm+tFY+4DyIcBulM9CIluB/5Zmm+Amctjt+hLOygnI4Z6MlreWoCM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(261223233116899003)(1800799024)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZWJEVVU0eUlaSE1WdjlSeFpRRlJzZDVsQi9WTWxWNVVRVnZYS21KYWZyODQ5?=
 =?utf-8?B?VDkybmxsR2liZkVTUVpmQ0pZTUJTcmJmbGVDc015bjgxdXdJRkRNQW9xV1RS?=
 =?utf-8?B?Qjh3eERrUjltbmx4c2kwRklrOCtYNmdHcU5qaVhZRCt1SHcwK2F2ZE5qdnJk?=
 =?utf-8?B?MEpQakRqMjV0d3pjbkFIMVRBS2o3bWVpa2tXR3BsKzhBenBSNStWYk5VbWo5?=
 =?utf-8?B?Y2lZRXVSNDBnTlVWdHNEMEJRNkRxYmxZd3ZYSTFiRzZ4T0x3dUN0ai9neGhI?=
 =?utf-8?B?UmtwMzd0YzZKayt1c0FPbnR4d0VWYWJWaHdob1RNQUU5d0VRaVF3OHFYbVBt?=
 =?utf-8?B?MGlLb3paZ1J0WU9VY3ZGbVRHOUxPU01MWHdiTXA4VzIzRGdkYjJXS2pYWFBO?=
 =?utf-8?B?L3RNNmtPQUc5bGtHVEl3dE00bU9RMmFyYVRpVmdSVTAxL1Q1ODQySFdiREZZ?=
 =?utf-8?B?a0tOLzY2cEVpa0JBRUdPbEdtdDVXa3dQSG5mbFVtQTk3Wng0dUJyRUh2R0N5?=
 =?utf-8?B?Zy9LQ05PVHoxL25zTGFkTEI0UlQ3Zmo1WVFReEgxYkxRaHhDNzEyVnlKYXlG?=
 =?utf-8?B?MTJXTWgyblgxdElpZm5jQXY5dHVqdys1Ums4a1I0R3ltbndiak9saUVObmp2?=
 =?utf-8?B?WmZPYUdSMitLQlpBOUhzWHYyRkt1VjBFRGV6QTVtakI0anRIK09oM1Q3VUc0?=
 =?utf-8?B?M0FvcldsbkFKajA5UTdQMkNhTkhkREdIZGN4ZzZ1cGhxenZrY052emJFYlVJ?=
 =?utf-8?B?ZmlEU0xwcXdoUk9NYmlsYnVMd2FZdGhyOXRFU09HOG9uTlExKzRmNWtmREhV?=
 =?utf-8?B?TzhSQStMNjVTSkgzaWF5am9VUGtrR3VWL1ZtYVlrUzI3NTVoaVBCTkNmTkxB?=
 =?utf-8?B?Z3FMQ2p5VGdkcy9NZjFMZXU4a1lzVDNJUUJ3UHlkNDMrWDg0VW5vaXVVQmhJ?=
 =?utf-8?B?T0R2TWZkeVIvdkQ4UXRFd3FlelJETHRkYkMyMkdLd2F2ai9CUmpZOENjR2c4?=
 =?utf-8?B?K3hhb3h6VVFVU0FNZlBYMUdlblFwcXZvaXphQW1lTmhBTnhOblNtQk9oTlAz?=
 =?utf-8?B?YVBXdTNBNS95TlpNRStmVi9LdkQxVENVaVVHbkdiVzZEQnd3MktUOEVvN1hG?=
 =?utf-8?B?WjJ4V3RCYmtoTWZFTndjTTNPeEVRMlNINHZ1YlRqTWR6WUxEb1VtTEhUTFRL?=
 =?utf-8?B?SWl1bTFIRXl6b1puanRPR0t4QVhtMWZ1ME9jUnNpYjFteVRCS2dKWjNHbEI1?=
 =?utf-8?B?TUI1NlEvWTVEdkQ1NjE2Sm8zNmYrTFQ2ZnFOQzdjbG03a25ZQWtEY1U3RkRB?=
 =?utf-8?B?NVM5NjFMTGFJMHZDS05KZVI2WkJvNEJhYjdkVGxDR04zeWljN3Vybk1KYlZB?=
 =?utf-8?B?Z3RicEx4b1ZjQXdPZUROR1hkZTRWSHEyWVEwdDBIaHg1VDlockhGcVhmclJw?=
 =?utf-8?B?RlZRTUhDcUtCMFJzSmNrRU5ZRmh0ZlFBZ0p0ckVVN0FNMnBPcFk3cDluRXZa?=
 =?utf-8?B?QWRCMDlJbkUvS2lqZGR1TXJ2cTI1WmNTQWt1ekZrczJmNytLVG0zVmYwZkdr?=
 =?utf-8?B?dGNjL1FMMzFCT0dTdGtHUDNQaFNXd1prbjZ1bDN3bTRZWjVaa2FsRkIzZms2?=
 =?utf-8?B?YkxFdURscnQ5WjZyd2lXUkwrZnRlMWtONU42azVMT0xPeTk0dmRYV1NTdXFN?=
 =?utf-8?B?NkV4MG9SbTc2VGRLTi85TVNGSVFJOCtSYXZ1NjlIK1crR2lxL29lVEJENFpS?=
 =?utf-8?B?d2VPYTZKYldrSUlJSUZ3ZVBIQ0FHVVFzNU9YL3ZIa2sraWF0VHFlWVNZbkpt?=
 =?utf-8?B?cU1WQkNUSGxSd28rNUE0SFI4VmtBNzBzUjNxMDljVXFubE0yakFDZGxYcGRn?=
 =?utf-8?B?OEpQeUlzWXg4aFZjTHhMWUswUVF6UkRjajZzL0NjV1RZZm5KTW9CdGlwL3lz?=
 =?utf-8?B?M3dqaER2bG50VExGTVBsR3FSL3Q5VTZjTkVwUklyZHk2bXVXNG1zc0E1K1h2?=
 =?utf-8?B?YlZQV3ZhR0VvclovQUVGRnRpMWVGM3VMS280M24vZERKaWZpdHgvQ1NOaVM2?=
 =?utf-8?B?bmRMeVdjQWxSOVZOd1VHSHoydXpKbHFKT0dwakZyQjYxeldHT00vdFhtQktp?=
 =?utf-8?B?QjRKdG5CQXNvU0pMVHJ5N0xaNERZNlM2blorRVUzTlV1MDlDdTk3SXovNGNC?=
 =?utf-8?B?TXNmdnozaEF0ZDh2ZVdZNWNqRW8yVmNXOWFyRVZGQmtvaDhrTTRUdlNNVFpY?=
 =?utf-8?B?WTdBaVRaU1cyTjFtWWJBbnB3SVE5dEMyVGpCbER3WkcvOVpSK0oybi8zV1Ax?=
 =?utf-8?B?OXlLMlJkYjV2QS9sZ3JGSlQrVmRaL3hxbGxkWnpoTEtJbTBhWEhGQy9JNjJK?=
 =?utf-8?Q?Xzk3GuKryKkAUWXs=3D?=
X-Exchange-RoutingPolicyChecked: kiKV4v2oulm23SCus306mfQKqP/IEs3v29zKN9Go1q2N4jwi9EMG9t4ujeU59cyskfvlocekayaAZIjM2jf3gJepWw4tZYK9974u5Ib/hVswX8du9pFYQQq3nqc18IIEyZwEUcJy1hLwAqVgFeaFLqJdQdvmehGBHgCm6haBCtAJoof947AydUZACIJaN4hEeHIxJUK1jHXXc7NHjmgfF8JgB6qTBxpUBV/IzFl4Xy2Yl+0v0tAvNNoxehaQxZ6CiUCYOwIg/ldtRl8kMBNOTHiczoxWL0OtH3Cp53Jx9NLqS9gZHVo4d7/ZhJRNK1F24RMA5YXZxuosl6nRfw/0Nw==
X-MS-Exchange-CrossTenant-Network-Message-Id: aedc0ecf-1fa8-412e-5a6a-08df66644286
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 11:01:31.1630 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P7ZnmM8txc6P6sXs+vs03gDPitpTK5OBZfDVd5VKSd7Zq9Woo3rpSglcrnLahK4a/m7Ymzm9yvyEFpqajxQojFP+skdltSBA3gf3fo8q8bw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPFED1F0F1DB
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
> Add a helper to read the active pipe's compressed BPP from
> `i915_display_info` debugfs.
>
> v2: Rebase
>
> Assisted-by: GitHub Copilot
> Signed-off-by: Swati Sharma <swati2.sharma@intel.com>
> ---
>   lib/igt_dsc.c | 38 ++++++++++++++++++++++++++++++++++++++
>   lib/igt_dsc.h |  1 +
>   2 files changed, 39 insertions(+)
>
> diff --git a/lib/igt_dsc.c b/lib/igt_dsc.c
> index a1d98500a..0f938284e 100644
> --- a/lib/igt_dsc.c
> +++ b/lib/igt_dsc.c
> @@ -378,3 +378,41 @@ int igt_get_dsc_sink_max_slice_count(int drmfd, char *connector_name)
>   
>   	return max_slice_count;
>   }
> +
> +/**
> + * igt_get_dsc_sink_compressed_bpp:
> + * @drmfd: A drm file descriptor
> + * @pipe: display pipe
> + *
> + * Returns: The dsc sink compressed bpp.
> + */
> +float igt_get_dsc_sink_compressed_bpp(int drmfd, enum pipe pipe)

This should not be igt_get_sink_compressed_bpp  as this information is 
related to crtc. so perhaps just igt_get_dsc_compressed_bpp().


> +{
> +	char buf[8192];
> +	char dest[20];
> +	char *start_loc1, *start_loc2;
> +	int dir, res;
> +	float comp_bpp = 0;
> +
> +	snprintf(dest, sizeof(dest), ":pipe %s", kmstest_pipe_name(pipe));
> +
> +	igt_require_intel(drmfd);
> +
> +	dir = igt_debugfs_dir(drmfd);
> +	igt_assert_lte(0, dir);
> +
> +	res = igt_debugfs_simple_read(dir, "i915_display_info", buf, sizeof(buf));
> +	close(dir);
> +	igt_require(res > 0);
> +
> +	start_loc1 = strstr(buf, dest);
> +	igt_require_f(start_loc1, "Pipe %s not found in i915_display_info\n",
> +		      kmstest_pipe_name(pipe));
> +
> +	start_loc2 = strstr(start_loc1, "dsc-dss: compressed-bpp:");


Agree with Sowmiya here.

If say CRTC A doesnt have DSC enabled but CRTC B has enabled, a query 
for CRTC A will find and return the compressed bpp used for CRTC B.

I see that i915_display_info is parsed in many places, and they all 
tackle the same problems.

I am thinking of having helpers to read the display info, one to parse 
the info for a given CRTC, and another to parse the info for a given 
connector.


Regards,

Ankit



> +	igt_assert(start_loc2);
> +	igt_assert_eq(sscanf(start_loc2, "dsc-dss: compressed-bpp:%f", &comp_bpp), 1);
> +	igt_assert(comp_bpp > 0);
> +
> +	return comp_bpp;
> +}
> diff --git a/lib/igt_dsc.h b/lib/igt_dsc.h
> index 0ba06d8c5..f895af7f3 100644
> --- a/lib/igt_dsc.h
> +++ b/lib/igt_dsc.h
> @@ -31,5 +31,6 @@ bool igt_is_force_dsc_fractional_bpp_enabled(int drmfd, char *connector_name);
>   int igt_force_dsc_fractional_bpp_enable(int drmfd, char *connector_name);
>   int igt_get_dsc_fractional_bpp_debugfs_fd(int drmfd, char *connector_name);
>   int igt_get_dsc_sink_max_slice_count(int drmfd, char *connector_name);
> +float igt_get_dsc_sink_compressed_bpp(int drmfd, enum pipe pipe);
>   
>   #endif
