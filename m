Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F8F606A33E
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EUZ7TLa5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 923B810E136;
	Tue, 15 Dec 2026 11:05:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B1C710E136
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797332663; x=1828868663;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Ysq91uFgSJKxdO8k0dXAF8vDMa9eAXlFMw4tW5RHP7o=;
 b=EUZ7TLa5U9juYqs8GPpdMef0yDyZJ6pJfsDEUNaXd97f+d2FKderaD9O
 820zdv8+6yZs4/jE4f5W8ky9mbSfMEKMtDJ31FlKq9wWfxduaoikqAr7P
 VZVH08iqKbSBDKuD8vbkGLMnChIpD150SXe5UuaSR2uf0bYkxa9gg2D41
 YwqHBeb2l/U3QWg+ahvm9TYs+txYnMB1wlsuhFVjHF2rNjJiTtYOXU22m
 vuhymUdKwa4H/J0zBTfj83Ylav25QFK1uKCkjlazVCIKv0RzHvEcxSEQG
 M4opIOewNQ5md2MfhrRg7aY4qXvnDsgPl5o1kjtfE9FFnUd51uKKyx2n3 Q==;
X-CSE-ConnectionGUID: 5n7MrBJ/S4mBtSPkk7bT0g==
X-CSE-MsgGUID: 1d0Mg5OPR9yKW/VsjvBnLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6321022"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6321022"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:04:16 -0800
X-CSE-ConnectionGUID: XZzXCbp7SMeAo7qg74XuWg==
X-CSE-MsgGUID: E/zfMm+eTluM0XP9VMsfGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17090070"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:04:14 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 03:04:14 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 03:04:14 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.19) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 03:04:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CVo9xVyYPtr6KmBY1rH4rxDqPwMkVUi6AnHzek/8BWaQ7siVBma32Gapcdz+I2rdRIokIy0dgk3+IcJ/fw63URQsqam5xHODLRiUEBvaCnye6gO1o48Xaf9z4FOvjfwwLJn5333ebzj+HQ8qyIfAPvuSa27ygaTzFWwDonLdsmxoj5IjgNLddsEbO5MRSN/CIafP6aVEG9UGnZvz2/bB28XbornziX0/XeIDnErpA8bP8cbYWOFEp+KtZk1Hz3uAtU2wvVlreJkDFYsJwJZCpgUR0HfcpQfuvt84C+O1sODnGIAVaHW/9zKlihptZav7MYVSQl9YdHe7rILg3ZLStQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ysq91uFgSJKxdO8k0dXAF8vDMa9eAXlFMw4tW5RHP7o=;
 b=vqIOOBYX3t8yx6XRrtXDS8x3K2vO6e48bTGCQQH0KhJgXOoBchBB87jAqWjR8Zo2TzgqkNdFbA96qbH/ejLN3FbTWIYNDa1cNWMuEQJ9kfiwUblTWTVpJdiV7qznWKTkWCbTgGkRatYSiSlHtf9nIaLbFTNrq+lemq4dg4YHOMZ2+YgIfdW8yHSn/rb2ZhTZI2D+NHRNKatkYP1WRfTlmsDq1NHgteHLympzRHXrd+/G8Ufs4bN6gvy1VmhpygnZBUtM1yQZ3DzRx6vaR0ijfHHBHcEiMk3ZD9x/dHtvVylE8n2aw5vNxkgu29ZuIc8s+JTLBwwoUyw57o1nxl9zxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by DS3PR11MB9868.namprd11.prod.outlook.com (2603:10b6:8:366::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 11:04:12 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 11:04:12 +0000
Message-ID: <e5290eff-858e-4fb6-85d2-b20c9e239ee1@intel.com>
Date: Tue, 15 Dec 2026 12:04:08 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/16] lib/gpgpu_shader: Fix address in
 gpgpu_shader__end_system_routine_step_if_eq
