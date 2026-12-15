Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79323606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VhfL5xKG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E21310E149;
	Tue, 15 Dec 2026 10:25:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD82110E2A0
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 10:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797330273; x=1828866273;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=CA0jV8A4GXct4JVqEGPwRwVWyx8HHQCXrKHGVVftGys=;
 b=VhfL5xKGpdNA4RWyPnL0hDcn6VDu/iHUM8GEnPH+GN71FeskNOf1VdHw
 Y7g3/Gc4WzabDU1C6kBV07XL0mO6qKV3BBvRVW/UszduZq9EiCf62wJV/
 xT6+aDAbjdwfm1swLITXPgKaHoEnllDc7Je7qW6vrGckxFuH4NUdekbkL
 IU25qepWFPZQzOWMlc0B+47z6keB+m9hS+xNxtKCIoD0pkP7CuC0MUxKI
 F060wucfF7y/JdtaVv+LJ1CkVc5SyO3fItMsZ117Cbduul7dbWhVV4Txk
 swPTyKkJ5LLPziO1DKUU9XnNjrWKR7aMQ8XL2E6zNhDavBDEjU6PkhDtE Q==;
X-CSE-ConnectionGUID: iq0PyXmFR6+umphVHlyU6Q==
X-CSE-MsgGUID: UKNdC38VRIa6GTVo7lbAuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6391458"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6391458"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:24:32 -0800
X-CSE-ConnectionGUID: BWsXUsBUSy6MO65lJQHLXQ==
X-CSE-MsgGUID: oSZuRwvgQdmDe2qH1DY6MA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18955459"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:24:32 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:24:31 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:24:31 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.67)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:24:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vZ5Q/bCquIVC6SALkiGQwFgmPQBDWvPBAo0jIX0Sl57BpC2YGRVkJ9K8a1+5QHvrMsZhyTBdRbsT6J/0kGT7hVHoVCAnQerk1ukG5cVDnHZw+VkJut5fJRyUX85sPtctUXFE/xYHn+je8ckdl8/kIx5hCazRPvDLQgJdX/BRDj6I/cWMQq8z9Wq8OriFsij3W5ozxL2ZyZxyzYhTSUJAoDNOfH9Kdc0x1Fi8nwsa5us7HmA9ltHazDqgvO1CbZE1UWh9196E59ceZuIrUyBZxCrzAgG1jSQ4KsgdEHbrvU/LJ5j4FnIXbWMz28fQSwjV4/3AfcE6J4ax6wUgp4o9Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CA0jV8A4GXct4JVqEGPwRwVWyx8HHQCXrKHGVVftGys=;
 b=Vx644hlptgefOhwjUvIHqId0FpT3S8Lme0NtFrCtAVOc39kYCMXYrLq9e+eKyzzpfVJ84DyQhsTx/mfggmWwy4HRQcVHY+DpgNEPNfdXz1JuPkNwHgRdJxEsfMHjsdtaMAGhAPL3j5U8s6W4axEyjRFuChXjvTKDycK/twMYfLSc/2AEkxuIWV+GoKGCGJQPf6csZfNvB1P/l75yK3Spfg8wpX1ePg0tCV2k7/o/pSsieute1gUm9Iv1u5ApQ1Jy3mR8z0ghSh6hVWLY2quChQhikb8NCW6ndECiBA0810xfHWnNIgQw0HD0C93nXQT/gmfAjvCQhBdQx1TNlJ0lrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by PH7PR11MB6698.namprd11.prod.outlook.com (2603:10b6:510:1ac::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 10:24:29 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 10:24:28 +0000
Message-ID: <ec3dc952-3745-4d3f-90e1-4816863b73ad@intel.com>
Date: Tue, 15 Dec 2026 11:24:24 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/16] lib/gpgpu_fill: Pass inline data as a pointer to
 the struct
To: =?UTF-8?Q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
CC: <igt-dev@lists.freedesktop.org>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Dominik Karol Piatkowski
 <dominik.karol.piatkowski@intel.com>, Jakub Legowski
 <jakub.legowski@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-8-93a5a8f34274@intel.com>
 <bf2klvwn4yoolghrwwrsrjl53ejyv5xmxc7esia3zo6hhyuy44@kgagisrkxrjt>
