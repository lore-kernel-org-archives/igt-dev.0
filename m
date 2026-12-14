Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F05606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 06:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GIFV1vx8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB0E010E080;
	Mon, 14 Dec 2026 06:17:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A716A10E0A8
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 06:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797228970; x=1828764970;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=N6yDn+Xbux3jA0BLHsM6dzv5l0e3O8eIp/uIO15CD44=;
 b=GIFV1vx8+Pi2NSRFoFmRnV6WB5RjoYKHlZeRVnEfg9MNIp08qKfwETZW
 ySDMEainPwuBko5oPJUFJc7I/yULinM8Oh5avgjKx7KI/gFXZmhoz/+vN
 B1agi07jJ/Gw2ZCxVhlKYjiuqUIo5fCAuzptBZvrZ31yMVCWIw0P/qm03
 jGKEjAfepnjagrAVb3g1I/Brlmr2d64lDP0VO+asqIXHASLsBVTMAVyAU
 zVNmEes8sMwb1S32qqM3YU9CqDGOzEHR9JXmDv1lkADGq7CQlIaCzUzVf
 PewoRGWOvmP0Dim6erK1HKaUiOks0f7C4tyWI059316zlWAhE3f8HQ46U A==;
X-CSE-ConnectionGUID: nYMzCwZvSnOvD3gkoZimQA==
X-CSE-MsgGUID: RRC1J24hTXmXAFxUKkC/8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6112455"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6112455"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:16:10 -0800
X-CSE-ConnectionGUID: 5iqI3FHTR2SVKRaWJr5D7A==
X-CSE-MsgGUID: RtwW+CYpTby+fzlC6qyD7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16688090"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:16:09 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 22:16:09 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 22:16:09 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.32) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 22:16:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nv2UfCKuXOiSiCOlt3bCa8zNSQsJfJyz6x/eL8u+OYbQVs+vlPGsGCgQWHvdoa+qc9mw5/XIKw1FSaezvecY1buNm7CFtJGVwOHF0vqURhZNpSYTYKcCoMo019GroAw+rj11WcEMUdpazH8Pgxq5M0FjF72ixxbU/CitnU9DDQ5qioo36vBJEwfe7Uz3oR0A2iKOM0SykVBPrDdVRSCPPlbAeXu98x7e2hzNSNLD0ZfJVHgcHtk1ltkBLzPinrD7/RP5PIZWMB6XrAgK+v5dHLHxvVlflQKHyUJ90fldSZDr29naZCYWydTr4MwVlc8DtryOxpLMQ3fD93TpZO3w/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N6yDn+Xbux3jA0BLHsM6dzv5l0e3O8eIp/uIO15CD44=;
 b=aGxssxu/aYmXCyReKzhhIINSIhw1fx5UKO+KmYfaEWzeDS3AVI1esJoRUVzlc5io/MHUkIwJKxRdICogofYKoYGvUtVgBk97cu+PbXTAIt0s46nIt89GE2L5oO4BBKaqk9EyU+0pbOv6dzcqon+kNytkgHHhLnsGwB7VGdBiPoi35zpesx2DSJr7UY5Hx2kfoG3EE4uAD2zojdiwiDnQ/hl9wNzsNpkgoBPtboK9aH3+RlKiMrYAgdUdTdjLY7WPXsneKdFHFtetAUwyz4OAQV3m9G/zVnWdNiDwz2aNVrceXBQoo13FfiAB8bYrXaDty9jHo9q7QMQvwPU8posC1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9205.namprd11.prod.outlook.com (2603:10b6:208:573::7)
 by IA3PR11MB179642.namprd11.prod.outlook.com (2603:10b6:208:61f::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 06:16:07 +0000
Received: from IA3PR11MB9205.namprd11.prod.outlook.com
 ([fe80::7a6a:5bf7:f1d9:dbe]) by IA3PR11MB9205.namprd11.prod.outlook.com
 ([fe80::7a6a:5bf7:f1d9:dbe%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 06:16:07 +0000
Message-ID: <75cff0d7-a20f-4c9d-a68c-ebcfaf8064d8@intel.com>
Date: Mon, 14 Dec 2026 11:46:00 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 8/8] tests/intel/xe_oa: Add an all OA units variant to
 the unbind/rebind test
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 <igt-dev@lists.freedesktop.org>
References: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
 <20261210231855.363995-18-umesh.nerlige.ramappa@intel.com>
Content-Language: en-US
From: Shekhar Chauhan <shekhar.chauhan@intel.com>
In-Reply-To: <20261210231855.363995-18-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0236.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f4::10) To IA3PR11MB9205.namprd11.prod.outlook.com
 (2603:10b6:208:573::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9205:EE_|IA3PR11MB179642:EE_
X-MS-Office365-Filtering-Correlation-Id: 9afc9912-abe4-4856-05be-08df59a9bd65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261022113327099003|261026140227099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: sNizwJtsmwqCHrIz8kpXnymQ2rp6zcaNmVR7fdf1Sc4bT+4ugRb+udwOPruMznBJlUNCZwAJtXODx5ajPuUxnm34MCftm03+5r3QeqBka9OTO7MsF7c8Eh8uUvRHJs2X0QHoSMab5amOmo0gRI0X9fcdbWpsm8z/vUqDHJ+9Mtg25evI3CpbjityLAcpo+IccXiW9fq94LQGCsj4Tal04j1tOLd2Ug9lb7Tixwjv4FrJ3Twy/mAfJxa1f7k48RcegsA1rq0XCfxF2tHEgPnB4fqJbJy/NzxKQj5CwTVES37NFXu/VlKZy1o6CXRFSfTdcwTfrpokJ0jCTl6+lzp5V5+JyK7vkcdIoToZHx1RW6LyHMGrysR8e+KdcjeoobVhiT7jXZFcGPs/POUTpLePOowLlF3r6Dq5P3vE/MYKEXyHSvf7cGgOsbusZI8J6loYnLllevo4Hpx+uSvBlOafJwtgEpnsyeH7LMRZmSGzLMIPDNivDsm3VL9WgZu6JkAkZH3d8UZzdnnbcuOMTCJcg5oKGsM/AY5asDoL6d1vsUrtD6QKrYE2UqfCilkkFuZK6TKpoTiTwC6fTUG1yX8i3S/Hv+R/csxDtiK35YFapHSnj3KLiv9LHntI7ZEjtOADU3m4FUTwt4AJnIdjI2edxqdksrP7iyLF3YwedN5Z9YI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9205.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022113327099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T1NodDBCR1huQWhRSlgzVEZEcXB5L0ozcjgwL2QrUjlkNXNEQ1RWQ0ExSkRJ?=
 =?utf-8?B?T01JaGlnUlpGa2YySzZNT0F1cW1TOFhjdnFETDA0K2xwMFJKeHBpM0dWSGc3?=
 =?utf-8?B?NHJjcjRQZW93K0p6cFk5ejc3NVlUT2tLZ0U2a3Z0cHpnZERCNHlCV01pcldr?=
 =?utf-8?B?dkFlV29MNlhGQ0FuVUlXckZVYjlpZzNPRDVqU0JmQkZMenJYUmw0WWNxMFEz?=
 =?utf-8?B?QXUvNHFROXFSZVJiYTJ4QmVEQnpzMjFYS3lSYlFJOWhLTFJaMEdsV1F2d3Fa?=
 =?utf-8?B?WTFTVXlTSnBDbkkwRG9jMW9vTGVSbGpMZENUU1ptUzdQS0dUSlBXck4vM1JE?=
 =?utf-8?B?MG1jZUVqbG1vWkN1WHI4dk13WFJCbGJRUHpVbjdLeWtzb0NEeWFPWWdiUUp4?=
 =?utf-8?B?NEFUUUk0dVB4Sk8zRTRUN0s0UHZ2TmJPUk5PeHk4WUZpTkVrZDE1TnlLS0VW?=
 =?utf-8?B?RlZrYkgwRUkvMmNKN3lxcnU5RTQrVk82ZCs5My92OVg2VVhZM3pUVGxNajN1?=
 =?utf-8?B?N2xGemdtNUhWbDlCTkQ2Z2M2QjNOdlQxaVBxQVl4TmJIV0hDMG9YMzVEbjdH?=
 =?utf-8?B?bWkvV1NZZXNYYi9IV2JXVy9kai85ZFRHYWl0VEgwNnNadUYzVkx3TkhMMllH?=
 =?utf-8?B?ZkNHT05hMW1LWm1NS3dRbTQxMTdURGVobUFNUVhhYnpqNkg2THN6TGdqMjVv?=
 =?utf-8?B?VzZnMmszdk9WZ1NrN3JzUmt4V2ZLcTZDelVhQ21hdTBjQ3B0ZTJBVHJ4SmUz?=
 =?utf-8?B?RnN0cWNGZStXTGVESUZsemhmYkRiUlFSVzhiaWdoVTBkd3VSckljaDF3U0cv?=
 =?utf-8?B?cjVlaU1GakRNNkpMY3lTN3lUNjEvRnBCYUU0SjlIY25nS0JJWFZ5L29NbUFW?=
 =?utf-8?B?NTdNVm5pUWlvQmdpRkY5a1FMakpNTEN0NVJYQXNKS2t6VUdRTU1lVC9zZ1NN?=
 =?utf-8?B?UkxueFVqZHZVY1NBQVo2eW5SY1pSbG9xbGVpL1lQS0RSTWpMaVRHMUhBSGpQ?=
 =?utf-8?B?cHhRK0l5bExQRU9IaDI3cEtxcFlkK2laZXBXYUdZMmtxWHlhcjN6S2xRNXBp?=
 =?utf-8?B?VkRqdzg2TlFqTWJUWlBJT2dOS3M1TlI5dnBuUjIvN2NVbUlYY2o5Mi9xNjFV?=
 =?utf-8?B?YWhSQWQzSkVTSnhQNThPclkzeEdoZG5GSkM5RzNJVnNpUnhPR3A5enduY2xy?=
 =?utf-8?B?RG1yVXZDQkdJTy9jOGZ1NE9EYm5qQnZtWFovcEhXaDFmTFJKcFVoRVBXeDNE?=
 =?utf-8?B?ZERBL3B6bkRXWUsrVXIvSjJ5M1ByNjZYOGdUS1FPWC9peEVvV3YwRnYrNjV0?=
 =?utf-8?B?bzQ5ZGRnYXZWR0I5WnZYSkFXbGEyNzlaR0pmaHdtME81d05PaGFaRTAyb3pw?=
 =?utf-8?B?RmtHS1JoZ3hSekZncjBQR1lUa3V6YkhiYzRmMUU4MFFucHJ5Ym5WZW55NDZS?=
 =?utf-8?B?MG1jSnR6aEt5dzltVmFjMzZTdWZuUkszQWhxaUNPeXE0aWlLclZYdlovUnQ2?=
 =?utf-8?B?djFnRzRwZXR5ZHBPak9VVmV3WHR6QkJBQmhWTkRsMTBDNUx4L0krRVlkNlVJ?=
 =?utf-8?B?ck8wNmdjRFZNSHZqd3BsQk9PbjBpWk1qOVZBcXZQUGZadmZ3Z0FHc2hzMEtM?=
 =?utf-8?B?TTNXRkVYdllxZ0ZGcm5MSTF4RkZ1UWdRU3k4ZHU2T25jbnpJQitGaXl0bm1Z?=
 =?utf-8?B?a3kwdndPbHB1NDFZRHlHT041L1JZUGJPOFJGVFNIVjh4d21Uc2I1VFhEVGYz?=
 =?utf-8?B?bnV3ZW5vUVJPaFBXMUhLaDdMbms2RjE3ajlnR3pjMVVIZmdqeWZZQkFwYXll?=
 =?utf-8?B?MFhhUFBiMEpQK2Y3ZEhxT2R3dXNyakZlSXQ2ZHJ2NElBcUh4NkE5MlQ4dHNn?=
 =?utf-8?B?UjQ4TVFXRVFCaFVvREovL1BoL0FNZm84aEtRQzJCT0JHM1NuWCs1dENBSWxC?=
 =?utf-8?B?MHBRb3hnY2NGcVQ4L25hQkZZckJrVUU3M2VBa3JuNnBBYmxnaEs2V2V2QzAy?=
 =?utf-8?B?aUc3d0tVVjdQdFFvTjJPNkE3dUhhTlVvcisvRXhRTms0OXBQNmdDYk1tZDBX?=
 =?utf-8?B?T0h1Umc5Zkt4bjFKL1U1VWtIYklneUoyKzdHVHpCZGZGdHEzaXJBa01HNXlY?=
 =?utf-8?B?Ly8vNGM0UHQxVnZ2QVBBYVlqcVY4MFQwK3QxOXIzUG1PU1JBS1RyNFAxM1ZC?=
 =?utf-8?B?UkE2dGdDZDFJeTZXWDJRY2VIMUJwbVIxV25FWnJudDd6M0hENXdXQUpxaUVy?=
 =?utf-8?B?dWJWeTFkM1ExdlAwL2JnQzFzSkVBMHhFTVdwYlF1dlVScXV2MUJDbEJNNDdD?=
 =?utf-8?B?VG9qL0NGMlVpemdvVVUwTUJMMHVBMEw4SnZLK1RlSmxtQXB2WWFUdz09?=
X-Exchange-RoutingPolicyChecked: NhxknzRV+oM8AdOwn9yFfkaqSR3AUTmr/Rc/5Yi2ZQ6IFZxuKSb49MnB20QFQ6fWngRFsqqkRMvvsIQog0FcZouPjJgHxT0A412S3b2Wa+ePrwa3jK4SIV5nHOHJOCIK3F/Km5CfNWn8wfmb+bRZBECP82QOyEtoS7JtKREkDo7cy9LTYPmJLLjDyF/m7DzJQ7/xo9Qqvn2GFBRMeGkxhdrY5f0eYMzhTV1mafK+8pXjEE83AJyErLACznteEb9GkdW1/Mx0W5zhp04SrpoutKVoSYuo2EyX/kK9+pletlfpZMTduoYCZEyzrtCv+mDrM3odwyyQP8WdF3jeTzPT2Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9afc9912-abe4-4856-05be-08df59a9bd65
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9205.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:16:07.2890 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NsvdoIQoeHHQRNJVt3Q+PUROJxW+5fIL8g1DjRPcya9LU+dWkYCRmVRwJ1oAlyjBxO/NVPC7gXR5OBzxBGLkTrZYx6HWw5zqaoYGow1cz3I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB179642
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/11/2026 4:49, Umesh Nerlige Ramappa wrote:
> Open a stream with a mmapped OA buffer on every OA unit, so that unbind
> quiesces streams on all GTs and OA units at once, and run all checks on
> each of them.
>
> Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

Looks good,

Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>

> ---
> v2: Traverse all streams for unbind_stream_check_live() (Shekhar)
> ---
>   tests/intel/xe_oa.c | 21 ++++++++++++++++++---
>   1 file changed, 18 insertions(+), 3 deletions(-)
>
> diff --git a/tests/intel/xe_oa.c b/tests/intel/xe_oa.c
> index 9f4879919df7..240992df359b 100644
> --- a/tests/intel/xe_oa.c
> +++ b/tests/intel/xe_oa.c
> @@ -2867,6 +2867,7 @@ static bool mem_is_zero(const void *vaddr, size_t len)
>   #define UNBIND_CLOSE_BEFORE_REBIND	(1 << 0)
>   #define UNBIND_STREAM_DISABLED		(1 << 1)
>   #define UNBIND_EXEC_QUEUE		(1 << 2)
> +#define UNBIND_ALL_UNITS		(1 << 3)
>   
>   #define UNBIND_MAX_STREAMS	16
>   
> @@ -3164,6 +3165,7 @@ static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int f
>   	struct unbind_stream *primary = &streams[0];
>   	const struct drm_xe_engine_class_instance *hwe = NULL;
>   	bool disabled = flags & UNBIND_STREAM_DISABLED;
> +	const struct drm_xe_oa_unit *oau;
>   	uint32_t vm, exec_q = 0;
>   	int ret, i;
>   
> @@ -3178,16 +3180,28 @@ static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int f
>   
>   	unbind_num_streams = 0;
>   	unbind_stream_open(&streams[unbind_num_streams++], oau0, flags, exec_q, hwe);
> +	if (flags & UNBIND_ALL_UNITS) {
> +		for_each_oa_unit(oau) {
> +			if (oau->oa_unit_id == oau0->oa_unit_id)
> +				continue;
> +			igt_assert_lt(unbind_num_streams, UNBIND_MAX_STREAMS);
> +			unbind_stream_open(&streams[unbind_num_streams++], oau, flags, 0, NULL);
> +		}
> +	}
>   	igt_debug("Opened %d OA stream(s)\n", unbind_num_streams);
>   
>   	/*
>   	 * A disabled stream produces no OA data, so a reader and a poller stay blocked on it
>   	 * until unbind kills the stream
>   	 */
> -	if (disabled)
> +	if (disabled) {
> +		/* The waiters only support a single stream */
> +		igt_assert_eq(unbind_num_streams, 1);
>   		unbind_waiters_start(primary);
> -	else
> -		unbind_stream_check_live(primary);
> +	} else {
> +		for (i = 0; i < unbind_num_streams; i++)
> +			unbind_stream_check_live(&streams[i]);
> +	}
>   
>   	/* Guard against a wedged unbind/bind */
>   	igt_set_timeout(60, "xe unbind timed out (wedged?)");
> @@ -5725,6 +5739,7 @@ int igt_main_args("b:td", long_options, help_str, opt_handler, NULL)
>   			{ "open", 0 },
>   			{ "disabled", UNBIND_STREAM_DISABLED },
>   			{ "exec-queue", UNBIND_EXEC_QUEUE },
> +			{ "all-units", UNBIND_ALL_UNITS },
>   		};
>   
>   		for (int i = 0; i < ARRAY_SIZE(unbind_variants); i++) {

-- 
Shekhar Chauhan
Linux Graphics Software Engineer
Linux Platform Enabling
Intel Corporation

