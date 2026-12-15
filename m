Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B8B606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m0HxYY2v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7417E10FD81;
	Tue, 15 Dec 2026 10:44:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24A4F10E2BB
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797331414; x=1828867414;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Q/zEHzLOZ6ZekQkuHnGoMC345hcu46kk1X4nPUm7Zy0=;
 b=m0HxYY2vwAGJbnUw02PFrgp3MBAqjQDXpKVUAyE0EU/x8/QHG3ysK88d
 82Gnm9I6QCDHHyQztPEOJ7Fj4d2B1RQ6/AooX55exR+4PIbEHjljabBFt
 vYrxSKGfqnItY/LgGRYstNSytMUQ8RxIYeUzxJ13UAW1NuGz1AyVU9JQ6
 pHbdEZQ3YSTvYxcpSJT5O4k50m36ODV9FXDqM1z/f5JywpaMHkbHX+asE
 OBLZU1ag8gftdzXoBrtlVE1w74gfEp/7CxhqCKCNguEtNJHl6eN6b5zE4
 hL5hst8tlsOwSgAGNUMFY5yazZEkol936YPINvU4SpllyORNICR1lYmAp g==;
X-CSE-ConnectionGUID: 82MUYdz+TYGPuPvqfWVCMQ==
X-CSE-MsgGUID: 4A4sXie5R+GGrssg1YgAuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1141593"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="1141593"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:43:33 -0800
X-CSE-ConnectionGUID: SSKE7MzTQvOIRSVeF/Ut/A==
X-CSE-MsgGUID: lOLw2m0NRT6bTlITzDbY1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18707330"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:43:33 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:43:32 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:43:32 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.40) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:43:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=THgI8snpVadNVUFbDam9mTTmRnDAfOOFDPBgyMCXJ5xGbKTPBzDiP2Zp8+KdNVaJSwhmcBfcpEq6FeWlIrow8xB8lMnbeba+bd2WhMUxVMrgytr2YALtBsWf78j4Lna15aECIYe8Io6n9Ng50Ksf4yVj+Tc49Z1dYjGY17Rtf+bv4CR3g84/568ZfGrHHvF1eII3Tixr97OjrsdSUF1WhFWOdGSXoGPnWqgjPbrBKcYsnewrq/X6xBgWy/yt+bHwIRQCaE9x3TFAwcMJboUP+BO5xFch97N5Blurxde06SPEPc9YqBuOViFROk/Omdq/aGYmUGUAd6LBV+GZZ/4ABQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fm38vHiHxpt84bEcx2DgMnayxJ8L9CtCeFEASBpasVY=;
 b=iPCx8B3fERDhcCQTzauXRykSxxCyOTr7zFHHdmneoa5ZBWUTmG4ESxYTBNyzQ2efJjppMTGnxEgTm3ZGWr9V7Di9l+e+xwg/VW2WNPrf0JG07JQn9/EEGug5J17KfQ8zwsUjxfqFa8AqqM0yV6nuAdyoZs9TwNrIROSHen2oP3tzXi7wAlvpc+03MtO4TBf7VUICt9BII1E0nBBmkzI4kXhYL1LkTmg3UdMT+giKkVTXCESAns9NSFXHzRnfl7i80eeVpURAKg1juj0Uyjevs7R/89Oevu0MctQbuUC6OUJLTNVRy0KgoBtB7Vhr+Q7fBlIXuLg85dG/MVsAkk7Mrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by BL1PR11MB5222.namprd11.prod.outlook.com (2603:10b6:208:313::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 10:43:29 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 10:43:29 +0000
Message-ID: <1be027d7-ed63-4fbd-b283-26b0fd93cf98@intel.com>
Date: Tue, 15 Dec 2026 11:43:24 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/16] lib/gpgpu_shader: Add bb_sync to gpgpu_shader
To: =?UTF-8?Q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
CC: <igt-dev@lists.freedesktop.org>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Dominik Karol Piatkowski
 <dominik.karol.piatkowski@intel.com>, Jakub Legowski
 <jakub.legowski@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-12-93a5a8f34274@intel.com>
 <77y54ea4ulhbym6j266igo5w2snaiostpkx5do53vqcpcqmwvp@alan37fmxzip>
