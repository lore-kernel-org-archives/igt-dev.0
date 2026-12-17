Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E8E606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nBI6KUR5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A51FD10EF8E;
	Thu, 17 Dec 2026 12:04:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B25E8112F87
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 12:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797508981; x=1829044981;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=v8ohqYVsvxjqinLH3fu7HoNMv6ONKHKNJ6iW1e1wKdE=;
 b=nBI6KUR5QkdTV1RlevVjWkJVZncGJoV5/JhmgEzouGMtq93jQ9SX0drS
 FxHrdGGqYj9WYBPWYoDJTj1SMBnl4p+VPYZQcTOs3jwFdOZiGKzhny45W
 Cx+RR6qEYgeOxPaAsGN2B8pakF4G5aN1rG8Zps9wlEbJpvquYhGxeQzqC
 pzP13eaUm3mbwMU3Y4shb1BCo5VwbLEdtSQR/yO8QKvVUeWaGJjcWrHKP
 +6CPIbvfvawWXUvXP6Oavwc6Ne5BRdqlezK8Yw4TCje57bdD3CXP5HNjG
 WwkE4e3kINE8a9KyBYEx6XaU6f62DYmA8HEvB2B8+A3hF71VjTXrc4kFO Q==;
X-CSE-ConnectionGUID: SYL8Yj0rTZaee4rBzwn1Rw==
X-CSE-MsgGUID: DUlbwrANSr24tkv7BPkwOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="168843"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="168843"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:02:58 -0800
X-CSE-ConnectionGUID: LF+IfQC+SwGSEs+CQ+93wg==
X-CSE-MsgGUID: cPHvLsk9ReOlsbceQkwwJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18195961"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:02:52 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:02:52 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 04:02:52 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.2) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:02:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OPTNZHLiFBXRZ63jS638VUm94btjuysU7vsWZ3FUU6btvl3FFp3Tvj91WO/3pB3rbMfv3aqPT71+ibW1QIFImpqvQoER2tSjxhtbiLfRtz2VZuYuUmNj+zi7ysCiAVnMmgE+pPp8IPzxjy6syW0SJQ1ug8AKmCC68n0UgcZWkHNbNTnaWa5RrLd1RdBabQHYYbenheQkz34EQ/+TEp6xo/ZHQP1hcrLgQ+NjXVoNIT6EqAN1MBnLDyqxFxjp9/TxCT/tIK0SDehlI/mmTP6N6rdKa5gq7FS+qRgZhMmTf4y9oCsugr6hBNphBYR3cwrGSTXr8F95tYAFVewjZWZFVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zzLhDxIwAOsO7geNiMav6EbirimMiMNYsNyPSjBR2ns=;
 b=FmnM8qJLWoqDavQJlQyXSTl5RtDuPjBR+1VTfblRfMi8sbFsx+ap8pC6GneDm8wCJyWnSrsZLNlItqgPHPezLN0BRz2mYpdUN2281muBqf2L+GrDyPYNmLpo0uf8g7Wlh4FRAOpNowBQaKu+wXHmOK7FfzeiXPJY11eZzClUznKgbidHnOWgVX3Qk+HgmDLisfgR8gKG4PclncRYJaiFvX+/KDHZRPI3VK2YkOgsXocYD0yemdYJ+RLQRCTuIr8WfmOtA1xttTmPsukFZCaiJCJbSDDx1QaASeSpoZXNN8niyJQZNLkuP200GXo+xIGLGucQTMWy5M69fFQA/Lcpxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8019.namprd11.prod.outlook.com (2603:10b6:8:12e::18)
 by PH8PR11MB7967.namprd11.prod.outlook.com (2603:10b6:510:25e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:02:49 +0000
Received: from DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801]) by DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 12:02:49 +0000
Date: Thu, 17 Dec 2026 13:02:43 +0100
From: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.karas@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v3 2/4] lib: Include igt_macros.h where
 ARRAY_SIZE() is used