To: =?UTF-8?Q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
CC: <igt-dev@lists.freedesktop.org>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Dominik Karol Piatkowski
 <dominik.karol.piatkowski@intel.com>, Jakub Legowski
 <jakub.legowski@intel.com>, Maciej Patelczyk <maciej.patelczyk@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-9-93a5a8f34274@intel.com>
 <bloillkrxqmsxbawt7exqeoo4wa724hqd35ma4uommmtk7azva@tizbcsi2buku>
From: "Hajda, Andrzej" <andrzej.hajda@intel.com>
Content-Language: en-GB
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <bloillkrxqmsxbawt7exqeoo4wa724hqd35ma4uommmtk7azva@tizbcsi2buku>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIVP296CA0069.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:35a::19) To DS4PR11MB352303.namprd11.prod.outlook.com
 (2603:10b6:8:50f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB352303:EE_|DS3PR11MB9868:EE_
X-MS-Office365-Filtering-Correlation-Id: 1fd6dfda-a8ff-4844-f484-08df5a9b2694
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: QjE71iFOgOUHMokPSV8Rb1Kdrs0DN7VAuNXUpfoHejeOt/FAQBzwZtzEB2EbaC/fnK85d+EO4hEAybVZeXkFagB8wLpMg4tHh5YUrgvhPKBHl7Vjp7ZPbF4xaIeAgo1z1RRIUgTi02L2YDaqq5AQ+unab1afmM41o2z/qw0DfgEtQ9kL36/oGC5MMGFbltyRSUzZHFgPe8ZCc84gLsqj0JqOSMePFG1z6j9cm7W9soo6N/Gv5+MTBuNynli6QLEAzUeQaWpJH2OhXdYr1uBm1yHy63+4naIbYvF0fooNimHri0btC8lUrGzt3aD6DBkmcp4pTd13UHqXkL3bOScgYINndCghS65sh/YM5/MIvK/LX7v+OP2uF3EYLb6Zt4rK3VTVMKZqAG4GnezGP8kb5O0Ce5MSANv143/BvCXemcflrEshZS0PS+Zb/cWuFaP+ITf5eSnXW85Ad4YXzDV1Yz+m0lkZcs8N8QhjNRwwrwtzOjhvbMlziI1tr7xEkNOL13tSczznn5gwZX5XP6KZO9uXzhXmLaVdVjhxMC0q0ot/oOFVQESP9SKgSgop/cpe10M12aKsT8QGg3avUL/WYKMENwaw7gk60ciDN7IBv1XBZVHl0K/puAhWlGd1LVt1up1K+IX/YRi/DAAaAnIaAP2mMo/dn6T49XjRROPSdnA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB352303.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V01EeEZTNERvZ2JhUXpZRG1qZFE2V3hTaTZXNWdDNS9RZXJnc2VTa1VlSng5?=
 =?utf-8?B?SDJVTitWMVBtRXhDZVh6ZlVVYTBkQmFqQjE3WWNuTVVteDk5WEhGU0dpcTRp?=
 =?utf-8?B?K2t4blNvbWxxRk1GYVJZOVM5SUhyakdmNEw1endnV2doUFBRNHMyc3VpWGcr?=
 =?utf-8?B?TXRXZ3FFVlR1Q1E2c3M3U1YxdEVubFRuOXppZ3NNTjQ2bUtHS1dpcmZlaVlz?=
 =?utf-8?B?N1A0NGtNaTB4TWhsNmZEc1NoOHpCTjl4YXBrMFBZYlB0RVlSZ0tZSG01T3Jq?=
 =?utf-8?B?ZnB6QTFkWWRYME4rd1Y5RUcrUEZBbnVldDEreU1ENXE1WG5pbVQ2TUU2OHdU?=
 =?utf-8?B?TnNiY2hTNDFycys2ZEdqdVZxdFh6MXNreGcrUks1bndUQ2dkajNtbVJuU0pk?=
 =?utf-8?B?bWF5dlBjb2ZYT0dKblcxZWU5QkkvZVIxMVJXaXNVdWNmMmw4ZkoyQ09kbSt3?=
 =?utf-8?B?Slk4ZXBZZnUzOHR2ckFuNWUxNStrNDAyeDJ1d2Y2eWlSMSttSXFBR1NoaVVv?=
 =?utf-8?B?ZXdOcTBjRndOVzl2V3JOdnJIekhhT3p3QjJXcGd5Z3ZudWdCaGtKZWdYR0Zu?=
 =?utf-8?B?UDlES0V2dG9CKzJOYlV5dG5NY0JjOUxaT21jNzBQZ3l4aFl6cndUeHh0OW0y?=
 =?utf-8?B?SzQwZ1VPa0JMOUxsejRvd1pkMzBBeEVXTFJ4YXFEUjl6YWZHOStwZFZMeDZW?=
 =?utf-8?B?UldOL2NCNk9hQ3o5Uk1qVEdWLzJvWnpsTFErSUZ1VytVSTVleWpJc3lrNmNE?=
 =?utf-8?B?Szk4OUFtaE84cUswdXFTM2Q5ZVdURVdkOFp2MDRxMEF1bER5N2dzWTE3MVoz?=
 =?utf-8?B?T1RoV2wwYVF2Slk1VDl6SjBGR1d4VDdTMFU0UUFSdm55ZWFaUlE3bThvQkJo?=
 =?utf-8?B?Yk9CWGprd2tRTmEzcmNFcGVjZ2FZQ0hvaVlxcHFnOUcrVVFTSVIvNk1TdUg2?=
 =?utf-8?B?dUhqQlFNQXlZMVg1RjJpZ2lBWUpRc1NGc0xXOGJGb1A2SFlaemExSjdrWW5Y?=
 =?utf-8?B?SGdXKzJYQjlYQnNyYTJJZE5aUmJaVmVQMURvOE0vazY1ZEkwZFpnMjQxdnhH?=
 =?utf-8?B?Rm5PZ2FQN2MzSWFHZ2RCRW9DOWdUbDNRYlNNZkFtSEsrUXBoaGZQWW1pcmNr?=
 =?utf-8?B?ay9HQWFHREJ3QmN2N2ViNUlib1hiTSt3c21XT1gyMVhhUjBuQUZpTkxzNUpa?=
 =?utf-8?B?ZlE0M1dOYi9qOHlvMjZ0L24wSmc1ZFZSMVhWVnB0QzhTekZpL3JmalQ5UzJO?=
 =?utf-8?B?RVRreW82Y3lFbkY5M2NrWnpZOGlUTkFzUGRaTWNSMDMrVTVBVllmRnRPRUJa?=
 =?utf-8?B?ZFZYMUdYQmEwbWZleEtkaElFQnZoSHhDY0h0RVo5UlBDV0lFTjR1cnROZTRl?=
 =?utf-8?B?Sm5FbDFaTW1vQTR5VjB2YWFFYUlZNnFjd2p3YnRPMXpzY21ualVJY3UwT3F4?=
 =?utf-8?B?Q0NUbGlIdmFrWFlkMW03UndwSlR5cFVoQmI5UzFnMWVCb1gxRWZJemlXSVRF?=
 =?utf-8?B?TlppTVl3TkZ3M3VTRHMycDhkc1hPdDBnOXVvSi8zSkFhSlI4aElPNkxMNGxB?=
 =?utf-8?B?bUdrKzNTRjhPbDVkSENhbWoyS1lmZXZSZTRsWG5Fak83QVR1ZlFIenB2b213?=
 =?utf-8?B?N1RieE5nMFJUWFE2N292QkVKTXpqTzR2WjVNdVh0YkJid3daS3I0Q1RwR1Vx?=
 =?utf-8?B?QVJrV21oUDY2YTZuT2x6Wm5EVVRDZlk3aUN4ODVERDE2YUFmWnZ5dm1UV0o0?=
 =?utf-8?B?VmV0M1ZhczRPNVF4Q1V0akM3U3dCWGhSRnFnSkhDeFR4NWpSWlNqT1laOTVv?=
 =?utf-8?B?YlE5cnNRekp3WFBmWFdDU2RTZkZuRTBPeWlxRHNmNFM5RXpEa1ROcElyYWZL?=
 =?utf-8?B?YnR2TjhIK3lhSmJhc1Z3WXl0UC9lVmg0V1FseUFGN3c3aGlwY09nKzE4cjNX?=
 =?utf-8?B?UkxQdWF4R3p2Ny9RZ2VBWHE1RXV0YjZIQUdEN1lDY24xeUl4eWlsRmhUYm5R?=
 =?utf-8?B?aElTcVhxSkpyVVEyYzJwQ0FBSkVZcFJUZkdCOE5XSlRwQlZHZjJtT2N0Mjhr?=
 =?utf-8?B?RXdDV0JJbGx0eXFQU0ZxdGZqVFJhc3RQZE1ycG4vUzFyZTcreVRoQXlYRDBY?=
 =?utf-8?B?eEsyR1FpeTlPWDk2SUMzOVY4KzR5MWk5ZzBDZ2htSHc4elJaWG42a25jamJ5?=
 =?utf-8?B?ZGpBUDM3My91SzBkMmE4WjFGWC8vb3NMNHlQSVUyUTdtMlVMeG0rWXVjVTVN?=
 =?utf-8?B?aDV5MlhsSjhvSGZiMHNuTEZvcGJEU3pkK2xscC9tZFg2TWpsblM4RUxVZDZx?=
 =?utf-8?B?NW5jR0NkeHRjRUhsdEQxUjJhK2tqRFh2emE2WmZnNGlaWHFRS25LUT09?=
X-Exchange-RoutingPolicyChecked: oY5lpT6M72/bepVqgvOXFTu6HAKXEVWQQP9kxhCOtXnw4DwF0jPslqxnvgVVHHB6B4bUmpRRkOROBr0hLOhMGtj9XrtXw4yTo/jLywbCcZLVX/4G0fc3k+NVMz1OzpV7BZGvS+4dymwkh4wWMk1M9KkFZjJWjZWDVXbAlVNh7o5sksNyngzEyOpAPA5b7UkbysRsNGCSje9GEq34or8uZiamQ3qCcIphxK+3efOm8l3LWwu7dTD5dapZ2o/cDAW0bFJVc6aPz13zGVAc0qKVbWryJbbiuJgWk8CEjO9ILijdzfN0uHpDsuPQkX1VnW1CXMB4dp5XwBX4u2CraNxx8w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fd6dfda-a8ff-4844-f484-08df5a9b2694
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:04:12.4379 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0os2U0PMynL8eArBB++MkY8RUW8IjZ4uOEtJPQObyEtnUHmwPeroqZg9Y+Mb3JssSo9r62Hpt+mbRCn7SWkTpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR11MB9868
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


W dniu 15.12.2026 o 09:35, Zbigniew Kempczyński pisze:
> On Fri, Dec 11, 2026 at 03:31:01PM +0100, Andrzej Hajda wrote:
>> From: Maciej Patelczyk <maciej.patelczyk@intel.com>
>>
>> SET_SHARED_SPACE_ADDR(r30, ARG(0):ud, 4) is a common pattern in
>> gpgpu_shader.c
>>
>> For gpgpu_shader__end_system_routine_step_if_eq() the ARG(0) is a
>> control register bits to mask. The Address is in ARG(1) which is
>> y_offset.
>>
>> Signed-off-by: Maciej Patelczyk <maciej.patelczyk@intel.com>
>> ---
>>   lib/gpgpu_shader.c                   |  2 +-
>>   lib/gpgpu_shader.c.gen.iga64_codes.c | 14 +++++++-------
>>   2 files changed, 8 insertions(+), 8 deletions(-)
>>
>> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
>> index 407ce637ced5..c2742c3c6106 100644
>> --- a/lib/gpgpu_shader.c
>> +++ b/lib/gpgpu_shader.c
>> @@ -881,7 +881,7 @@ void gpgpu_shader__end_system_routine_step_if_eq(struct gpgpu_shader *shdr,
>>   	emit_iga64_code(shdr, end_system_routine_step_if_eq, R"(
>>   (W)	or(1)		cr0.0:ud	cr0.0:ud	0x8000:ud
>>   (W)	and(1)		cr0.1:ud	cr0.1:ud	ARG(0):ud
>> -	SET_SHARED_SPACE_ADDR(r30, ARG(0):ud, 4)
>> +	SET_SHARED_SPACE_ADDR(r30, ARG(1):ud, 4)
> I've took a look to the code after applying the patch because
> it doesn't provide full context here.
>
> I think to avoid bugs in the future best would be to unify ARG(0)
> and ARG(1) usage. I see:
>
> 	)", 0x807fffff, /* leave breakpoint exception */
> 	y_offset, value, 0x7fffff /* clear all exceptions */ );
>
> I think for keep SET_SHARED_SPACE_ADDR(r30, ARG(0)) I would reorder
> arguments to:
>
> 	)", y_offset, value,
> 	    0x807fffff, /* leave breakpoint exception */
> 	    0x7fffff /* clear all exceptions */ );