From: "Hajda, Andrzej" <andrzej.hajda@intel.com>
Content-Language: en-GB
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <77y54ea4ulhbym6j266igo5w2snaiostpkx5do53vqcpcqmwvp@alan37fmxzip>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0075.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:349::11) To DS4PR11MB352303.namprd11.prod.outlook.com
 (2603:10b6:8:50f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB352303:EE_|BL1PR11MB5222:EE_
X-MS-Office365-Filtering-Correlation-Id: a9bb8690-d271-448f-dab2-08df5a984190
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|56012099006|4143699003|11063799006|22082099003|18002099003|261021123027099003|261022075727099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: omg5DjLsv3Gk1JkAVzNkG6ERUYKQUFefVm4W5VnIJ8mGh47NTiiJDG3Vs8iZg9Bj81M4wShoy9vdTIGYaHdmzZthdLv+MyDw/AP1GusUQ7tdMSzkbiFxdG896z7EIRRzmYW5aj2T32wrqI/52xyReZoGM7oz+eSn4d6Ad/5+Q4cfMeag+KL4y++IBrAXD9eILH3whT0mCo223JQfCMm466zg0IhBO6eAFypacIjh7K642HAwbPrWEgArs1h+8nxohmvvdYSuymaSf2Fbc90Q58856AjhtZwbeQxwaBEeAQ5JSUz6u+nDXlpl7C2szT9vewMiwFjCDKZ/qMeLkbLYwv83qo4DHMgiziClyG1DNfU5mFwc7SU5DOno/XLSaeGztmsc2Aoo7RMVF9HABVVIsOMBbcPeAY9Qw7XhyGHrR1J/2xST9FKdSLbkMZT361TturqABhDvV6WMAbmlRndkCEu9m9/lEaosMFLfidOQWtBVBfNOdsvbwMxXZp3mnRRsZZWN8dMSLeUQHxbetQeOwSbVJK7qUmiPjUy8E0ZF9/TbfSXaQiRl33Uzn/YN+BKw+k9VaPOEep4e5vuBk+Xe5fohM1O5a0Ub4LaifdEWjOFgEVHsISMSwdZeG+gkHqlpXYR6OvM4bubeRnaKKulqFLudJL+6cYEdcPLl1C9gyAg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB352303.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Slk1Sy91OWZwaFdjMllEUkNtUGljMnBiODRlOFNhK1hZTVpmZ1dDUE9LRjJJ?=
 =?utf-8?B?UjUxWFZSVFpHOHVRSkpYMi9ZdTlxSDdaVE5ZekJZRVo2L29SQmtqZ3E3cDRn?=
 =?utf-8?B?R1hHSi9leVBScW1oWTJEa0E4WEZMc2V2L2wwbzF3dW1FU0R2VnVZVlpLVmsv?=
 =?utf-8?B?cXhxSThhQ0xnbjl6N2s5cGFDeUtnQVRHbzJGWmRrSGVCeDhla1ZTWUdGam9p?=
 =?utf-8?B?amhieDJrMGJJaG0zRG9DU3dBYWxjNlJoa0g3bFRmRGhveUFWS3BKb3FSZGMw?=
 =?utf-8?B?RlVZYno5QVU3alc1YnhvVFJiWEpKRjhrSG9hNjRZdGlDOENCUFo1NFd0eHFh?=
 =?utf-8?B?VDNhT05UcENoRFR5UEF0eVBIdWRRdHFHdXRaeU0rVmVjVTBSRHlPYkIrWWJw?=
 =?utf-8?B?cjE2UVA4NjZCdEYycGFGMFVaZW1WSWhYekRGdGhMVDVOTGgrbG1pclNDTkFY?=
 =?utf-8?B?K3ZOVE1wbG42VCthV1NHbDFpeTVISm0yYlJlQ09EVVA4cVR4Zzc5dDRkdHpx?=
 =?utf-8?B?d0p1blpUbUFROENGeUl0cW83eERocEJhVUlyKzg4b0p5TWJhY2R0bTc2am9U?=
 =?utf-8?B?UjY2TWgvNkwzYTNZblVSSVF0Rm1vamZNemduTmpmbnpoTjYyZVNuNmM4Y1FQ?=
 =?utf-8?B?bmwvZnJUL3JIRml3cm42QkxIMnVqcWVDZVFqcVhvRHVGUTA3aC95Mytoa2pT?=
 =?utf-8?B?dzFDMmZhYlhoQkxhNFpFdHNUa2ttTmVBVjBMVmNNUTY1dml6ODV0ejVubEZO?=
 =?utf-8?B?UHUzSU9Zbm1DMGxoUUFpM2U2THlyMzBnTXZ3TTRIS1J2QUozdjBDL0FpVytZ?=
 =?utf-8?B?YWpnak9wQ0RicUVHYzI2eW03ZzhlWlVGWnIwOTYrMGpjVzNCSTN0dERpdDg4?=
 =?utf-8?B?bTgxcDZldmtuaWlBT2xvQjI2amRrc0F2cW40dEtaM0l4MXY2VmpiTjdGMGpY?=
 =?utf-8?B?RWFBRTFxaEtScml6R3gydm96VnlDR0xrOWg4MmxPVnE3RnJqK2VzSnlBeUF0?=
 =?utf-8?B?WFIyR1RwSkFnb2NvdWdCemo2T1N0eDRGZGJuZUZtVHJ2MmEzakpRdU8yMmVs?=
 =?utf-8?B?ZVQvSkpVdHVSQzlsK3RvSTRGOG5JMFFEZjVlSmxYUzUySlBGVnphRUdHaXdM?=
 =?utf-8?B?RnNkRjliV0EzRG85SmZyTWxwUGVyaU5lS3llNG9RcTNHUEVBYWxrbWxIWlA1?=
 =?utf-8?B?N3dDV0tnQy9yZ2hRQ3NSZGtmMis5V1JJSXFmVWs3ZUpLZXpzZFBuelNoakI3?=
 =?utf-8?B?ejd6Tjg0K1gxSlZQWEp1SXlhWVk1ajJ4bnliSjltVjYrYzlndUYzUnNLMGND?=
 =?utf-8?B?RkFuYkZ2U1p4bndObkhGYnVWeXNaSHF4UWNwQmZaaVptaXQvd2xYNDhGRVVT?=
 =?utf-8?B?VTVWbVhTS3dIcEJweStQV2dFcWUvZDA5WjFVL29aMUV4WGNsWHRpL0VaSlV6?=
 =?utf-8?B?M0JGWUtMenBZakdseTlyc003OSs0T21VZEI2VnkwWlRBR1ZQcnpZd3FlVWtk?=
 =?utf-8?B?cCtibk1iTitjaGJSaVNFNXBLRThzeHNpNnFSZU9wb3hza2JmSVZxQTBMY0lZ?=
 =?utf-8?B?cW9rN3ptTXhWQjJvcUU1TnZUMjU5NCt1Y0hHSUplMW83eG5HWW5GU3IvUWJh?=
 =?utf-8?B?TTVJWVVMb0lxUFprbk4zTW5NOGhPRG5nUDNsUFE1MkZLbTVtT01DWWUvS0dR?=
 =?utf-8?B?ZXQ5V3RLaWkrcWw2MkdTTWJFR1FzYTJ2K24vako5Wi9wL29CSUVHRnNoSlFu?=
 =?utf-8?B?TmYrbVpJZU92ZWs2bmJPdFpPRG90ZlJBQm11Yk9RMkRzQWdhb01SUTc1NUpp?=
 =?utf-8?B?Vng2a3ZDOHVtRlZEaDVpalFFdnZCVFNkK3hyT25LanMwMXhtK3A2RWxWa256?=
 =?utf-8?B?VXZNU1c0RjQ4NUw2VmRaOHdhUVAyU3Y0NTdMbDh4aTZ1NDNVN3JONGlOQXJG?=
 =?utf-8?B?ak5KL1A0c3Y3ZWZTSXo4SmhYTXVWd1BMTUdHU3JLeVdlVUh3Qk1ydHlLRUNB?=
 =?utf-8?B?WlVzQ0VoRTBIU2FwUEg0RTcyQWJKL2MxcjRJZ3RhclZXRGtGZnJXeDFQZktD?=
 =?utf-8?B?M3dwRFY4QkFwM2VwbTNpb1JtakpnUGxDVkdwVSt6aXBYdllQZzdLYWphcURE?=
 =?utf-8?B?ZCt4N2N3cEQvaXA5bkJwVFc0UWw0bmhZL3IzK3Z6c2wzWEFnOWdOQUlvQlpB?=
 =?utf-8?B?Tk95ZlNwK1ZxbVIyUHBaN21wV3M0YWxJY3lneTcyb1A4eXhMKzB1TDhYZFFj?=
 =?utf-8?B?Q05VOWFxeUdra1A4MUxJMEw4RXk2TWJLcVpvdXVNa25IaEJVWTNVdHA0bzl0?=
 =?utf-8?B?YXU2Nk9MeUg1ZnpRV1VLZzdSdFNXZm5leEJnZzlMU29IOVFKRDFqUT09?=
X-Exchange-RoutingPolicyChecked: XuSs+279iO/prWObKFtvD8gDGDOBLBn46/NXUgNcniKEA2HAGoLB4Wy96+z8RbIMIFfSv2XeaO+eb16m3tYcBB+cYv+PvizdWfPY7uNXUDIGGqhyZt76eJa+xoxSD+DZ5OnGGTukvtvuMzy1yIP2yHkdsXpGVWtJktJpb2+4vbICiaCBXpYHgJUrh62LdUmhKhMSV7YBYP6Dvfg0OohpGRC+uGQRHg81Ghtm39ALHM3WuN39TS0MhGWuDy8W/6kOMXpIQ/GEajC83MUbhVEWdKSsVbrvHaBAmJ68Qrepq2xCVgf77x6MxmcV9JHvXA54nX6jNWMo8wMKXI5e0aTFxQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a9bb8690-d271-448f-dab2-08df5a984190
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:43:29.2327 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aHchkjRumVfwrJ97ttFuFY2iEynRunYDuun3IqD5LuC1QlyuFCpvTAUoXnLEpa99XVNaCduGuXnWTjh2koY8SQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5222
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


W dniu 14.12.2026 o 21:40, Zbigniew Kempczyński pisze:
> On Fri, Dec 11, 2026 at 03:31:04PM +0100, Andrzej Hajda wrote:
>> From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
>>
>> Some tests needs bb_sync control to avoid blocking
>> of intel_bb_sync inside intel_bb_exec.
>>
>> Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
>> ---
>>   lib/gpgpu_shader.c | 3 ++-
>>   lib/gpgpu_shader.h | 1 +
>>   2 files changed, 3 insertions(+), 1 deletion(-)
>>
>> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
>> index e9c36ce89dbb..91c08ecc4c0d 100644
>> --- a/lib/gpgpu_shader.c
>> +++ b/lib/gpgpu_shader.c
>> @@ -262,7 +262,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
>>   
>>   	engine = explicit_engine ? ring : I915_EXEC_DEFAULT;
>>   
>> -	intel_bb_exec(ibb, engine | I915_EXEC_NO_RELOC, false, true);
>> +	intel_bb_exec(ibb, engine | I915_EXEC_NO_RELOC, false, shdr->bb_sync);
> Is this really working? I mean prototype of intel_bb_exec is:
>
> void intel_bb_exec(struct intel_bb *ibb, uint32_t end_offset,
> 		   uint64_t flags, bool sync)
>
> end_offset likely is not engine | I915_EXEC_NO_RELOC


Hehe, funny bug (not related to the patch itself). Quite strange it is 
working.

Thanks for spotting it. I will add separate fix.


Regards

Andrzej


>
> --
> Zbigniew
>
>>   }
>>   
>>   static void gpgpu_alloc_gpu_addr(struct intel_bb *ibb, struct intel_buf *target)
>> @@ -338,6 +338,7 @@ struct gpgpu_shader *gpgpu_shader_create(int fd)
>>   	shdr->large_grf_mode = false;
>>   	shdr->simd_size = 16;  /* Default SIMD size */
>>   	shdr->hw_local_id_generation = false;
>> +	shdr->bb_sync = true;
>>   	igt_assert(shdr->code);
>>   
>>   	return shdr;
>> diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
>> index 5318660efb62..372ee95ca2b5 100644
>> --- a/lib/gpgpu_shader.h
>> +++ b/lib/gpgpu_shader.h
>> @@ -37,6 +37,7 @@ struct gpgpu_shader {
>>   	bool hw_local_id_generation;
>>   	int grfs_per_thread;
>>   	int slm_size;
>> +	bool bb_sync;
>>   };
>>   
>>   struct iga64_template {
>>
>> -- 
>> 2.55.0
>>