Message-ID: <ayPOW2mExh8vdsg0@kniemiec-mobl1>
References: <cover.1797328495.git.sebastian.brzezinka@intel.com>
 <2bba2898fe7e01d9118d800dc6ee2206adfeb976.1797328495.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2bba2898fe7e01d9118d800dc6ee2206adfeb976.1797328495.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DB8PR04CA0027.eurprd04.prod.outlook.com
 (2603:10a6:10:110::37) To DS0PR11MB8019.namprd11.prod.outlook.com
 (2603:10b6:8:12e::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8019:EE_|PH8PR11MB7967:EE_
X-MS-Office365-Filtering-Correlation-Id: a9938a83-4eeb-49af-1968-08df5c35ab8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|56012099006|11063799006|4143699003|3023799007|22082099003|18002099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9r1sXCBiPyXy+T+Ny/WcSjn/Jop17u2T0+ZoeeJLYt0lgYeOQKLbA/qvdSTQBAdp/tJPsY2bh9Sll/SjQxzEidt/Y728oTL9ESmHygqJJqIXAODqAbBg+++xM2iixYS9XmTLJEc6nIyFDDLFwL5wh/7TL1F4mt0429x5Y9cAglRQxla1Chv2Zyf91bZuqulH3jdZraAoJRQTKWJtEUydvdLpoIvkcdICkP3JrSqv182//6g5/R2Qo8uFyjKSZjlSb5i5QJRNJxSHxMfQvFj6rSphFV4EH+xhrIblhw5Ga6vFVXXcXN7GMzrZTKSNATO8/Z+NMFdIy+akrJjAjwQ+WND8CdDLF/x5N0VO2li80iGv3bQsZ9/VhUXkcmTBofkcyZ/+F9Dnp/ErCbBeg4m0O1DMbxdlvm/oGLVRRri3vdC6UpQ2c7qzTmn5zIPsfCwerLp4qtUGmO3RwmzBT0Je0kpI4MooTxxTz4oKFyxQzdKeomS22YF+MUUWJnbvuMMeYsCi/9SCEkljHhFdoJlpaG8zzhE9U6wjuNhv4O0rKY/v139kJTJr4vG49xbpgLmEjFoTksViI6Gany3zA1xAoLCt8DhFEre7tg155Ca7PVVN0Bm3b8WoIh2IcRIKQ84x6F98DEKwm7bAj5x032Q7B3nosq/h2EAqn3yEtRPZjUo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YWtROThDR0VucSs1OVZUcmZnaWRMWEVES1c4bjRpRXRNaGxSOGhpVnVPZXFz?=
 =?utf-8?B?SE1wOElSVk5QM0xOcFRvQVRTRnlqVEJQVWZvbFNYVHJBOWlkYWhNYWdsSFJH?=
 =?utf-8?B?Ukl3djZYWU5LMHE2c29JVmZtYnhmZEpPRDFPaXQrcjM0R2xreUwwbitrM04r?=
 =?utf-8?B?OHo0aFVvaEZkL3BLc3ZRem5ZK3I4Y0JSYnJBRjNVQmxSclBjSis0UFdXSjc0?=
 =?utf-8?B?Ukllc0FoamhSeEI1VFlCVTdKajkzMjBsYW50Sjg4dTNLUGVGM05LeEFzN3lK?=
 =?utf-8?B?TSt4WnZFcXF3d2xjdFA3QXR5UGZYWUxuWjJQbjl2cEViT3h2elpzR20wZEJK?=
 =?utf-8?B?WXpPYmpaZVorMWRNalVGUlJJeDVmZ1k2R1hPMWJxcmVzL0FHY2loU2lYNXhL?=
 =?utf-8?B?Z0ZvZnAvSmxDb3hTZXlxc0UveWhUbGRmbzIyNytSZHA3UVJId2RtaVF3Mm9t?=
 =?utf-8?B?WGhBQnIrbnFBYWdrZE1yU1ZYTjJLbDA1REpnRFJnZ2Y4cjRXVFJqVC8zcnhz?=
 =?utf-8?B?RWd6RzFGNUk1cTdkbXliMmcrRThYb0JhVDR1cU9hTG9YYmlLcVZ2SE1IeVFz?=
 =?utf-8?B?TXlaR0ZlamZjMi8rSkhNMkJ5RkZ0VXNLb0pUUkhvWVNyVjNta3g0RWhub3ls?=
 =?utf-8?B?ejBXRDBTSm9wOTBnYklkTnhhdWozWWp2U3NmVHp2SDR5dEJ6SHlRMHZuSytK?=
 =?utf-8?B?MjhLeGlKOXBkNFNXbmFwTkRHV09zR0NvMkJTR1pldTM2cXhlTmR2dmlqWSsx?=
 =?utf-8?B?S1lnN1FuekU2N3U0alNsWm1HWTZIbGdQYWhDbEpHeFdvQ3kvQkttM3pBc1RQ?=
 =?utf-8?B?cHZHTS9XQTZZa1FHQXE3K2VBWGVKYzJJeTd3WStybmRkUEIyU21LUVQrbU5o?=
 =?utf-8?B?ZmdNMFZMWVRuUCtrdW5PSVZLU05ZRnNzY0ZzRWVXZWVqZ3RxaXZlM1VvZmNx?=
 =?utf-8?B?UUoweWN5Q0RPVWJpYVBWbElPaEg3VW5Ed3FtVWpSQzZQTGZ0MlcvcXNTeHMw?=
 =?utf-8?B?YUppWTJ4TFh3Vnd4WkttYU95N3dxTXgwYkpiblVIdFBnelN2L2Q0Z28wcWwx?=
 =?utf-8?B?dExLcGVncU80cFNZMUUya0tJU2MxOGFsN29IM3Zqb1N4OERtQXBXRWtPQ3dk?=
 =?utf-8?B?MWNWZUVaVkdEcEZ6OTk4WE9wZjBxb2JhSWFMMEhibGFoclNXY1ljaitMOUV5?=
 =?utf-8?B?Q25jYS9hVVRoVTNUeGdsTUZzYzhPaFRDcE5vM05vOUN3d0grL0dsS2JhTG03?=
 =?utf-8?B?ekRUNlhxVVVXQzdCbTZibjZ4TmZRek4wOTBlNHZPYnpEczU4dDMzdTBiRGhj?=
 =?utf-8?B?S0o1WG1ZdDRmMGJiUWFuT0FFUU9kMHFlKytBT2x0ZmZmblVUWlVLaGQ5MUx1?=
 =?utf-8?B?ajQ3djBkOTVkYTZxelFZWG1qeWZyT1FPZ0U1SDVhTlFTQlZ3YUczVTFrU3Fs?=
 =?utf-8?B?NFJ6VFJkMkp0V0hTTVZzaFJjSkwzZTFORTIwbGdCZks1VlZGSm9acm9HeXBa?=
 =?utf-8?B?ck5COVJNN1FFdUVMRUkxekFJc1NtL01RYWczLzZBakc3dUFBZ0twUTR5dEpw?=
 =?utf-8?B?aVFRS0piUmlUazRzQVZvMk1qRFVjUkwxRUFnU1FPYVpGdmNINUIyZE1QQWZa?=
 =?utf-8?B?ZGt5K1hoVE91VzgxQk5vdWFuaHgrRWlNd3R1T1Bzb0NYaUJkTE0zQ3FRd0lE?=
 =?utf-8?B?QXVsNzFyZmQrZHJFNmJWbDdTS0Y3amdZVGc4RmdyYTBrUHI5WUN2a1FueEJE?=
 =?utf-8?B?QXo2a0xxOUJYS1NQL0U3R3FhZG83eWUzS1ZyMXVQc0MxdnBNV3JTcG0vZ052?=
 =?utf-8?B?UmJ2bnZ2N0RIU0ZrcW51bGloRU4ySUtiaWZOSzA1L3piVlp1eGNyODVTNks2?=
 =?utf-8?B?WFhiZW5BVVF4TmdCb0FHdHBYWEQ2OUR1bS85d2w2bjhvQXNweHVUQXZTNFFt?=
 =?utf-8?B?VU5JdUZSREw1OUthaFozN0x6ZW5lL1o5WU1TeENxS3AreXhUcTg5NmJoYU9a?=
 =?utf-8?B?cUtGMUZTdG14TGJVZlprVlFxVU4rSFRGUGhLNDRRS2R6bUNya2Qybk5PQnBW?=
 =?utf-8?B?bkV5ZElPa3pYNlhucVVtNnMwYkJMRU54Y2R1eVRhY3l2Q1BPMmtSUmRWVFNM?=
 =?utf-8?B?Zk54T1Z5dmU0Uis5UDZBbGFkK0lyU0JXNVJVQUJIS1NKbzRVaG5JNHcrM1Fi?=
 =?utf-8?B?Qm9CS1dhNS9JSHVYNUNYUHplN216YThBWEFiYXdRbC9iamRmeHAxYVpNeGs0?=
 =?utf-8?B?M2swLzE4UGpoVVZKVlNlZDVQRkZuLzFKSHRoUmdrVTV5eDF2bUs2cXdFdG8y?=
 =?utf-8?B?djdma0F0OWl2Q2Fha0VZOVM4M0pya2NvVy9QRVhzbWJPUWJ0ZktzMlhzalFJ?=
 =?utf-8?Q?4wZ39FCYX4Dmntjc=3D?=
X-Exchange-RoutingPolicyChecked: CwJizER0ZlgU1b3QLVAHx1fIPvBrQQvU1vTiSIOabuhA+aHcwMsmhJFeRNQjWVbFgd7JPvDYnSazRCHY2nFS5D1Kfu893OP9BdhQJzHU0jImjdPcwLphy2cERkl/nkSnXdNGQhju2N5gDfTrC0vdam89VNxcO2XGG3UB5/psHa/0MI7PIGR+c0rSyCD0OuNxgX8XVwFMNtJ4NhUrBr9EQexRnAX4iQaAaEoQvABt5fjpcFb0QKineP1+nh+Lbei1aPJerx0jCr4vzDGFS5Uce7Z2K9lb+zHdJfXZeH9pYhWmG2m7SdcxSzu17xRB2PoNh7FTVpiyXeaU0SNWaiaRFg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a9938a83-4eeb-49af-1968-08df5c35ab8c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:02:49.2363 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aYEkaH4VCXsq33bbAelZww8rSZYC0qpBtlAI19C31AemWHx0WpKJML+hLhnalEHD8PW86FhrVmH+LBuP7liiBPB5QSBz5yOdJndrQiv8r98=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7967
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-15 at 11:12:54 +0100, Sebastian Brzezinka wrote:
> drmtest.h included igt_macros.h only so that existing users of
> ARRAY_SIZE() kept working. drmtest.h itself does not use the macro,
> so having it pull in the header is an unnecessary dependency.
> 
> Add an explicit #include "igt_macros.h" to every file that uses
> ARRAY_SIZE() and drop the include from drmtest.h
> 
> lib/tests/igt_describe.c compares the --describe output, which
> contains the __LINE__ of every subtest, against hardcoded line
> numbers. Adding the include shifts those lines by one, so update the
> expected values accordingly.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>

Reviewed-by: Krzysztof Niemiec <krzysztof.niemiec@intel.com>

Thanks
Krzysztof