From: "Hajda, Andrzej" <andrzej.hajda@intel.com>
Content-Language: en-GB
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <bf2klvwn4yoolghrwwrsrjl53ejyv5xmxc7esia3zo6hhyuy44@kgagisrkxrjt>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA1PEPF00005B78.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::610) To DS4PR11MB352303.namprd11.prod.outlook.com
 (2603:10b6:8:50f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB352303:EE_|PH7PR11MB6698:EE_
X-MS-Office365-Filtering-Correlation-Id: ee8cd4be-0d86-407b-9e3e-08df5a9599ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: Le6IhcPwko7jnfiv22vWSizF+JZ/JiN1KyJRq/hpAnBDgnU7oxrNUlrOGdCcXIpCgW/aYo4CKsL38e0Y7GCJyoPWvU2mthziXf16RAMa0yOM2mVOVOgiNbMqGZ3CwsEHl0ok0nRKMhNX9OosqVQd/onOeRYFvlRaE4QHc4IaIRoezxJYDwkXyU/KPpHpLYtxaPnDqFpgrOr/w5UHl8P6roItx1zuG/4lmDfTnKjw0ozO2jA1AiORAo9VJgu5TwVErt6MMwDej6LsCJaiCClqSxd5aBq5EJl3fy/svvvZt60sRxrL8YfyZU6Sba4fGo39S3qh0eamaz4bhRT9yAjTRSpNERbD/+MXE9Di+ynKAGM5nRCANTc6Mz6fVh9GwbETTmP1WvZnRbz03/4YBD1/azbRQEgwG9aSk7sNJXC4JPq7fBMaCMjlEd7NskOgwnLQQKnk7yG37w+YnHoZOpJqWPqrlnY0oQ+3puQ/kygoWEEV1enC2IIEiJi+NY1tL02GTJ8WMQJCpan1y987GrophP2EpPLotMr20uQqE1n0xSPRTCwecPg9flvyLPMihJB5dOIw+e+BezMeHNguEcvmhPL715eAZj2qGamG/zKfy6OcJa/+J1PVPk9wM+dSdOUZ8gMqkjaCn5rTI6nj/8AJ3OaSGeFyOUywUTNP4bLfSBc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB352303.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U2xqUFdmTk1naytQeU50NlBnb1ZMcUcrZld4N29RUC9YTmd2Y0NOTWc5OThD?=
 =?utf-8?B?K081WnJvS1dNcUV2MTloelRJaXZtaS9HdTlhYUwyNmRHQXNnMS9PUWI5azN3?=
 =?utf-8?B?b3VTd2RtdFN5dWZUVmdDNEgvd3FvSnd3WmV5aUs3bHV1UVR1dlgzWGd2TG8v?=
 =?utf-8?B?cWZ5OUxObjlKKzQxb0g0MldUMmpCc2pXMVFUdnlpUHA1QjlpSGZ5WHMwVjIw?=
 =?utf-8?B?L1h6YWM1b25CYUQrNDE3Y09YVGhVOXdQVW5MVkdMR1ZxNVFEZ2thRG5DRW56?=
 =?utf-8?B?V1k0TGNWclptZ2VhcklLZTJNQmErRmVjZ2t6ckIvY1hxZGppOCtXU0cyekhN?=
 =?utf-8?B?dW84ZDVZYTlWSjFheFBpcTB6dERGUXRRK0NnTDdxNWdwZzFqZmxSeUpxM29J?=
 =?utf-8?B?Y2tKc0xQbkxYQjhpQjdNMmF6N3hQQVdYNy85cDMwUDNDdS9RdTZvV2loclpF?=
 =?utf-8?B?VENxRVFuc0kyRFVmTnZLSlRyL3d1S2FVYUhsMHJhOWZQeVhBazVYTUVpdkdy?=
 =?utf-8?B?ajUvU2M1TTdrMDd0YVp6Z3BIVXlTbVlkOEZmb0drRTRHVENxT2xrUTd3dVlN?=
 =?utf-8?B?bmc1M1h1U3lqQkdsNGdMWWNIVkFaSnJYbVlySEhzai9TeHJlQ1JmRXVuS1RE?=
 =?utf-8?B?bTVYLzRlV1lhcWpibHg2TFY2bVpaYi81SnJNa3RaMmxvSWZOa201UC9Pa291?=
 =?utf-8?B?czBCS2VDYkdraWZMYXF2RFVLUlNHa05GTTFoWXVNTkNxcFo3Y2dvbk9DQlZh?=
 =?utf-8?B?dzRXZXJtQlNpM2V6dHdyWWp5U1kwQld3UVRNK3FoYXhyTXUxcy9VVU9mSlZm?=
 =?utf-8?B?U1EyT0MycDhOTUduWHphQ1g4c1JMSzNzcTYzOUtGelRRRzY5L1lLTTJCL3J6?=
 =?utf-8?B?NVF2blRDaTExZU1qV3BaUy9sZGRQZVZzSlViV1ljL0M4M3EvZ01ZK0xNL0dT?=
 =?utf-8?B?MGdwV0NuWU5JamU5aVRvMndwWkxFcXA0Q2pOMFF2Z3BkTGNvOW10ejRwbGVt?=
 =?utf-8?B?OFRZUmVERW4xclQ2cHEwM0ZTcER1UmpJVnFOenprMk44b0paUnV4bndndXNu?=
 =?utf-8?B?djRoN20yL2REY2paZmRQSlNlTmFUQlgxaXc0eE9xL0NMM2NqREZQWUg5V3Ix?=
 =?utf-8?B?ME1YT0ZaQlZSUHZDcUJtVU1SMGgveWN3cXJOYU9zejZlNkRVZHFWeDF5ZzJX?=
 =?utf-8?B?dkZsaE5mY2M3cmI3bnp2K0dXSXdHYmE1WUR1OTRBZENFQjdmWFl0Z1pMb01r?=
 =?utf-8?B?VWlrM1UybnNCUlNoeUxrUm8zQi82bjI1enNGT3dXRlRqNUladUFMODRBeDV4?=
 =?utf-8?B?d3NWWnYvY1JvTHg3bmJCZFkxR3RTNitVNUt1UkZnS3FMUUxJWUFLeFNBOGZ3?=
 =?utf-8?B?am1NS3djb0FoUDNYSFpRUWRaTXpQU09pUi94aHhOS0hkbW1lUUs0TlA5Q1FJ?=
 =?utf-8?B?aHk0eUFKVXFMczlhajEraXFqMXUzblF4cGcycFU0cExINWZBMDBpQzliMUZw?=
 =?utf-8?B?M00wNEtxTDhrTDJDSkxIdk5mMVVLMHhXbTdJYnY0VkJTVnhMR3Y1ODVsUnJn?=
 =?utf-8?B?aG1mWkxwZHFUYXF1WEozbThzTWFrbEs4bmp5QkcyUWtPTWpla0ZJM0RTRmRz?=
 =?utf-8?B?WGpjWTRxYS9YcVN2MWQ0RUw0MWVvcGpGVU1aWXZUZzRNb2dxMUlIQWU3M1A0?=
 =?utf-8?B?NE5zcW9BY0tqRDVGOVdtVTcxYUdRRjV4cXhyWENnNEp5THc2Nk9zUTRHQzEr?=
 =?utf-8?B?OHFLb1ZsM2JUaGI4anhOc01YdkJkUUo4UlB3OUY2OCs0amFXL3hNTW9BU2RJ?=
 =?utf-8?B?OG9Gc1NzeElZWmVLVUxMTFpaeEN3aS9qWkdwMzFzd0pCSnpHVE9TaTNkOVJh?=
 =?utf-8?B?d1QwdlQvNDVqWm5Ba3ZRL1paSGMycHE4ZENuMXd3aVJhMkQxL080TVBMOG5j?=
 =?utf-8?B?QTFvMi94Wjc0NDBNazV6TlJ5WnhUd2RUVmRGenJtU2gwUkJ5WXNCS3A1TEpX?=
 =?utf-8?B?dnQzWW84NU8yUEpkdy9ueThRNHZJYlcwcHR3WHdRWkM2bHZpMGVlVlU4aklR?=
 =?utf-8?B?QjREcmZpNWVrTGt1NS9qWC9oNk5WY0FDdnZGUDZRb0d6ajk3eU9DS01vUFBx?=
 =?utf-8?B?YWlGMXdpdC9WamJhZTV4dzhMR2pWa2MzcmZpbDlyNzd2cDVjeHJPckhFMWhR?=
 =?utf-8?B?a0t6amp4eTQ2bHJnU1p1eXc1eElEVVlFVTZRM0p0akhPT1VIZDhFc0hiVnJu?=
 =?utf-8?B?dnhwb2JEWmh3MUk1TlRCZ3VMZ0l6a3BsMmtSSEE2N2xwSzRtdzcwTEJsbUZ0?=
 =?utf-8?B?VGlyWmxjUVJLaUI4ZDA4SkJ2VEx5QXlOZ2QxS3R0L1NQbXQ2UnNTQT09?=
X-Exchange-RoutingPolicyChecked: nCzUv03tGYyQjIwygQR7/8X66xMf6P1w665K5AR14ZEAmb/FoyMdy6txcRjjfDu9xm5wkZ0zZEJOJ40fKMelCOevfbM6n3bAyLgPDEIszcxiisjUfRbdxs2jYCRfux0MH4hwXr4C3ldpySnK/SgWikEgoK2F0i0QonDx6CewBpukHhsaTadKXzUYEpn2sKY7dVBN1TgSKktzdbQPjBtndZo48F9xoIPsVAR8DAXQZxXR+p+vkCWwdfsWYhJEI2XrAB7W2DJ3HWjJHG8w+e31GVWZ22UR+dPkRPc/WKahrExyPr/eTnnlZrXVPQx16yylaubhrapY866NDB4tg1xaJA==
X-MS-Exchange-CrossTenant-Network-Message-Id: ee8cd4be-0d86-407b-9e3e-08df5a9599ce
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:24:28.8007 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vtvSxDQ6R0GaX0I1seUDgFQHlZ1EgVpKa4vse63F8iVzd2mFitNdu7c7Ejzhd1rmK6/qzOMzMTeqqOvSRQGcGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6698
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


W dniu 14.12.2026 o 20:19, Zbigniew Kempczyński pisze:
> On Fri, Dec 11, 2026 at 03:31:00PM +0100, Andrzej Hajda wrote:
>> From: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
>>
>> Long argument list in function call is not much readable. Replace
>> it to the pointer to the struct.
>>
>> Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
> This one likely shouldn't be reviewed by me.
>
> Andrzej, may you review this patch?


Yep, of course.


Reviewed-by: Andrzej Hajda <andrzej.hajda@intel.com>

Regards
Andrzej


>
> --
> Zbigniew
>
>> ---
>>   lib/gpgpu_fill.c | 16 +++++++++++++---
>>   lib/gpu_cmds.c   | 20 +++++++++-----------
>>   lib/gpu_cmds.h   |  8 ++------
>>   lib/xehp_media.h | 19 +++++++++++++++++++
>>   4 files changed, 43 insertions(+), 20 deletions(-)
>>
>> diff --git a/lib/gpgpu_fill.c b/lib/gpgpu_fill.c
>> index d5e6f6a999df..acdec6efaef0 100644
>> --- a/lib/gpgpu_fill.c
>> +++ b/lib/gpgpu_fill.c
>> @@ -490,6 +490,7 @@ void xe3p_gpgpu_fillfunc(int fd,
>>   	struct intel_bb *ibb;
>>   	struct gpgpu_shader *kernel;
>>   	struct xe3p_interface_descriptor_data idd;
>> +	struct compute_walker2_inline_data idata;
>>   
>>   	ibb = intel_bb_create(fd, PAGE_SIZE);
>>   	intel_bb_add_intel_buf(ibb, buf, true);
>> @@ -507,9 +508,18 @@ void xe3p_gpgpu_fillfunc(int fd,
>>   		  PIPELINE_SELECT_GPGPU);
>>   	xe3p_emit_state_base_address(ibb);
>>   	xehp_emit_state_compute_mode(ibb, kernel);
>> -	xe3p_emit_fill_compute_walk2(ibb, buf->width * buf->bpp / 8, buf->height,
>> -				     xe_canonical_va(fd, buf->addr.offset),
>> -				     x, y, width, height, &idd, color);
>> +
>> +	idata.fill.addr = xe_canonical_va(fd, buf->addr.offset);
>> +	idata.fill.addr_lo = (uint32_t)xe_canonical_va(fd, buf->addr.offset);
>> +	idata.fill.addr_hi = (uint32_t)(xe_canonical_va(fd, buf->addr.offset) >> 32);
>> +	idata.fill.color = (uint32_t)color;
>> +	idata.fill.width = buf->width * buf->bpp / 8;
>> +	idata.fill.height = buf->height;
>> +	idata.fill.rect_width = width;
>> +	idata.fill.rect_height = height;
>> +	idata.fill.rect_x = x;
>> +	idata.fill.rect_y = y;
>> +	xe3p_emit_fill_compute_walk2(ibb, &idata, &idd);
>>   
>>   	intel_bb_out(ibb, MI_BATCH_BUFFER_END);
>>   	intel_bb_ptr_align(ibb, 32);
>> diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
>> index 6a87b1a423ee..c3519f50eaf0 100644
>> --- a/lib/gpu_cmds.c
>> +++ b/lib/gpu_cmds.c
>> @@ -1472,20 +1472,18 @@ xe3p_emit_compute_walk2(struct intel_bb *ibb,
>>   
>>   void
>>   xe3p_emit_fill_compute_walk2(struct intel_bb *ibb,
>> -			     unsigned int buf_width, unsigned int buf_height,
>> -			     uint64_t buf_addr,
>> -			     unsigned int x, unsigned int y,
>> -			     unsigned int width, unsigned int height,
>> -			     struct xe3p_interface_descriptor_data *pidd,
>> -			     uint8_t color)
>> +			     struct compute_walker2_inline_data *idata,
>> +			     struct xe3p_interface_descriptor_data *pidd)
>>   {
>>   	struct xe3p_cw2_gpgpu_fill_data filldata = {
>> -		.buf_width = buf_width,
>> -		.buf_height = buf_height,
>> -		.buf_addr = buf_addr,
>> -		.color = color,
>> +		.buf_width = idata->fill.width,
>> +		.buf_height = idata->fill.height,
>> +		.buf_addr = idata->fill.addr,
>> +		.color = idata->fill.color,
>>   	};
>>   
>> -	__xe3p_emit_compute_walk2(ibb, x, y, width, height,
>> +	__xe3p_emit_compute_walk2(ibb,
>> +				  idata->fill.rect_x, idata->fill.rect_y,
>> +				  idata->fill.rect_width, idata->fill.rect_height,
>>   				  pidd, 64, NULL, &filldata);
>>   }
>> diff --git a/lib/gpu_cmds.h b/lib/gpu_cmds.h
>> index 5737dd4bc77a..16d3a7801481 100644
>> --- a/lib/gpu_cmds.h
>> +++ b/lib/gpu_cmds.h
>> @@ -176,11 +176,7 @@ xe3p_emit_compute_walk2(struct intel_bb *ibb,
>>   
>>   void
>>   xe3p_emit_fill_compute_walk2(struct intel_bb *ibb,
>> -			     unsigned int buf_width, unsigned int buf_height,
>> -			     uint64_t buf_addr,
>> -			     unsigned int x, unsigned int y,
>> -			     unsigned int width, unsigned int height,
>> -			     struct xe3p_interface_descriptor_data *pidd,
>> -			     uint8_t color);
>> +			     struct compute_walker2_inline_data *idata,
>> +			     struct xe3p_interface_descriptor_data *pidd);
>>   
>>   #endif /* GPU_CMDS_H */
>> diff --git a/lib/xehp_media.h b/lib/xehp_media.h
>> index c88e0dfb6289..a7b2431df653 100644
>> --- a/lib/xehp_media.h
>> +++ b/lib/xehp_media.h
>> @@ -276,4 +276,23 @@ struct xehp_surface_state {
>>   	} ss15;
>>   };
>>   
>> +struct compute_walker2_inline_data {
>> +	union {
>> +		uint32_t dw[16];
>> +
>> +		struct {
>> +			uint64_t addr;			/* buffer addr */
>> +			uint32_t addr_lo;		/* buffer addr lo */
>> +			uint32_t addr_hi;		/* buffer addr hi */
>> +			uint32_t color;			/* color for gpgpu fill */
>> +			uint32_t width;			/* buffer width */
>> +			uint32_t height;		/* buffer height */
>> +			uint32_t rect_width;		/* operating rect width */
>> +			uint32_t rect_height;		/* operating rect height */
>> +			uint32_t rect_x;		/* rect x-position */
>> +			uint32_t rect_y;		/* rect y-position */
>> +		} fill;
>> +	};
>> +};
>> +
>>   #endif /* XEHP_MEDIA_H */
>>
>> -- 
>> 2.55.0
>>