Agreed, will prepare next iteration.


Regards

Andrzej


>
> --
> Zbigniew
>
>
>>   (W)	LOAD_SPACE_DW(r31, r30)
>>   // clear the flag register
>>   (W)	mov(1)		f0.0:ud		0x0:ud
>> diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
>> index ae67c5a67b7d..b7629e8c4b34 100644
>> --- a/lib/gpgpu_shader.c.gen.iga64_codes.c
>> +++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
>> @@ -3,7 +3,7 @@
>>   
>>   #include "gpgpu_shader.h"
>>   
>> -#define MD5_SUM_IGA64_ASMS f4b5c47580e19f73c017d317a68a4e5a
>> +#define MD5_SUM_IGA64_ASMS db7c9b6abeeffb7891b54c2e682bdac1
>>   
>>   struct iga64_template const iga64_code_read_a64_d32[] = {
>>   	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>> @@ -52,7 +52,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>>   		0x80000040, 0x1e358220, 0x06000134, 0xffffffff,
>>   		0x80000040, 0x1e458220, 0x06000124, 0xffffffff,
>>   		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
>> +		0x80000061, 0x1e654220, 0x00000000, 0xc0ded001,
>>   		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
>>   		0x80032033, 0x1f000002, 0xf0021e0c, 0x80030000,
>>   		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>> @@ -64,7 +64,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>>   	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>>   		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>>   		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
>> -		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
>> +		0x80000941, 0x1e058220, 0x02000124, 0xc0ded001,
>>   		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>>   		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>>   		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>> @@ -76,7 +76,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>>   	{ .gfx_ver = 1270, .size = 44, .code = (const uint32_t []) {
>>   		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>>   		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
>> -		0x80000941, 0x1e058220, 0x02000144, 0xc0ded000,
>> +		0x80000941, 0x1e058220, 0x02000144, 0xc0ded001,
>>   		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>>   		0x80005101, 0x00010000, 0x00000000, 0x00000000,
>>   		0x80004031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>> @@ -89,7 +89,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>>   	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
>>   		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>>   		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
>> -		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
>> +		0x80000941, 0x1e058220, 0x02000124, 0xc0ded001,
>>   		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>>   		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>>   		0x80000061, 0x30014220, 0x00000000, 0x00000000,
>> @@ -102,7 +102,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>>   		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>>   		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
>>   		0x80030961, 0x1e054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
>> +		0x80000061, 0x1e254220, 0x00000000, 0xc0ded001,
>>   		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
>>   		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
>>   		0x80001901, 0x00010000, 0x00000000, 0x00000000,
>> @@ -117,7 +117,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>>   		0x80000166, 0x80018220, 0x02008000, 0x00008000,
>>   		0x80000165, 0x80218220, 0x02008020, 0xc0ded000,
>>   		0x80030161, 0x1e054220, 0x00000000, 0x00000000,
>> -		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
>> +		0x80000061, 0x1e254220, 0x00000000, 0xc0ded001,
>>   		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
>>   		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
>>   		0x80009031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
>>
>> -- 
>> 2.55.0
>>
